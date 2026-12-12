#!/usr/bin/env python3
"""
sync_bcn_completo.py - Sincronización completa de normativa chilena desde BCN XML y SPARQL.

Modos soportados:
  - Por defecto: sincroniza los 12 cuerpos núcleo + índice `legalize-cl` -> `data/catalogo_bcn.json`.
  - `--fetch-sparql-legislative`: pagina `datos.bcn.cl/sparql` (LIMIT 10000) para indexar todas las
    normas legislativas (~54.208: ley, dl, dfl, cod, tra, lei) en `data/catalogo_legislativo_bcn.json`.
  - `--fetch-cited`: resuelve las leyes citadas faltantes (110+ de los 12 cuerpos + Ley 18.092,
    DL 824, DL 825, Ley 20.084, Ley 20.285, Ley 19.628) y descarga su XML + JSON en `data/corpus/`.
  - `--resume`: omite normas cuyo `data/corpus/<idNorma>.json` ya existe.
  - `--rate-limit`: pausa entre peticiones HTTP (default 0.25s) con backoff exponencial en 429/503.

Uso:
    python scripts/sync_bcn_completo.py --fetch-sparql-legislative --fetch-cited --resume
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

from articulos_bcn import numero_articulo
from fetch_bcn import BCN_XML_URL, USER_AGENT, parse_bcn_xml
from parse_md import extract_id_norma, parse_frontmatter

SPARQL_ENDPOINT = "https://datos.bcn.cl/sparql"
BCN_XML_BY_LEY_URL = "https://www.leychile.cl/Consulta/obtxml?opt=7&idLey={id_ley}"
BCN_REST_ALL_IDS_URL = "https://www.bcn.cl/leychile/api/v1/servicio/39/"

LEY_CITE_RE = re.compile(r"Ley\s+N[°º]?\s*([\d.]+)", re.IGNORECASE)
DEROGADO_TEXT_RE = re.compile(
    r"^(?:Art[íi]culo|ART[ÍI]CULO|Art\.?)?\s*[0-9A-Za-z°º.\-]*\s*[\-–—.]?\s*(?:DEROGAD[OA]|Suprimid[oa])\b",
    re.IGNORECASE,
)

LEGISLATIVE_TYPES: tuple[str, ...] = ("ley", "dl", "dfl", "cod", "tra", "lei")

CORE_12: list[dict[str, Any]] = [
    {"idNorma": 242302, "slug": "constitucion", "nombre": "Constitución Política de la República"},
    {"idNorma": 172986, "slug": "codigo_civil", "nombre": "Código Civil"},
    {"idNorma": 1984, "slug": "codigo_penal", "nombre": "Código Penal"},
    {"idNorma": 207436, "slug": "codigo_trabajo", "nombre": "Código del Trabajo"},
    {"idNorma": 6374, "slug": "codigo_tributario", "nombre": "Código Tributario"},
    {"idNorma": 22740, "slug": "codigo_procedimiento_civil", "nombre": "Código de Procedimiento Civil"},
    {"idNorma": 176595, "slug": "codigo_procesal_penal", "nombre": "Código Procesal Penal"},
    {"idNorma": 1974, "slug": "codigo_comercio", "nombre": "Código de Comercio"},
    {"idNorma": 25563, "slug": "codigo_organico_tribunales", "nombre": "Código Orgánico de Tribunales"},
    {"idNorma": 210676, "slug": "ley_19880", "nombre": "Ley N° 19.880 (Procedimientos Administrativos)"},
    {"idNorma": 191865, "slug": "ley_18575", "nombre": "LOC N° 18.575 (Bases Generales Adm. del Estado)"},
    {"idNorma": 1160403, "slug": "ley_19496", "nombre": "Ley N° 19.496 (Protección al Consumidor)"},
]

# Normas prioritarias adicionales solicitadas en Fase 1 (DL/Leyes clave)
EXTRA_PRIORITY_NORMS: list[dict[str, Any]] = [
    {"idNorma": 6368, "label": "DL 824 (Ley sobre Impuesto a la Renta)"},
    {"idNorma": 6369, "label": "DL 825 (Ley sobre Impuesto a las Ventas y Servicios / IVA)"},
    {"leyNum": 18092, "label": "Ley 18.092 (Letra de Cambio y Pagaré)"},
    {"leyNum": 20084, "label": "Ley 20.084 (Responsabilidad Penal Adolescente)"},
    {"leyNum": 20285, "label": "Ley 20.285 (Acceso a la Información Pública)"},
    {"leyNum": 19628, "label": "Ley 19.628 (Protección de la Vida Privada)"},
]


def http_get_with_backoff(
    url: str,
    headers: dict[str, str] | None = None,
    timeout: int = 35,
    rate_limit: float = 0.25,
    max_retries: int = 4,
) -> bytes:
    """Realiza GET HTTP respetando `rate_limit` y reintentando con backoff exponencial en 429/503."""
    req_headers = {"User-Agent": USER_AGENT}
    if headers:
        req_headers.update(headers)
    delay = max(rate_limit, 0.25)
    for attempt in range(max_retries + 1):
        if rate_limit > 0:
            time.sleep(rate_limit)
        req = urllib.request.Request(url, headers=req_headers)
        try:
            with urllib.request.urlopen(req, timeout=timeout) as resp:
                return resp.read()
        except urllib.error.HTTPError as exc:
            if exc.code in (429, 500, 502, 503, 504) and attempt < max_retries:
                retry = (exc.headers or {}).get("Retry-After", "")
                if retry.isdecimal() and int(retry) > 300:
                    raise
                wait = max(delay * (2**attempt), int(retry) if retry.isdecimal() else 0,
                           5 * (2**attempt) if exc.code == 429 else 0)
                print(f"[WARN] HTTP {exc.code} en {url}; reintentando en {wait:.2f}s...", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
        except (urllib.error.URLError, TimeoutError) as exc:
            if attempt < max_retries:
                wait = delay * (2**attempt)
                print(f"[WARN] Error red ({exc}); reintentando en {wait:.2f}s...", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
    raise RuntimeError(f"Agotados reintentos para {url}")


def sparql_query(query: str, rate_limit: float = 0.25, timeout: int = 45) -> list[dict[str, Any]]:
    """Ejecuta una consulta SPARQL contra `https://datos.bcn.cl/sparql`."""
    url = SPARQL_ENDPOINT + "?" + urllib.parse.urlencode(
        {"query": query, "format": "application/sparql-results+json"}
    )
    raw = http_get_with_backoff(
        url,
        headers={"Accept": "application/sparql-results+json"},
        timeout=timeout,
        rate_limit=rate_limit,
    )
    payload = json.loads(raw.decode("utf-8"))
    return payload.get("results", {}).get("bindings", [])


def query_bcn_sparql_count(rate_limit: float = 0.25) -> int | None:
    """Consulta el endpoint SPARQL público de la BCN para obtener el total de normas."""
    query = (
        "PREFIX bcnnorms: <http://datos.bcn.cl/ontologies/bcn-norms#>\n"
        "SELECT (COUNT(DISTINCT ?n) AS ?total) WHERE { ?n a bcnnorms:Norm . }"
    )
    try:
        bindings = sparql_query(query, rate_limit=rate_limit, timeout=25)
        if bindings:
            return int(bindings[0]["total"]["value"])
    except Exception as exc:
        print(f"[WARN] SPARQL BCN no disponible: {exc}", file=sys.stderr)
    return None


PISANVS_CATALOG_URL = "https://raw.githubusercontent.com/pisanvs/ley-chile/main/catalog.json"


def fetch_sparql_legislative_catalog(
    out_path: Path,
    rate_limit: float = 0.25,
    page_size: int = 2000,
    pisanvs_cache: Path = Path("data/pisanvs_catalog.json"),
) -> dict[str, Any]:
    """Construye `data/catalogo_legislativo_bcn.json` desde `pisanvs/ley-chile` `catalog.json` (espejo BCN) o SPARQL."""
    norms_by_id: dict[str, dict[str, Any]] = {}
    counts_by_type: dict[str, int] = {}

    # Intentar espejo BCN `pisanvs/ley-chile/catalog.json` (358k normas, sin timeout Virtuoso)
    try:
        if not pisanvs_cache.is_file():
            raw = http_get_with_backoff(PISANVS_CATALOG_URL, timeout=90, rate_limit=0.0)
            pisanvs_cache.parent.mkdir(parents=True, exist_ok=True)
            pisanvs_cache.write_bytes(raw)
        cat = json.loads(pisanvs_cache.read_text(encoding="utf-8"))
        for item in cat.get("entries", []):
            ntype = str(item.get("tipo", "")).lower()
            if ntype in LEGISLATIVE_TYPES:
                nid = item.get("idNorma")
                if nid is None:
                    continue
                norms_by_id[str(nid)] = {
                    "idNorma": int(nid),
                    "tipo": ntype,
                    "numero": str(item.get("numero", "")),
                    "fechaPublicacion": item.get("fechaPublicacion", ""),
                    "titulo": item.get("titulo", ""),
                }
                counts_by_type[ntype] = counts_by_type.get(ntype, 0) + 1

        payload = {
            "fuente": PISANVS_CATALOG_URL,
            "tiposIncluidos": list(LEGISLATIVE_TYPES),
            "totalRegistros": len(norms_by_id),
            "conteoPorTipo": counts_by_type,
            "normas": list(norms_by_id.values()),
        }
        out_path.parent.mkdir(parents=True, exist_ok=True)
        out_path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"[OK] Catálogo legislativo guardado en {out_path} ({len(norms_by_id)} normas)")
        return payload
    except Exception as exc:
        print(f"[WARN] Espejo pisanvs no disponible ({exc}); intentando SPARQL...", file=sys.stderr)

    for ntype in LEGISLATIVE_TYPES:
        offset = 0
        type_count = 0
        while True:
            query = (
                "PREFIX bcnnorms: <http://datos.bcn.cl/ontologies/bcn-norms#>\n"
                "SELECT ?n ?code ?num WHERE {\n"
                f"  ?n a bcnnorms:Norm ;\n"
                f"     bcnnorms:type <http://datos.bcn.cl/recurso/cl/norma/tipo#{ntype}> .\n"
                "  OPTIONAL { ?n bcnnorms:leychileCode ?code . }\n"
                "  OPTIONAL { ?n bcnnorms:hasNumber ?num . }\n"
                f"}} LIMIT {page_size} OFFSET {offset}"
            )
            rows = sparql_query(query, rate_limit=rate_limit, timeout=60)
            if not rows:
                break
            for row in rows:
                uri = row["n"]["value"]
                code_raw = row.get("code", {}).get("value", "")
                key = code_raw if code_raw else uri
                norms_by_id[key] = {
                    "idNorma": int(code_raw) if code_raw.isdigit() else None,
                    "uri": uri,
                    "tipo": ntype,
                    "numero": row.get("num", {}).get("value", ""),
                }
            type_count += len(rows)
            if len(rows) < page_size:
                break
            offset += page_size
        counts_by_type[ntype] = type_count

    payload = {
        "fuente": SPARQL_ENDPOINT,
        "tiposIncluidos": list(LEGISLATIVE_TYPES),
        "totalRegistros": len(norms_by_id),
        "conteoPorTipo": counts_by_type,
        "normas": list(norms_by_id.values()),
    }
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[OK] Catálogo legislativo SPARQL guardado en {out_path} ({len(norms_by_id)} normas)")
    return payload


def fetch_bcn_rest_catalog(api_key: str, rate_limit: float = 0.25) -> list[int] | None:
    """Consulta opcional al servicio REST v1 `/servicio/39/` de la BCN si se provee API key."""
    try:
        raw = http_get_with_backoff(
            BCN_REST_ALL_IDS_URL,
            headers={"X-API-KEY": api_key},
            timeout=30,
            rate_limit=rate_limit,
        ).decode("utf-8", errors="replace")
        return [int(m) for m in re.findall(r"<idNorma>(\d+)</idNorma>", raw)]
    except Exception as exc:
        print(f"[WARN] REST API /servicio/39/ falló: {exc}", file=sys.stderr)
    return None


def normalize_tipo_key(raw_tipo: str) -> str:
    """Normaliza `official_type` / `tipoNorma` a clave canónica (`ley`, `dl`, `dfl`, `dto`, `otro`)."""
    t = raw_tipo.strip().lower()
    if "decreto con fuerza de ley" in t or t == "dfl":
        return "dfl"
    if "decreto ley" in t or t == "dl":
        return "dl"
    if t in ("ley", "lei") or t.startswith("ley"):
        return "ley"
    if "decreto" in t or t == "dto":
        return "dto"
    return t or "otro"


def index_legalize_cl(
    corpus_dir: Path,
) -> tuple[dict[int, dict[str, Any]], dict[tuple[str, str], dict[str, Any]]]:
    """Indexa todas las normas de `data/legalize-cl/cl/` por `idNorma` y por `(tipoNorma, numero)`."""
    by_id: dict[int, dict[str, Any]] = {}
    by_tipo_num: dict[tuple[str, str], dict[str, Any]] = {}
    if not corpus_dir.is_dir():
        return by_id, by_tipo_num

    for path in sorted(corpus_dir.glob("*.md")):
        text = path.read_text(encoding="utf-8", errors="replace")
        meta, _ = parse_frontmatter(text)
        nid = extract_id_norma(meta)
        if nid is None:
            continue
        entry = {
            "idNorma": nid,
            "file": str(path),
            "title": meta.get("title", path.stem),
            "rank": meta.get("rank", ""),
            "status": meta.get("status", ""),
            "official_type": meta.get("official_type", ""),
            "official_number": meta.get("official_number", ""),
        }
        by_id[nid] = entry
        tipo_key = normalize_tipo_key(entry["official_type"])
        if entry["official_number"]:
            num_clean = re.sub(r"\D", "", entry["official_number"])
            if num_clean:
                by_tipo_num[(tipo_key, num_clean)] = entry

    return by_id, by_tipo_num


def classify_article(art: dict[str, Any]) -> tuple[str, str, str, list[int]]:
    """Extrae número limpio, estado (vigente/derogado/transitorio), resumen y citas a Ley N°."""
    texto = str(art.get("texto", "")).strip()
    numero = numero_articulo(art)

    derogado_attr = str(art.get("derogado", "")).lower()
    ruta_str = " ".join(art.get("ruta", [])).lower()
    tipo_parte = str(art.get("tipoParte", "")).lower()

    if ("derogad" in derogado_attr and "no derogad" not in derogado_attr) or DEROGADO_TEXT_RE.match(
        texto
    ):
        estado = "derogado"
    elif "transitori" in ruta_str or "transitori" in tipo_parte or "transitori" in numero.lower():
        estado = "transitorio"
    else:
        estado = "vigente"

    citas: list[int] = []
    seen_citas: set[int] = set()
    for m in LEY_CITE_RE.finditer(texto):
        digits = re.sub(r"\D", "", m.group(1))
        if digits:
            val = int(digits)
            if val not in seen_citas:
                seen_citas.add(val)
                citas.append(val)

    resumen = texto[:160].replace("\n", " ").strip()
    return numero, estado, resumen, citas


def download_and_parse_norm(
    out_corpus_dir: Path,
    id_norma: int | None = None,
    id_ley: int | None = None,
    slug: str | None = None,
    nombre: str | None = None,
    resume: bool = False,
    rate_limit: float = 0.25,
) -> dict[str, Any] | None:
    """Descarga XML BCN (por idNorma o idLey) y genera JSON enriquecido en `data/corpus/<idNorma>.json`."""
    out_corpus_dir.mkdir(parents=True, exist_ok=True)
    if resume and id_norma is not None:
        existing_json = out_corpus_dir / f"{id_norma}.json"
        if existing_json.is_file():
            data = json.loads(existing_json.read_text(encoding="utf-8"))
            return {
                "idNorma": id_norma,
                "slug": slug or data.get("slug", f"norma_{id_norma}"),
                "nombre": nombre or data.get("nombre", data.get("tituloOficial", "")),
                "jsonPath": str(existing_json),
                "xmlPath": str(out_corpus_dir / f"{id_norma}.xml"),
                "totalArticulos": data.get("totalArticulos", 0),
                "vigentes": data.get("vigentes", 0),
                "derogados": data.get("derogados", 0),
                "transitorios": data.get("transitorios", 0),
                "cached": True,
            }

    if id_norma is not None:
        url = BCN_XML_URL.format(id_norma=id_norma)
    elif id_ley is not None:
        url = BCN_XML_BY_LEY_URL.format(id_ley=id_ley)
    else:
        return None

    xml_bytes = http_get_with_backoff(url, rate_limit=rate_limit)
    parsed = parse_bcn_xml(xml_bytes, fallback_id=id_norma)
    if not parsed.get("articulos") or (id_norma is not None and str(parsed.get("idNorma")) != str(id_norma)):
        raise ValueError("Respuesta incompleta o identificador BCN discordante")
    resolved_id = parsed.get("idNorma") or id_norma
    if resolved_id is None:
        return None

    xml_path = out_corpus_dir / f"{resolved_id}.xml"
    json_path = out_corpus_dir / f"{resolved_id}.json"
    if resume and json_path.is_file():
        data = json.loads(json_path.read_text(encoding="utf-8"))
        return {
            "idNorma": resolved_id,
            "slug": slug or data.get("slug", f"norma_{resolved_id}"),
            "nombre": nombre or data.get("nombre", data.get("tituloOficial", "")),
            "jsonPath": str(json_path),
            "xmlPath": str(xml_path),
            "totalArticulos": data.get("totalArticulos", 0),
            "vigentes": data.get("vigentes", 0),
            "derogados": data.get("derogados", 0),
            "transitorios": data.get("transitorios", 0),
            "cached": True,
        }

    xml_path.write_bytes(xml_bytes)

    vigentes = derogados = transitorios = 0
    enriched_articles: list[dict[str, Any]] = []
    for art in parsed["articulos"]:
        numero, estado, resumen, citas = classify_article(art)
        if estado == "vigente":
            vigentes += 1
        elif estado == "derogado":
            derogados += 1
        else:
            transitorios += 1

        enriched_articles.append(
            {
                "idParte": art.get("idParte"),
                "numero": numero,
                "tituloLibro": " > ".join(art.get("ruta", [])),
                "estado": estado,
                "fechaVersion": art.get("fechaVersion"),
                "citasNormas": citas,
                "resumen": resumen,
                "texto": art.get("texto", ""),
            }
        )

    norm_payload = {
        "idNorma": resolved_id,
        "leyConsultada": id_ley,
        "slug": slug or f"norma_{resolved_id}",
        "nombre": nombre or parsed["titulo"],
        "tituloOficial": parsed["titulo"],
        "tipoNorma": parsed["tipoNorma"],
        "numero": parsed.get("numero"),
        "fechaPromulgacion": parsed["fechaPromulgacion"],
        "fechaPublicacion": parsed["fechaPublicacion"],
        "totalArticulos": len(enriched_articles),
        "vigentes": vigentes,
        "derogados": derogados,
        "transitorios": transitorios,
        "articulos": enriched_articles,
    }
    json_path.write_text(json.dumps(norm_payload, ensure_ascii=False, indent=2), encoding="utf-8")
    return {
        "idNorma": resolved_id,
        "slug": norm_payload["slug"],
        "nombre": norm_payload["nombre"],
        "jsonPath": str(json_path),
        "xmlPath": str(xml_path),
        "totalArticulos": len(enriched_articles),
        "vigentes": vigentes,
        "derogados": derogados,
        "transitorios": transitorios,
        "cached": False,
    }


def sync_core_12(
    out_corpus_dir: Path,
    by_tipo_num: dict[tuple[str, str], dict[str, Any]],
    resume: bool = False,
    rate_limit: float = 0.25,
) -> dict[str, Any]:
    """Descarga/lee los 12 cuerpos núcleo y audita sus citas externas y derogaciones."""
    summaries: list[dict[str, Any]] = []
    all_cited_laws: dict[int, int] = {}
    repealed_cited_laws: dict[int, dict[str, Any]] = {}
    missing_cited_laws: dict[int, int] = {}

    for spec in CORE_12:
        res = download_and_parse_norm(
            out_corpus_dir,
            id_norma=spec["idNorma"],
            slug=spec["slug"],
            nombre=spec["nombre"],
            resume=resume,
            rate_limit=rate_limit,
        )
        assert res is not None
        summaries.append(res)
        norm_data = json.loads(Path(res["jsonPath"]).read_text(encoding="utf-8"))
        for art in norm_data.get("articulos", []):
            for ley_num in art.get("citasNormas", []):
                all_cited_laws[ley_num] = all_cited_laws.get(ley_num, 0) + 1
                key = ("ley", str(ley_num))
                if key in by_tipo_num:
                    if by_tipo_num[key].get("status") == "repealed":
                        repealed_cited_laws[ley_num] = {
                            "idNorma": by_tipo_num[key]["idNorma"],
                            "title": by_tipo_num[key]["title"],
                            "citations": all_cited_laws[ley_num],
                        }
                else:
                    missing_cited_laws[ley_num] = missing_cited_laws.get(ley_num, 0) + 1
        print(
            f"[OK] {res['idNorma']} ({spec['nombre']}): {res['totalArticulos']} arts "
            f"(vig={res['vigentes']}, der={res['derogados']}, trans={res['transitorios']})"
        )

    return {
        "core12": summaries,
        "totalDistinctCitedLaws": len(all_cited_laws),
        "repealedCitedInLegalizeCl": list(repealed_cited_laws.values()),
        "missingFromLegalizeClCount": len(missing_cited_laws),
        "missingFromLegalizeClTop15": sorted(
            missing_cited_laws.items(), key=lambda kv: kv[1], reverse=True
        )[:15],
        "allCitedLaws": sorted(all_cited_laws.items(), key=lambda kv: kv[1], reverse=True),
    }


def fetch_cited_norms(
    out_corpus_dir: Path,
    legislative_catalog_path: Path,
    cited_laws: list[tuple[int, int]],
    resume: bool = True,
    rate_limit: float = 0.25,
    max_new: int | None = None,
) -> dict[str, Any]:
    """Descarga todas las leyes citadas por los 12 cuerpos + normas prioritarias de Fase 1."""
    ley_num_to_id: dict[int, int] = {}
    if legislative_catalog_path.is_file():
        cat = json.loads(legislative_catalog_path.read_text(encoding="utf-8"))
        for item in cat.get("normas", []):
            if item.get("tipo") in ("ley", "lei") and item.get("idNorma"):
                num_clean = re.sub(r"\D", "", str(item.get("numero", "")))
                if num_clean:
                    ley_num_to_id.setdefault(int(num_clean), int(item["idNorma"]))

    if resume:
        for cached in out_corpus_dir.glob("*.json"):
            if cached.stem.isdigit():
                ley = json.loads(cached.read_text(encoding="utf-8")).get("leyConsultada")
                if ley:
                    ley_num_to_id.setdefault(int(ley), int(cached.stem))

    downloaded: list[dict[str, Any]] = []
    failed: list[dict[str, Any]] = []
    seen_ids: set[int] = {s["idNorma"] for s in CORE_12}

    # 1. Normas prioritarias explícitas (DL 824, DL 825, Ley 18.092, etc.)
    for extra in EXTRA_PRIORITY_NORMS:
        try:
            if "idNorma" in extra:
                nid = int(extra["idNorma"])
                if nid in seen_ids:
                    continue
                res = download_and_parse_norm(
                    out_corpus_dir, id_norma=nid, nombre=extra["label"], resume=resume, rate_limit=rate_limit
                )
            else:
                lnum = int(extra["leyNum"])
                nid = ley_num_to_id.get(lnum)
                res = download_and_parse_norm(
                    out_corpus_dir,
                    id_norma=nid,
                    id_ley=None if nid else lnum,
                    nombre=extra["label"],
                    resume=resume,
                    rate_limit=rate_limit,
                )
            if res and res["idNorma"] not in seen_ids:
                seen_ids.add(res["idNorma"])
                downloaded.append(res)
                print(f"[EXTRA] {res['idNorma']} ({res['nombre'][:55]}): {res['totalArticulos']} arts")
        except Exception as exc:
            failed.append({"target": extra, "error": str(exc)})

    # 2. Todas las leyes citadas por los 12 cuerpos nucleares
    intentos = 0
    for ley_num, _cnt in cited_laws:
        nid = ley_num_to_id.get(ley_num)
        if nid in seen_ids:
            continue
        if not (resume and nid and (out_corpus_dir / f"{nid}.json").is_file()):
            if max_new is not None and intentos >= max_new:
                break
            intentos += 1
        try:
            res = download_and_parse_norm(
                out_corpus_dir,
                id_norma=nid,
                id_ley=None if nid else ley_num,
                slug=f"ley_{ley_num}",
                resume=resume,
                rate_limit=rate_limit,
            )
            if res and res["idNorma"] not in seen_ids:
                seen_ids.add(res["idNorma"])
                downloaded.append(res)
                tag = "CACHED" if res["cached"] else "FETCHED"
                print(f"[{tag}] Ley {ley_num} -> idNorma={res['idNorma']} ({res['totalArticulos']} arts)")
        except Exception as exc:
            failed.append({"leyNum": ley_num, "idNorma": nid, "error": str(exc)})

    return {"downloadedOrCachedCount": len(downloaded), "downloaded": downloaded, "failed": failed}


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Sincroniza normativa chilena desde BCN XML, SPARQL y legalize-cl."
    )
    parser.add_argument("--legalize-dir", type=Path, default=Path("data/legalize-cl/cl"))
    parser.add_argument("--out-corpus", type=Path, default=Path("data/corpus"))
    parser.add_argument("--out-catalog", type=Path, default=Path("data/catalogo_bcn.json"))
    parser.add_argument(
        "--out-legislative-catalog",
        type=Path,
        default=Path("data/catalogo_legislativo_bcn.json"),
    )
    parser.add_argument("--api-key", type=str, default=None, help="API Key opcional BCN REST v1")
    parser.add_argument("--resume", action="store_true", help="Omitir archivos ya descargados")
    parser.add_argument(
        "--rate-limit", type=float, default=0.25, help="Pausa entre requests HTTP en segundos"
    )
    parser.add_argument(
        "--fetch-sparql-legislative",
        action="store_true",
        help="Descarga catálogo completo de ~54k normas legislativas vía SPARQL",
    )
    parser.add_argument(
        "--fetch-cited",
        action="store_true",
        help="Descarga todas las leyes citadas por los 12 cuerpos + prioritarias de Fase 1",
    )
    parser.add_argument("--max-cited", type=int, help="Tope de solicitudes a leyes citadas, sin incluir núcleo ni prioritarias")
    args = parser.parse_args()

    if args.fetch_sparql_legislative:
        fetch_sparql_legislative_catalog(
            args.out_legislative_catalog, rate_limit=args.rate_limit
        )

    sparql_total = query_bcn_sparql_count(rate_limit=args.rate_limit)
    rest_ids = (
        fetch_bcn_rest_catalog(args.api_key, rate_limit=args.rate_limit) if args.api_key else None
    )
    by_id, by_ley_num = index_legalize_cl(args.legalize_dir)
    core_audit = sync_core_12(
        args.out_corpus, by_ley_num, resume=args.resume, rate_limit=args.rate_limit
    )

    cited_summary = None
    if args.fetch_cited:
        cited_summary = fetch_cited_norms(
            args.out_corpus,
            args.out_legislative_catalog,
            core_audit["allCitedLaws"],
            max_new=args.max_cited,
            resume=args.resume,
            rate_limit=args.rate_limit,
        )

    catalog = {
        "bcnSparqlTotalNorms": sparql_total,
        "bcnRestTotalIds": len(rest_ids) if rest_ids is not None else None,
        "legalizeClIndexedCount": len(by_id),
        "core12Summary": core_audit["core12"],
        "crossRefAudit": {
            "totalDistinctCitedLaws": core_audit["totalDistinctCitedLaws"],
            "repealedCitedInLegalizeCl": core_audit["repealedCitedInLegalizeCl"],
            "missingFromLegalizeClCount": core_audit["missingFromLegalizeClCount"],
            "missingFromLegalizeClTop15": core_audit["missingFromLegalizeClTop15"],
        },
        "fase1CitedSummary": (
            {
                "downloadedOrCachedCount": cited_summary["downloadedOrCachedCount"],
                "failedCount": len(cited_summary["failed"]),
                "failed": cited_summary["failed"],
            }
            if cited_summary
            else None
        ),
        "legalizeClIndex": list(by_id.values()),
    }
    args.out_catalog.parent.mkdir(parents=True, exist_ok=True)
    args.out_catalog.write_text(
        json.dumps(catalog, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    if cited_summary and cited_summary["failed"]:
        print(f"Sincronización parcial. Revisar {args.out_catalog}", file=sys.stderr)
        return 1
    print(f"[OK] Catálogo BCN + auditoría guardado en {args.out_catalog}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""
ingest_chile_law.py - Ingesta limpia del corpus `lexifina/chile-law` (382 cuerpos normativos,
un archivo `art-*.md` por artículo sin `<Anotaciones>`) hacia `data/corpus_chile_law/<slug>.json`
y generación de `data/bcn_hashes.json` (rastreable en Git para CI sin `SKIP`).

Uso:
    python scripts/ingest_chile_law.py
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any

from articulos_bcn import ART_NUM_FROM_TEXT_RE as ART_HEADER_NUM_RE, buscar_texto

ID_NORMA_URL_RE = re.compile(r"idNorma=(\d+)")
LEY_CITE_RE = re.compile(r"Ley\s+N[°º]?\s*([\d.]+)", re.IGNORECASE)
DEROGADO_RE = re.compile(
    r"^(?:Art[íi]culo|ART[ÍI]CULO|Art\.?)?\s*[0-9A-Za-z°º.\-]*\s*[\-–—.]?\s*(?:DEROGAD[OA]|Suprimid[oa])\b",
    re.IGNORECASE,
)

# Artículos formalizados en Nivel B cuya integridad se sella en `data/bcn_hashes.json` (>= 300)
LEVEL_B_TARGETS: list[dict[str, Any]] = [
    {"norma": "Constitución Política", "leanFile": "LeyChilena/Constitucion/CPR.lean", "idNorma": 242302, "slug": "constitucion", "articulos": ["1", "4", "5", "6", "7", "8", "10", "11", "13", "14", "16", "17", "19", "20", "21", "32", "63", "65", "66", "93"]},
    {"norma": "Código Civil", "leanFile": "LeyChilena/Codigos/CodigoCivil.lean", "idNorma": 172986, "slug": "codigo-civil", "articulos": ["1", "2", "3", "4", "6", "7", "8", "9", "14", "19", "20", "21", "22", "23", "24", "25", "26", "48", "49", "50", "52", "53", "54", "55", "56", "57", "1445", "1447", "1545", "1546", "1547", "1548", "1551", "1556", "1557", "1681", "1682", "1683", "1698", "1866", "2314", "2329", "2465", "2469", "2472", "2492", "2509", "2514", "2515", "2520"]},
    {"norma": "Código del Trabajo", "leanFile": "LeyChilena/Codigos/CodigoTrabajo.lean", "idNorma": 207436, "slug": "codigo-trabajo", "articulos": ["1", "2", "3", "5", "7", "8", "9", "13", "22", "35 ter", "41", "42", "67", "159", "160", "161", "162", "163", "168", "169", "170", "171", "172", "173", "177", "485", "489", "510"]},
    {"norma": "Código Tributario", "leanFile": "LeyChilena/Codigos/CodigoTributario.lean", "idNorma": 6374, "slug": "codigo-tributario", "articulos": ["1", "2", "6", "8", "10", "11", "21", "24", "53", "63", "97", "123 bis", "124", "126", "131", "200"]},
    {"norma": "Código de Comercio", "leanFile": "LeyChilena/Codigos/CodigoComercio.lean", "idNorma": 1974, "slug": "codigo-comercio", "articulos": ["1", "2", "3", "4", "5", "6", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "822"]},
    {"norma": "Código Penal", "leanFile": "LeyChilena/Codigos/CodigoPenal.lean", "idNorma": 1984, "slug": "codigo-penal", "articulos": ["1", "3", "7", "10", "11", "12", "14", "15", "18", "21", "50", "51", "68", "93", "94", "95", "97"]},
    {"norma": "Código Procesal Penal", "leanFile": "LeyChilena/Codigos/CodigoProcesalPenal.lean", "idNorma": 176595, "slug": "codigo-procesal-penal", "articulos": ["1", "4", "5", "8", "9", "14", "17", "131", "140", "233", "247", "250", "276", "372"]},
    {"norma": "Código de Procedimiento Civil", "leanFile": "LeyChilena/Codigos/CodigoProcedimientoCivil.lean", "idNorma": 22740, "slug": "codigo-procedimiento-civil", "articulos": ["1", "6", "40", "48", "64", "66", "152", "158", "170", "174", "182", "189", "254", "258", "770"]},
    {"norma": "Código Orgánico de Tribunales", "leanFile": "LeyChilena/Codigos/CodigoOrganicoTribunales.lean", "idNorma": 25563, "slug": "codigo-organico-tribunales", "articulos": ["1", "2", "3", "4", "5", "7", "10", "11", "108", "109", "110", "111", "134", "195", "196"]},
    {"norma": "Ley N° 19.496", "leanFile": "LeyChilena/Leyes/Ley19496.lean", "idNorma": 1160403, "slug": "ley-19496", "articulos": ["1", "3", "4", "16", "19", "20", "21", "24", "26"]},
    {"norma": "Ley N° 19.880", "leanFile": "LeyChilena/Leyes/Ley19880.lean", "idNorma": 210676, "slug": "ley-19880", "articulos": ["1", "3", "7", "11", "13", "15", "17", "24", "25", "26", "27", "46", "51", "53", "59", "60", "61", "64", "65"]},
    {"norma": "LOC N° 18.575", "leanFile": "LeyChilena/Leyes/Ley18575.lean", "idNorma": 191865, "slug": "ley-18575", "articulos": ["1", "2", "3", "4", "5", "8", "9", "11", "41", "52", "54", "56", "62"]},
    {"norma": "Ley N° 18.092", "leanFile": "LeyChilena/Leyes/Ley18092.lean", "idNorma": 29517, "slug": "ley-18092", "articulos": ["1", "11", "17", "46", "47", "79", "98", "99", "100", "102", "107"]},
    {"norma": "DL 824 (LIR)", "leanFile": "LeyChilena/Leyes/DL824_LIR.lean", "idNorma": 6368, "slug": "dl-824", "articulos": ["1", "2", "14", "17", "21", "31", "42", "43", "52", "53", "54"]},
    {"norma": "DL 825 (IVA)", "leanFile": "LeyChilena/Leyes/DL825_IVA.lean", "idNorma": 6369, "slug": "dl-825", "articulos": ["1", "2", "8", "14", "23", "27 bis", "64"]},
    {"norma": "Ley N° 20.720 (Insolvencia)", "leanFile": "LeyChilena/Leyes/Ley20720_Insolvencia.lean", "idNorma": 1058072, "slug": "ley-20720", "articulos": ["1", "2", "28", "57", "115", "244"]},
    {"norma": "Ley N° 19.886 (Compras Públicas)", "leanFile": "LeyChilena/Leyes/Ley19886_ComprasPublicas.lean", "idNorma": 213004, "slug": "ley-19886", "articulos": ["1", "4", "5", "6", "8", "10", "11", "18", "24", "35 quáter"]},
    {"norma": "Ley N° 20.285 (Transparencia)", "leanFile": "LeyChilena/Leyes/Ley20285_Transparencia.lean", "idNorma": 276363, "slug": "ley-20285", "articulos": ["5", "7", "10", "11", "14", "16", "20", "21", "24", "28"]},
    {"norma": "Ley N° 19.628 (Datos Personales)", "leanFile": "LeyChilena/Leyes/Ley19628_21719_Datos.lean", "idNorma": 141599, "slug": "ley-19628", "articulos": ["1", "2", "3", "4", "5", "11", "12", "13", "16"]},
    {"norma": "Ley N° 21.719 (Datos Personales)", "leanFile": "LeyChilena/Leyes/Ley19628_21719_Datos.lean", "idNorma": 1209272, "slug": "ley-21719", "articulos": ["Primero", "14 ter"]},
    {"norma": "Ley N° 21.325 (Migración)", "leanFile": "LeyChilena/Leyes/Ley21325_Migracion.lean", "idNorma": 1158549, "slug": "ley-21325", "articulos": ["1", "9", "10", "27", "32", "69", "70", "79", "127", "129", "139", "141", "179"]},
]


def infer_tipo_norma(slug: str, title: str) -> str:
    """Infiere el tipo de norma para `compile_to_lean.py` evitando colisiones Ley/DL/DFL."""
    s = slug.lower()
    t = title.lower()
    if s == "constitucion" or "constitución política" in t:
        return "Constitución Política"
    if s.startswith("dfl-"):
        return "Decreto con Fuerza de Ley"
    if s.startswith("dl-"):
        return "Decreto Ley"
    if s in ("ley-18575", "ley-18695", "ley-18700", "ley-18603") or "orgánica constitucional" in t:
        return "Ley Orgánica Constitucional"
    if s.startswith("codigo-") or "código" in t or "codigo" in t:
        return "Ley"
    return "Ley"


def normalize_art_text(raw: str) -> str:
    """Limpia espacios manteniendo texto íntegro sin `<Anotaciones>`."""
    return re.sub(r"\s+", " ", raw).strip()


def extract_art_number(filename: str, text: str) -> str:
    """Extrae el número de artículo desde el texto o nombre de archivo."""
    m = ART_HEADER_NUM_RE.match(text)
    if m:
        return m.group(1).strip().rstrip("°º.")
    stem = Path(filename).stem
    if stem.startswith("disp-transitoria-"):
        return f"transitorio {stem.split('-')[-1].lstrip('0') or '0'}"
    if stem.startswith("art-"):
        raw = stem[4:]
        return raw.lstrip("0") or "0"
    return stem


def extract_citations(text: str) -> list[int]:
    """Extrae números enteros de leyes citadas (`Ley N° ...`)."""
    citas: list[int] = []
    seen: set[int] = set()
    for m in LEY_CITE_RE.finditer(text):
        digits = re.sub(r"\D", "", m.group(1))
        if digits:
            val = int(digits)
            if val not in seen:
                seen.add(val)
                citas.append(val)
    return citas


def ingest_act(
    chile_law_dir: Path,
    act_meta: dict[str, Any],
    out_dir: Path,
) -> dict[str, Any] | None:
    """Parsea un directorio de `data/chile-law/<slug>/` hacia `data/corpus_chile_law/<slug>.json`."""
    slug = act_meta["slug"]
    act_dir = chile_law_dir / slug
    if not act_dir.is_dir():
        return None

    url = act_meta.get("url", "")
    m_id = ID_NORMA_URL_RE.search(url)
    id_norma = int(m_id.group(1)) if m_id else None

    titulo_oficial = act_meta.get("title") or slug
    enc_path = act_dir / "encabezado.md"
    if enc_path.is_file():
        first_line = enc_path.read_text(encoding="utf-8", errors="replace").splitlines()[0].strip()
        if first_line:
            titulo_oficial = first_line

    art_files = sorted(act_dir.glob("art-*.md")) + sorted(act_dir.glob("disp-transitoria-*.md"))
    articulos: list[dict[str, Any]] = []
    vigentes = derogados = transitorios = 0

    for idx, fpath in enumerate(art_files, start=1):
        raw_text = fpath.read_text(encoding="utf-8", errors="replace")
        texto = normalize_art_text(raw_text)
        if not texto:
            continue

        is_trans = fpath.name.startswith("disp-transitoria-")
        numero = extract_art_number(fpath.name, texto)

        if DEROGADO_RE.match(texto):
            estado = "derogado"
            derogados += 1
        elif is_trans:
            estado = "transitorio"
            transitorios += 1
        else:
            estado = "vigente"
            vigentes += 1

        articulos.append(
            {
                "idParte": idx,
                "numero": numero,
                "tituloLibro": "",
                "estado": estado,
                "fechaVersion": act_meta.get("versions", [{}])[-1].get("from") if act_meta.get("versions") else None,
                "citasNormas": extract_citations(texto),
                "resumen": texto[:160],
                "texto": texto,
            }
        )

    payload = {
        "idNorma": id_norma,
        "slug": slug,
        "nombre": act_meta.get("title") or titulo_oficial,
        "tituloOficial": titulo_oficial,
        "tipoNorma": infer_tipo_norma(slug, titulo_oficial),
        "fuente": "lexifina/chile-law",
        "totalArticulos": len(articulos),
        "vigentes": vigentes,
        "derogados": derogados,
        "transitorios": transitorios,
        "articulos": articulos,
    }
    out_dir.mkdir(parents=True, exist_ok=True)
    out_path = out_dir / f"{slug}.json"
    out_path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    return {
        "slug": slug,
        "idNorma": id_norma,
        "nombre": payload["nombre"],
        "totalArticulos": len(articulos),
        "vigentes": vigentes,
        "derogados": derogados,
        "transitorios": transitorios,
        "jsonPath": str(out_path),
    }


def find_article_in_json(json_path: Path, articulo: str, huella: str | None = None) -> str | None:
    """Busca el texto de un artículo en un JSON de `corpus_chile_law` o `corpus`."""
    if not json_path.is_file():
        return None
    data = json.loads(json_path.read_text(encoding="utf-8"))
    return buscar_texto(data, articulo, huella)


def build_bcn_hashes(
    corpus_chile_law_dir: Path,
    corpus_bcn_dir: Path,
    out_hashes_path: Path,
) -> dict[str, Any]:
    """Genera `data/bcn_hashes.json` con hashes SHA-256 y snippets de todos los artículos Nivel B."""
    anteriores = {}
    if out_hashes_path.is_file():
        old = json.loads(out_hashes_path.read_text(encoding="utf-8"))
        anteriores = {(a["idNorma"], a["articulo"]): a["sha256"] for a in old["articles"]}
    entries: list[dict[str, Any]] = []
    known_ids: set[int] = set()

    # Incluir todos los idNorma de `corpus_chile_law` y `corpus`
    for p in corpus_chile_law_dir.glob("*.json"):
        if p.name.startswith("_"):
            continue
        d = json.loads(p.read_text(encoding="utf-8"))
        if d.get("idNorma"):
            known_ids.add(int(d["idNorma"]))
    if corpus_bcn_dir.is_dir():
        for p in corpus_bcn_dir.glob("*.json"):
            if p.stem.isdigit():
                known_ids.add(int(p.stem))

    for spec in LEVEL_B_TARGETS:
        nid = spec["idNorma"]
        known_ids.add(nid)
        cl_json = corpus_chile_law_dir / f"{spec['slug']}.json"
        bcn_json = corpus_bcn_dir / f"{nid}.json"

        for art_num in spec["articulos"]:
            previo = anteriores.get((nid, art_num))
            txt = find_article_in_json(bcn_json, art_num, previo)
            source = f"bcn/{nid}"
            if txt is None:
                txt = find_article_in_json(cl_json, art_num, previo)
                source = f"chile-law/{spec['slug']}"
            if txt is None:
                print(f"[WARN] No encontrado Art. {art_num} de {spec['norma']} ({nid})", file=sys.stderr)
                continue
            sha = hashlib.sha256(txt.encode("utf-8")).hexdigest()
            entries.append(
                {
                    "norma": spec["norma"],
                    "leanFile": "LeyChilena/Codigos/Plazo177.lean" if (nid, art_num) == (207436, "177") else spec["leanFile"],
                    "idNorma": nid,
                    "articulo": art_num,
                    "source": source,
                    "sha256": sha,
                    "snippet": txt[:4000],
                }
            )

    faltantes = set(anteriores) - {(a["idNorma"], a["articulo"]) for a in entries}
    if faltantes:
        raise ValueError(f"No se reemplaza el inventario con una lectura parcial. Revisar {sorted(faltantes)}")
    payload = {
        "schemaVersion": 1,
        "knownIdNormas": sorted(known_ids),
        "totalHashes": len(entries),
        "articles": entries,
    }
    out_hashes_path.parent.mkdir(parents=True, exist_ok=True)
    out_hashes_path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[OK] Hashes BCN escritos en {out_hashes_path} ({len(entries)} artículos, {len(known_ids)} idNormas)")
    return payload


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Ingesta `lexifina/chile-law` (382 actos) hacia `data/corpus_chile_law/` y genera `data/bcn_hashes.json`."
    )
    parser.add_argument("--chile-law-dir", type=Path, default=Path("data/chile-law"))
    parser.add_argument("--out-dir", type=Path, default=Path("data/corpus_chile_law"))
    parser.add_argument("--corpus-bcn-dir", type=Path, default=Path("data/corpus"))
    parser.add_argument("--out-hashes", type=Path, default=Path("data/bcn_hashes.json"))
    args = parser.parse_args()

    versions_path = args.chile_law_dir / "data" / "versions.json"
    if not versions_path.is_file():
        print(f"No existe {versions_path}", file=sys.stderr)
        return 1

    versions = json.loads(versions_path.read_text(encoding="utf-8"))
    acts = versions.get("acts", [])
    summaries: list[dict[str, Any]] = []
    total_arts = 0

    for act in acts:
        res = ingest_act(args.chile_law_dir, act, args.out_dir)
        if res:
            summaries.append(res)
            total_arts += res["totalArticulos"]

    index_path = args.out_dir / "_index.json"
    index_path.write_text(
        json.dumps(
            {
                "totalActs": len(summaries),
                "totalArticles": total_arts,
                "acts": summaries,
            },
            ensure_ascii=False,
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"[OK] Ingestados {len(summaries)} actos ({total_arts} artículos) en {args.out_dir}")

    build_bcn_hashes(args.out_dir, args.corpus_bcn_dir, args.out_hashes)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

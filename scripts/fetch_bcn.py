#!/usr/bin/env python3
"""
fetch_bcn.py - Ingesta de normativa chilena desde BCN / Ley Chile (XML -> JSON / Lean 4 stub).

Uso:
    python scripts/fetch_bcn.py --id-norma 242302 --out-json data/cpr.json --out-lean LeyChilena/Stubs/CPRStub.lean
    python scripts/fetch_bcn.py --input-xml norma.xml --out-json norma.json
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path
from typing import Any

BCN_XML_URL = "https://www.leychile.cl/Consulta/obtxml?opt=7&idNorma={id_norma}"
USER_AGENT = "ley-chilena-lean/0.1 (+https://github.com/ley-chilena-lean)"


def strip_ns(tag: str) -> str:
    """Elimina el namespace XML de una etiqueta."""
    return tag.split("}", 1)[-1] if "}" in tag else tag


def find_first_text(elem: ET.Element | None, names: tuple[str, ...]) -> str | None:
    """Busca el texto del primer subelemento cuyo nombre local coincida."""
    if elem is None:
        return None
    for child in elem.iter():
        if strip_ns(child.tag) in names and child.text and child.text.strip():
            return child.text.strip()
    return None


MARGINAL_NOTE_TAGS = frozenset(
    {"Anotaciones", "Anotacion", "Notas", "Nota", "NotaPie", "PiePagina", "Referencias", "Referencia"}
)
MARGINAL_LINE_RE = re.compile(
    r"^(?:\s{35,}\S|\s{8,}(?:CPR|LEY|L\.|D\.?F\.?L\.?|D\.?L\.?|DTO|DS|Art\.?|N[°º]|\d{2}\.\d{2}\.\d{4}|D\.O\.|único|inc\.?|y\s+\d+\s+D\.O\.|[0-9]+[°º]?\s+N[°º])(?=\s|$|\d))",
    re.IGNORECASE,
)


def strip_marginal_column(raw_text: str) -> tuple[str, list[str]]:
    """Separa por línea la columna derecha de notas marginales BCN dentro de `<Texto>`."""
    clean_lines: list[str] = []
    marginal_notes: list[str] = []
    for line in raw_text.splitlines():
        if not line.strip():
            continue
        if MARGINAL_LINE_RE.match(line):
            marginal_notes.append(line.strip())
            continue
        # Cortar en cualquier brecha interna de >= 6 espacios después del primer carácter no blanco
        lead = len(line) - len(line.lstrip())
        split_at: int | None = None
        for m in re.finditer(r" {6,}", line):
            if m.start() > lead:
                split_at = m.start()
                right = line[m.end() :].strip()
                if right:
                    marginal_notes.append(right)
                break
        left = (line[:split_at] if split_at is not None else line).strip()
        if left:
            clean_lines.append(left)
    clean_text = re.sub(r"\s+", " ", " ".join(clean_lines)).strip()
    return clean_text, marginal_notes


def collect_text_and_notes(
    elem: ET.Element | None, skip_marginal: bool = True
) -> tuple[str, list[str]]:
    """Extrae texto limpio y notas marginales separadas desde un nodo XML BCN."""
    if elem is None:
        return "", []
    raw_chunks: list[str] = []
    tag_notes: list[str] = []

    def walk(node: ET.Element) -> None:
        if skip_marginal and strip_ns(node.tag) in MARGINAL_NOTE_TAGS:
            note_txt = re.sub(r"\s+", " ", " ".join(t.strip() for t in node.itertext() if t.strip())).strip()
            if note_txt:
                tag_notes.append(note_txt)
            return
        if node.text:
            raw_chunks.append(node.text)
        for child in node:
            walk(child)
            if child.tail:
                raw_chunks.append(child.tail)

    walk(elem)
    clean_text, col_notes = strip_marginal_column("".join(raw_chunks))
    return clean_text, tag_notes + col_notes


def collect_text(elem: ET.Element | None, skip_marginal: bool = True) -> str:
    """Extrae y normaliza el texto de un nodo XML excluyendo notas marginales (`<Anotaciones>` y columna derecha)."""
    clean_text, _ = collect_text_and_notes(elem, skip_marginal=skip_marginal)
    return clean_text


def fetch_xml(id_norma: int, timeout: int = 30) -> bytes:
    """Descarga el XML oficial de una norma desde Ley Chile (BCN)."""
    url = BCN_XML_URL.format(id_norma=id_norma)
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read()


def parse_bcn_xml(xml_bytes: bytes, fallback_id: int | None = None) -> dict[str, Any]:
    """Parsea un XML de EsquemaIntercambioNorma (Ley Chile) a un diccionario estructurado."""
    root = ET.fromstring(xml_bytes)

    id_norma_str = root.attrib.get("normaId") or find_first_text(
        root, ("IdNorma", "NormaId", "Identificador")
    )
    id_norma = int(id_norma_str) if id_norma_str and id_norma_str.isdigit() else fallback_id

    titulo = find_first_text(root, ("TituloNorma", "Titulo")) or f"Norma {id_norma or 'desconocida'}"
    tipo_norma = find_first_text(root, ("Tipo", "TipoNorma")) or "Ley"
    numero = find_first_text(root, ("Numero", "NumeroNorma"))
    organismo = find_first_text(root, ("Organismo",))
    fecha_promulgacion = find_first_text(root, ("FechaPromulgacion",))
    fecha_publicacion = find_first_text(root, ("FechaPublicacion",))

    articulos: list[dict[str, Any]] = []

    def walk_estructuras(node: ET.Element, ruta: list[str]) -> None:
        local = strip_ns(node.tag)
        if local == "EstructuraFuncional":
            tipo_parte = node.attrib.get("tipoParte", "").strip()
            id_parte = node.attrib.get("idParte")
            fecha_version = node.attrib.get("fechaVersion")
            derogado = node.attrib.get("derogado", "no derogada")

            nombre_parte = None
            texto_parte = None
            notas_parte: list[str] = []
            sub_contenedores: list[ET.Element] = []

            for child in node:
                c_local = strip_ns(child.tag)
                if c_local == "Texto":
                    texto_parte, notas_parte = collect_text_and_notes(child)
                elif c_local in ("NombreParte", "TituloParte"):
                    nombre_parte = collect_text(child)
                elif c_local in ("EstructurasFuncionales", "EstructuraFuncional"):
                    sub_contenedores.append(child)

            nueva_ruta = list(ruta)
            if nombre_parte and tipo_parte.lower() not in ("artículo", "articulo"):
                nueva_ruta.append(nombre_parte)

            is_article = "art" in tipo_parte.lower() or (
                texto_parte is not None and not sub_contenedores
            )
            if is_article and texto_parte:
                art_obj: dict[str, Any] = {
                    "idParte": id_parte,
                    "tipoParte": tipo_parte or "Artículo",
                    "numero": nombre_parte or f"#{len(articulos) + 1}",
                    "ruta": ruta,
                    "fechaVersion": fecha_version,
                    "derogado": derogado,
                    "texto": texto_parte,
                }
                if notas_parte:
                    art_obj["notasMarginales"] = notas_parte
                articulos.append(art_obj)

            for sub in sub_contenedores:
                walk_estructuras(sub, nueva_ruta)
        else:
            for child in node:
                walk_estructuras(child, ruta)

    walk_estructuras(root, [])

    return {
        "fuente": "BCN / Ley Chile (obtxml)",
        "idNorma": id_norma,
        "titulo": titulo,
        "tipoNorma": tipo_norma,
        "numero": numero,
        "organismo": organismo,
        "fechaPromulgacion": fecha_promulgacion,
        "fechaPublicacion": fecha_publicacion,
        "totalArticulos": len(articulos),
        "articulos": articulos,
    }


def sanitize_ident(raw: str, prefix: str = "art") -> str:
    """Convierte un número de artículo en un identificador Lean válido."""
    cleaned = re.sub(r"[^a-zA-Z0-9_]", "_", raw.strip().lower())
    cleaned = re.sub(r"_+", "_", cleaned).strip("_")
    if not cleaned:
        return prefix
    return f"{prefix}_{cleaned}"


def infer_jerarquia(tipo_norma: str | None) -> str:
    """Mapea el tipo de norma BCN a un constructor válido de `JerarquiaNormativa`."""
    t = (tipo_norma or "").lower()
    if "orgánica constitucional" in t or "organica constitucional" in t or t == "loc":
        return ".leyOrganicaConst"
    if "quórum calificado" in t or "quorum calificado" in t or t == "lqc":
        return ".leyQuorumCalificado"
    if "tratado" in t:
        return ".tratadoDDHH"
    if "constitución" in t or "constitucion" in t:
        return ".constitucion"
    if "decreto con fuerza de ley" in t or "dfl" in t or "decreto ley" in t or t == "dl":
        return ".leyOrdinaria"
    if "resolución" in t or "resolucion" in t:
        return ".resolucion"
    if "reglamento" in t or "decreto" in t:
        return ".reglamento"
    return ".leyOrdinaria"


def generate_lean_stub(data: dict[str, Any], namespace: str, limit: int | None = None) -> str:
    """Genera un archivo stub Lean 4 con referencias BCN trazables para cada artículo."""
    id_norma = data.get("idNorma")
    id_norma_lean = f"some {id_norma}" if id_norma is not None else "none"
    titulo = str(data.get("titulo", "Norma sin título")).replace('"', '\\"')
    jerarquia = infer_jerarquia(data.get("tipoNorma"))

    lines = [
        "/-",
        f"  Stub generado automáticamente desde BCN / Ley Chile.",
        f"  Norma: {data.get('titulo')} (idNorma: {id_norma})",
        "-/",
        "",
        "import LeyChilena.Kernel.TiposBasicos",
        "import LeyChilena.Kernel.Jerarquia",
        "import LeyChilena.Kernel.Reglas",
        "",
        f"namespace {namespace}",
        "",
        "open LeyChilena.Kernel",
        "",
        f"def refNorma (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=",
        f"  {{ idNorma := {id_norma_lean}",
        f'    nombreNorma := "{titulo}"',
        "    articulo := articulo",
        "    inciso := inciso",
        f"    jerarquia := {jerarquia} }}",
        "",
    ]

    articulos = data.get("articulos", [])
    if limit is not None:
        articulos = articulos[:limit]

    seen_names: dict[str, int] = {}
    for art in articulos:
        num = str(art.get("numero", "")).strip()
        base_name = sanitize_ident(num, prefix="refArt")
        count = seen_names.get(base_name, 0) + 1
        seen_names[base_name] = count
        fn_name = base_name if count == 1 else f"{base_name}_{count}"

        texto_preview = str(art.get("texto", "")).replace("-/", "- /").replace("/-", "/ -")
        if len(texto_preview) > 280:
            texto_preview = texto_preview[:277] + "..."
        num_escaped = num.replace('"', '\\"')

        lines.extend(
            [
                "/--",
                f"  Artículo {num} (estado: {art.get('derogado', 'desconocido')}).",
                f"  {texto_preview}",
                "-/",
                f'def {fn_name} : ReferenciaBCN := refNorma "{num_escaped}"',
                "",
            ]
        )

    lines.append(f"end {namespace}")
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Descarga o parsea XML de Ley Chile (BCN) hacia JSON y stubs de Lean 4."
    )
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--id-norma", type=int, help="Identificador idNorma en Ley Chile (ej. 242302)")
    group.add_argument("--input-xml", type=Path, help="Ruta a un archivo XML local de Ley Chile")
    parser.add_argument("--out-json", type=Path, help="Ruta de salida para JSON estructurado")
    parser.add_argument("--out-lean", type=Path, help="Ruta de salida para stub Lean 4")
    parser.add_argument(
        "--namespace",
        default="LeyChilena.Stubs.NormaBCN",
        help="Namespace Lean 4 para el stub generado",
    )
    parser.add_argument(
        "--limit",
        type=int,
        default=None,
        help="Cantidad máxima de artículos a incluir en el stub Lean",
    )

    args = parser.parse_args()

    try:
        if args.input_xml:
            xml_bytes = args.input_xml.read_bytes()
            data = parse_bcn_xml(xml_bytes)
        else:
            xml_bytes = fetch_xml(args.id_norma)
            data = parse_bcn_xml(xml_bytes, fallback_id=args.id_norma)
    except (OSError, urllib.error.URLError, ET.ParseError) as exc:
        print(f"Error al obtener o parsear XML de BCN: {exc}", file=sys.stderr)
        return 1

    if args.out_json:
        args.out_json.parent.mkdir(parents=True, exist_ok=True)
        args.out_json.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"JSON escrito en {args.out_json} ({data['totalArticulos']} artículos)")

    if args.out_lean:
        args.out_lean.parent.mkdir(parents=True, exist_ok=True)
        stub = generate_lean_stub(data, namespace=args.namespace, limit=args.limit)
        args.out_lean.write_text(stub, encoding="utf-8")
        print(f"Stub Lean escrito en {args.out_lean}")

    if not args.out_json and not args.out_lean:
        print(json.dumps(data, ensure_ascii=False, indent=2))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

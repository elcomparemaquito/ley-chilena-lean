#!/usr/bin/env python3
"""
parse_md.py - Ingesta de legislación chilena en Markdown (.md) hacia JSON y stubs Lean 4.

Soporta nativamente el formato de `legalize-dev/legalize-cl` (`cl/CL-<idNorma>.md`), así como
archivos Markdown locales con frontmatter YAML opcional y encabezados de Libro/Título/Artículo.

Uso:
    python scripts/parse_md.py --id-norma 242302 --out-json data/cpr.json --out-lean LeyChilena/Stubs/CPRStub.lean
    python scripts/parse_md.py --input-md CL-242302.md --out-json data/cpr.json
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any

from fetch_bcn import generate_lean_stub

LEGALIZE_CL_RAW_URL = (
    "https://raw.githubusercontent.com/legalize-dev/legalize-cl/main/cl/CL-{id_norma}.md"
)
USER_AGENT = "ley-chilena-lean/0.1 (+https://github.com/ley-chilena-lean)"

ARTICLE_HEADING_RE = re.compile(
    r"^(?:#{1,6}\s+|\*\*)?(?:Art[íi]culo|ART[ÍI]CULO|Art\.)\s+([^\n:*]+?)(?:\*\*)?(?:\s*[:.\-–—]\s*(.*))?$"
)
SECTION_HEADING_RE = re.compile(r"^(#{1,6})\s+(.+?)\s*$")


def fetch_legalize_cl_md(id_norma: int, timeout: int = 30) -> str:
    """Descarga un archivo `.md` directamente desde `legalize-dev/legalize-cl`."""
    url = LEGALIZE_CL_RAW_URL.format(id_norma=id_norma)
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read().decode("utf-8")


def parse_frontmatter(text: str) -> tuple[dict[str, str], str]:
    """Extrae metadatos YAML simples al inicio del Markdown si existen."""
    if not text.startswith("---"):
        return {}, text
    lines = text.splitlines()
    end_idx = None
    for idx in range(1, len(lines)):
        if lines[idx].strip() == "---":
            end_idx = idx
            break
    if end_idx is None:
        return {}, text

    meta: dict[str, str] = {}
    for line in lines[1:end_idx]:
        if ":" in line:
            k, v = line.split(":", 1)
            meta[k.strip()] = v.strip().strip('"').strip("'")
    body = "\n".join(lines[end_idx + 1 :])
    return meta, body


def extract_id_norma(meta: dict[str, str], fallback_id: int | None = None) -> int | None:
    """Extrae `idNorma` desde campos como `idNorma`, `identifier: CL-242302` o `source`."""
    for key in ("idNorma", "id_norma", "id", "identifier"):
        raw = meta.get(key, "")
        m = re.search(r"(\d+)", raw)
        if m:
            return int(m.group(1))
    source = meta.get("source", "")
    m = re.search(r"idNorma=(\d+)", source)
    if m:
        return int(m.group(1))
    return fallback_id


def infer_tipo_from_meta(meta: dict[str, str]) -> str:
    """Combina `rank` y `official_type` de legalize-cl para mapear `JerarquiaNormativa`."""
    rank = meta.get("rank", "").lower()
    official_type = meta.get("official_type", "").lower()
    if rank == "constitucion":
        return "Constitución Política"
    if "orgánica" in rank or "organica" in rank or "loc" in rank:
        return "Ley Orgánica Constitucional"
    if "quorum" in rank or "quórum" in rank:
        return "Ley de Quórum Calificado"
    if official_type:
        return meta["official_type"]
    return meta.get("tipo") or meta.get("tipoNorma") or "Ley"


def parse_markdown_law(
    md_text: str,
    default_title: str = "Norma sin título",
    fallback_id: int | None = None,
) -> dict[str, Any]:
    """Parsea un documento Markdown de ley chilena en artículos estructurados."""
    meta, body = parse_frontmatter(md_text)
    titulo = meta.get("title") or meta.get("titulo") or default_title
    id_norma = extract_id_norma(meta, fallback_id=fallback_id)
    tipo_norma = infer_tipo_from_meta(meta)

    ruta: list[str] = []
    articulos: list[dict[str, Any]] = []
    current_art: dict[str, Any] | None = None
    buffer: list[str] = []

    def flush_article() -> None:
        nonlocal current_art, buffer
        if current_art is not None:
            current_art["texto"] = re.sub(r"\s+", " ", " ".join(buffer)).strip()
            if current_art["texto"]:
                articulos.append(current_art)
        current_art = None
        buffer = []

    for raw_line in body.splitlines():
        line = raw_line.strip()
        if not line:
            continue

        art_match = ARTICLE_HEADING_RE.match(line)
        if art_match:
            flush_article()
            num = art_match.group(1).strip()
            inline_text = (art_match.group(2) or "").strip()
            current_art = {
                "tipoParte": "Artículo",
                "numero": num,
                "ruta": list(ruta),
                "derogado": "no derogada",
                "texto": "",
            }
            if inline_text:
                buffer.append(inline_text)
            continue

        sec_match = SECTION_HEADING_RE.match(line)
        if sec_match:
            flush_article()
            level = len(sec_match.group(1))
            sec_title = sec_match.group(2).strip()
            if level == 1 and titulo == default_title:
                titulo = sec_title
            else:
                ruta = ruta[: max(0, level - 2)]
                ruta.append(sec_title)
            continue

        if current_art is not None:
            buffer.append(line)

    flush_article()

    return {
        "fuente": meta.get("source") or "Markdown (.md)",
        "idNorma": id_norma,
        "identifier": meta.get("identifier"),
        "titulo": titulo,
        "tipoNorma": tipo_norma,
        "numero": meta.get("official_number"),
        "organismo": meta.get("department"),
        "estado": meta.get("status"),
        "fechaPublicacion": meta.get("publication_date") or meta.get("fechaPublicacion") or meta.get("fecha"),
        "ultimaActualizacion": meta.get("last_updated"),
        "totalArticulos": len(articulos),
        "articulos": articulos,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Parsea legislación chilena en Markdown (.md) hacia JSON y stubs de Lean 4."
    )
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--input-md", type=Path, help="Archivo Markdown local de entrada")
    group.add_argument(
        "--id-norma",
        type=int,
        help="Descarga `cl/CL-<idNorma>.md` directamente desde `legalize-dev/legalize-cl`",
    )
    parser.add_argument("--save-md", type=Path, help="Guarda el Markdown descargado en esta ruta")
    parser.add_argument("--out-json", type=Path, help="Ruta de salida para JSON estructurado")
    parser.add_argument("--out-lean", type=Path, help="Ruta de salida para stub Lean 4")
    parser.add_argument(
        "--namespace",
        default="LeyChilena.Stubs.NormaMD",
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
        if args.input_md:
            md_text = args.input_md.read_text(encoding="utf-8")
            default_title = args.input_md.stem
            fallback_id = None
        else:
            md_text = fetch_legalize_cl_md(args.id_norma)
            default_title = f"CL-{args.id_norma}"
            fallback_id = args.id_norma
            if args.save_md:
                args.save_md.parent.mkdir(parents=True, exist_ok=True)
                args.save_md.write_text(md_text, encoding="utf-8")
                print(f"Markdown guardado en {args.save_md}")
    except (OSError, urllib.error.URLError) as exc:
        print(f"Error al obtener o leer Markdown: {exc}", file=sys.stderr)
        return 1

    data = parse_markdown_law(md_text, default_title=default_title, fallback_id=fallback_id)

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

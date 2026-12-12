#!/usr/bin/env python3
"""
compile_to_lean.py - Compila un JSON de `data/corpus/<idNorma>.json` hacia un módulo
Lean 4 completo usando `LeyChilena.Kernel.NormaCompleta` (`CuerpoNormativoCompleto`).

Divide los artículos en bloques (`private def bloque0`, `bloque1`, ...) de `--chunk-size`
elementos (por defecto 150) para evitar límites de recursión o heartbeats en Lean 4.

Uso:
    python scripts/compile_to_lean.py --input-json data/corpus/242302.json --out-lean LeyChilena/Constitucion/CPR_Completa.lean
    python scripts/compile_to_lean.py --input-json data/corpus/172986.json --out-lean LeyChilena/Codigos/CodigoCivil_Completo.lean
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
from typing import Any

from articulos_bcn import numero_articulo

LOC_IDS = {191865, 25563}


def lean_str(value: str) -> str:
    escaped = (
        value.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\r", " ")
        .replace("\n", " ")
        .replace("\t", " ")
    )
    return f'"{escaped}"'


def infer_namespace(out_lean: Path) -> str:
    parts = list(out_lean.with_suffix("").parts)
    if "LeyChilena" in parts:
        idx = parts.index("LeyChilena")
        return ".".join(parts[idx:])
    return f"LeyChilena.{out_lean.stem}"


def infer_jerarquia(id_norma: int, tipo_norma: str) -> str:
    if id_norma == 242302 or "constituc" in tipo_norma.lower():
        return ".constitucion"
    if id_norma in LOC_IDS or "orgánica constitucional" in tipo_norma.lower():
        return ".leyOrganicaConst"
    if "quórum calificado" in tipo_norma.lower() or "quorum calificado" in tipo_norma.lower():
        return ".leyQuorumCalificado"
    return ".leyOrdinaria"


def map_estado(estado: str) -> str:
    e = estado.strip().lower()
    if e == "derogado":
        return ".derogado"
    if e == "transitorio":
        return ".transitorio"
    return ".vigente"


def compile_json_to_lean(
    data: dict[str, Any],
    namespace: str,
    out_label: str,
    def_name: str = "cuerpo",
    jerarquia: str | None = None,
    chunk_size: int = 150,
) -> str:
    id_norma = int(data["idNorma"])
    nombre = str(data.get("nombre") or data.get("tituloOficial") or f"Norma {id_norma}")
    tipo_norma = str(data.get("tipoNorma") or "")
    jer = jerarquia or infer_jerarquia(id_norma, tipo_norma)
    articulos = data.get("articulos", [])
    total = len(articulos)
    vig = sum(1 for a in articulos if map_estado(a.get("estado", "vigente")) == ".vigente")
    der = sum(1 for a in articulos if map_estado(a.get("estado", "vigente")) == ".derogado")
    trans = sum(1 for a in articulos if map_estado(a.get("estado", "vigente")) == ".transitorio")

    lines: list[str] = [
        "/-",
        f"  {out_label}",
        f"  Cuerpo normativo completo de {nombre} (idNorma BCN: {id_norma}).",
        f"  Total: {total} artículos (vigentes: {vig}, derogados: {der}, transitorios: {trans}).",
        f"  Generado automáticamente desde `data/corpus/{id_norma}.json`.",
        "-/",
        "",
        "import LeyChilena.Kernel.NormaCompleta",
        "",
        f"namespace {namespace}",
        "",
        "open LeyChilena.Kernel",
        "",
        f"/-- Referencia oficial BCN para {nombre}. -/",
        "def refNorma : ReferenciaBCN :=",
        f"  {{ idNorma := some {id_norma}",
        f"    nombreNorma := {lean_str(nombre)}",
        '    articulo := "completo"',
        f"    jerarquia := {jer} }}",
        "",
    ]

    bloque_names: list[str] = []
    bloque_sizes: list[tuple[str, int]] = []
    for start in range(0, total, chunk_size):
        bname = f"bloque{start // chunk_size}"
        bloque_names.append(bname)
        chunk = articulos[start : start + chunk_size]
        bloque_sizes.append((bname, len(chunk)))
        lines.append(f"private def {bname} : Array ArticuloFormal := #[")
        for i, art in enumerate(chunk):
            comma = "," if i + 1 < len(chunk) else ""
            citas = ", ".join(str(int(c)) for c in art.get("citasNormas", []))
            lines.append(
                f"  {{ numero := {lean_str(numero_articulo(art))}, "
                f"tituloLibro := {lean_str(str(art.get('tituloLibro', '')))}, "
                f"estado := {map_estado(str(art.get('estado', 'vigente')))}, "
                f"resumen := {lean_str(str(art.get('resumen', '')))}, "
                f"citasNormas := [{citas}] }}{comma}"
            )
        lines.append("]")
        lines.append("")

    concat_expr = " ++ ".join(bloque_names) if bloque_names else "#[]"
    lines.extend([
        f"/-- Arreglo completo de los {total} artículos de {nombre}. -/",
        "def articulos : Array ArticuloFormal :=",
        f"  {concat_expr}",
        "",
        f"/-- Instancia de `CuerpoNormativoCompleto` para {nombre}. -/",
        f"def {def_name} : CuerpoNormativoCompleto :=",
        "  { ref := refNorma",
        f"    totalArticulos := {total}",
        "    articulos := articulos }",
        "",
        "theorem total_articulos_declarado :",
        f"    {def_name}.totalArticulos = {total} := rfl",
        "",
        "theorem referencia_id :",
        f"    {def_name}.ref.idNorma = some {id_norma} := rfl",
        "",
        f"end {namespace}",
        "",
    ])
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description="Compila JSON de corpus BCN a Lean 4 (NormaCompleta).")
    parser.add_argument("--input-json", required=True, help="Ruta al archivo data/corpus/<idNorma>.json")
    parser.add_argument("--out-lean", required=True, help="Ruta de salida .lean")
    parser.add_argument("--namespace", help="Namespace Lean 4 (opcional, inferido desde --out-lean)")
    parser.add_argument("--def-name", default="cuerpo", help="Nombre de la definición principal (default: cuerpo)")
    parser.add_argument("--jerarquia", help="Constructor de JerarquiaNormativa (opcional)")
    parser.add_argument("--chunk-size", type=int, default=40, help="Artículos por bloque (default: 40)")
    args = parser.parse_args()

    in_path = Path(args.input_json)
    out_path = Path(args.out_lean)
    data = json.loads(in_path.read_text(encoding="utf-8"))
    ns = args.namespace or infer_namespace(out_path)
    out_label = str(out_path).replace("\\", "/")

    lean_src = compile_json_to_lean(
        data=data,
        namespace=ns,
        out_label=out_label,
        def_name=args.def_name,
        jerarquia=args.jerarquia,
        chunk_size=args.chunk_size,
    )
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(lean_src, encoding="utf-8")
    print(f"Generado {out_path} ({len(data.get('articulos', []))} artículos, namespace {ns})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

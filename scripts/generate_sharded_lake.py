#!/usr/bin/env python3
"""
generate_sharded_lake.py - Agrupa módulos Lean 4 generados (`Ley_<id>.lean`) en
bibliotecas Lake fragmentadas (*shards*) por rango de `idNorma` o tamaño fijo,
evitando errores `std::bad_alloc` al escalar hacia las 54.208 normas legislativas.

Uso:
    python scripts/generate_sharded_lake.py --input-dir LeyChilena/LeyesCitadas --shard-size 200
"""

from __future__ import annotations

import argparse
import json
import math
import re
from pathlib import Path


ID_PATTERN = re.compile(r"(\d+)")


def extract_numeric_id(path: Path) -> int:
    m = ID_PATTERN.search(path.stem)
    return int(m.group(1)) if m else 0


def module_name_from_path(path: Path, root: Path) -> str:
    rel = path.relative_to(root).with_suffix("")
    return ".".join(rel.parts)


def generate_shards(
    input_dir: Path,
    project_root: Path,
    out_dir: Path,
    out_toml: Path,
    shard_size: int = 200,
    dry_run: bool = False,
) -> dict[str, int]:
    if not input_dir.exists():
        files: list[Path] = []
    else:
        files = sorted(
            [p for p in input_dir.rglob("*.lean") if p.is_file()],
            key=extract_numeric_id,
        )

    shards: list[list[Path]] = [
        files[i : i + shard_size] for i in range(0, len(files), shard_size)
    ]

    toml_lines: list[str] = [
        "# Generado automáticamente por scripts/generate_sharded_lake.py",
        "# Permite compilar por lotes (`lake build LeyChilena_Shard_000`) sin agotar RAM.",
        'name = "ley-chilena-lean"',
        'version = "1.0.0"',
        'defaultTargets = ["LeyChilena"]',
        "",
        "[[lean_lib]]",
        'name = "LeyChilena"',
        "",
    ]

    if not dry_run:
        out_dir.mkdir(parents=True, exist_ok=True)

    for idx, chunk in enumerate(shards):
        shard_mod = f"Shard_{idx:03d}"
        lib_name = f"LeyChilena_Shard_{idx:03d}"
        min_id = extract_numeric_id(chunk[0])
        max_id = extract_numeric_id(chunk[-1])

        imports = [f"import {module_name_from_path(p, project_root)}" for p in chunk]
        shard_src = "\n".join(
            [
                "/-",
                f"  {shard_mod}.lean — Shard automático #{idx:03d} ({len(chunk)} módulos, idNorma {min_id}..{max_id}).",
                "-/",
                *imports,
                "",
            ]
        )

        shard_root = f"{module_name_from_path(out_dir / f'{shard_mod}.lean', project_root)}"
        toml_lines.extend(
            [
                "[[lean_lib]]",
                f'name = "{lib_name}"',
                f'roots = ["{shard_root}"]',
                "",
            ]
        )

        if not dry_run:
            (out_dir / f"{shard_mod}.lean").write_text(shard_src, encoding="utf-8")

    if not dry_run:
        out_toml.write_text("\n".join(toml_lines), encoding="utf-8")

    return {"total_modules": len(files), "total_shards": len(shards), "shard_size": shard_size}


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Genera shards Lake para escalar la compilación Lean 4 de normas BCN."
    )
    parser.add_argument("--input-dir", default="LeyChilena/LeyesCitadas", help="Directorio con módulos .lean generados")
    parser.add_argument("--project-root", default=".", help="Raíz del proyecto Lake")
    parser.add_argument("--out-dir", default="LeyChilena/Shards", help="Directorio de salida para los agregadores Shard_*.lean")
    parser.add_argument("--out-toml", default="lakefile.sharded.toml", help="Archivo Lake TOML fragmentado de salida")
    parser.add_argument("--shard-size", type=int, default=200, help="Cantidad máxima de módulos por shard (default: 200)")
    parser.add_argument("--manifest", type=Path, default=None, help="Manifiesto JSON Nivel A (ej. data/manifiesto_nivel_a.json)")
    parser.add_argument("--dry-run", action="store_true", help="Simula sin escribir archivos")
    args = parser.parse_args()

    if args.manifest and args.manifest.is_file():
        mdata = json.loads(args.manifest.read_text(encoding="utf-8"))
        total_manifest = int(mdata.get("totalNormas", len(mdata.get("normas", []))))
        planned_shards = math.ceil(total_manifest / args.shard_size) if total_manifest else 0
        print(f"Manifiesto Nivel A ({args.manifest}): {total_manifest} normas -> {planned_shards} shards planificados (shard_size={args.shard_size}).")

    stats = generate_shards(
        input_dir=Path(args.input_dir),
        project_root=Path(args.project_root),
        out_dir=Path(args.out_dir),
        out_toml=Path(args.out_toml),
        shard_size=args.shard_size,
        dry_run=args.dry_run,
    )
    print(
        f"Sharding completado: {stats['total_modules']} módulos en {stats['total_shards']} shards "
        f"(máx {stats['shard_size']} por shard)."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

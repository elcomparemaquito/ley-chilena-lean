#!/usr/bin/env python3
"""
parse_boletin.py - Parsea un boletín legislativo JSON (`data/ejemplos_boletines/*.json`)
hacia el AST `BoletinProyecto` de `LeyChilena.LintBoletines` y ejecuta un pre-chequeo
estructural de indicaciones (referencias colgantes, contradicciones, duplicaciones).

Uso:
    python scripts/parse_boletin.py --input data/ejemplos_boletines/boletin_prueba.json
    python scripts/parse_boletin.py --input data/ejemplos_boletines/boletin_prueba.json --json
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
from typing import Any


def lint_boletin_dict(data: dict[str, Any], known_ids: set[int] | None = None) -> list[dict[str, str]]:
    hallazgos: list[dict[str, str]] = []
    derogadas: set[str] = set()
    regimenes: dict[str, str] = {}
    numerales: dict[str, set[str]] = {}

    objetivo = int(data.get("idNormaObjetivo", -1))

    for ind in data.get("indicaciones", []):
        iid = ind.get("idIndicacion", "?")
        tipo = ind.get("tipo", "")
        art = str(ind.get("articulo", ""))

        if tipo == "derogarInciso":
            inc = str(ind.get("inciso", ""))
            if inc:
                derogadas.add(inc)
        elif tipo == "renumerarSubdivision":
            ant = str(ind.get("anterior", ""))
            nuevo = str(ind.get("nuevo", ""))
            nums = numerales.setdefault(art, set())
            if nuevo in nums:
                hallazgos.append({
                    "tipo": "designacionDuplicada",
                    "articulo": art,
                    "detalle": f"[{iid}] Renumeración de '{ant}' a '{nuevo}' colisiona con subdivisión existente.",
                })
            else:
                nums.discard(ant)
                nums.add(nuevo)
        elif tipo == "citarNorma":
            nid = ind.get("idNormaCitada")
            sub = ind.get("subdivisionCitada")
            if known_ids is not None and nid is not None and int(nid) not in known_ids:
                hallazgos.append({
                    "tipo": "referenciaColgante",
                    "articulo": art,
                    "detalle": f"[{iid}] Cita a idNorma {nid} ausente en catálogo BCN.",
                })
            if sub and nid is not None and int(nid) == objetivo and sub in derogadas:
                hallazgos.append({
                    "tipo": "referenciaColgante",
                    "articulo": art,
                    "detalle": f"[{iid}] Cita a subdivisión derogada '{sub}' (idNorma {nid}).",
                })
        elif tipo == "modificarPlazo":
            dias = int(ind.get("nuevoPlazoDias", 0))
            reg = str(ind.get("regimen", ""))
            if dias == 0:
                hallazgos.append({
                    "tipo": "condicionVacua",
                    "articulo": art,
                    "detalle": f"[{iid}] Plazo modificado a 0 días.",
                })
            elif art in regimenes and regimenes[art] != reg:
                hallazgos.append({
                    "tipo": "contradiccion",
                    "articulo": art,
                    "detalle": f"[{iid}] Mezcla regímenes '{regimenes[art]}' y '{reg}'.",
                })
            else:
                regimenes[art] = reg
        elif tipo == "agregarNumeral":
            num = str(ind.get("numeral", ""))
            res = str(ind.get("resumen", "")).strip()
            if not res:
                hallazgos.append({
                    "tipo": "condicionVacua",
                    "articulo": art,
                    "detalle": f"[{iid}] Numeral '{num}' sin contenido.",
                })
            elif num in numerales.get(art, set()):
                hallazgos.append({
                    "tipo": "designacionDuplicada",
                    "articulo": art,
                    "detalle": f"[{iid}] Numeral duplicado '{num}' en Art. {art}.",
                })
            else:
                numerales.setdefault(art, set()).add(num)
        else:
            raise ValueError(f"[{iid}] Tipo de indicación desconocido: {tipo!r}")

    return hallazgos


def main() -> int:
    parser = argparse.ArgumentParser(description="Linting y parseo de boletines legislativos.")
    parser.add_argument("--input", required=True, help="Ruta al JSON del boletín")
    parser.add_argument("--hashes", default="data/bcn_hashes.json", help="Ruta a bcn_hashes.json")
    parser.add_argument("--json", action="store_true", help="Salida en formato JSON")
    args = parser.parse_args()

    data = json.loads(Path(args.input).read_text(encoding="utf-8"))
    known_ids: set[int] | None = None
    hashes_path = Path(args.hashes)
    if hashes_path.exists():
        hdata = json.loads(hashes_path.read_text(encoding="utf-8"))
        ids = hdata.get("knownIdNormas") or hdata.get("idNormas") or []
        if ids:
            known_ids = {int(x) for x in ids}

    try:
        hallazgos = lint_boletin_dict(data, known_ids=known_ids)
    except ValueError as exc:
        print(f"Error: {exc}", file=__import__("sys").stderr)
        return 1
    result = {
        "boletin": data.get("boletin"),
        "titulo": data.get("titulo"),
        "totalIndicaciones": len(data.get("indicaciones", [])),
        "totalHallazgos": len(hallazgos),
        "hallazgos": hallazgos,
    }
    if args.json:
        print(json.dumps(result, indent=2, ensure_ascii=False))
    else:
        print(f"Boletín {result['boletin']}: {result['totalIndicaciones']} indicaciones, {result['totalHallazgos']} hallazgos.")
        for h in hallazgos:
            print(f"  - [{h['tipo']}] Art. {h['articulo']}: {h['detalle']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

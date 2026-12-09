#!/usr/bin/env python3
"""
build_feriados_chile.py - Genera la tabla oficial de feriados de Chile (2020–2030)
en `data/feriados_chile.json` y `LeyChilena/Kernel/FeriadosChileData.lean`.

Incluye:
- Feriados fijos nacionales (Ley N° 2.977, Ley N° 20.148, etc.)
- Semana Santa (Viernes y Sábado Santo vía algoritmo de Pascua gregoriana)
- Traslados al lunes (Ley N° 19.668: San Pedro y San Pablo, Encuentro de Dos Mundos)
- Día de las Iglesias Evangélicas (Ley N° 20.299: traslado martes/miércoles al viernes)
- Día Nacional de los Pueblos Indígenas (Ley N° 21.357: solsticio de invierno 2021–2030)
- Feriados adicionales de Fiestas Patrias (Ley N° 20.215 y Ley N° 21.482)
- Feriados territoriales (7-Jun Arica y Parinacota Ley 20.663; 20-Ago Chillán y Chillán Viejo Ley 20.768)
- Feriado bancario (31-Dic, Art. 38 Ley General de Bancos)

Uso:
    python scripts/build_feriados_chile.py
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
from pathlib import Path
from typing import Any

# Solsticio de invierno (hora Chile continental UTC-4) desde entrada en vigencia de Ley 21.357 (2021)
SOLSTICIO_INVIERNO_CHILE: dict[int, tuple[int, int]] = {
    2021: (6, 21),
    2022: (6, 21),
    2023: (6, 21),
    2024: (6, 20),
    2025: (6, 20),
    2026: (6, 21),
    2027: (6, 21),
    2028: (6, 20),
    2029: (6, 20),
    2030: (6, 21),
}


def easter_sunday(year: int) -> dt.date:
    """Algoritmo anónimo gregoriano para calcular el Domingo de Pascua."""
    a = year % 19
    b = year // 100
    c = year % 100
    d = b // 4
    e = b % 4
    f = (b + 8) // 25
    g = (b - f + 1) // 3
    h = (19 * a + b - d - g + 15) % 30
    i = c // 4
    k = c % 4
    l = (32 + 2 * e + 2 * i - h - k) % 7
    m = (a + 11 * h + 22 * l) // 451
    month = (h + l - 7 * m + 114) // 31
    day = ((h + l - 7 * m + 114) % 31) + 1
    return dt.date(year, month, day)


def ley_19668_monday_shift(d: dt.date) -> dt.date:
    """Aplica regla Ley N° 19.668: mar/mié/jue -> lunes anterior; vie -> lunes siguiente."""
    wd = d.weekday()  # 0=lun .. 6=dom
    if wd in (1, 2, 3):  # mar, mié, jue
        return d - dt.timedelta(days=wd)
    if wd == 4:  # vie
        return d + dt.timedelta(days=3)
    return d


def ley_20299_evangelicas_shift(year: int) -> dt.date:
    """Aplica regla Ley N° 20.299 (31-oct): mar -> viernes anterior; mié -> viernes siguiente."""
    d = dt.date(year, 10, 31)
    wd = d.weekday()
    if wd == 1:  # martes
        return d - dt.timedelta(days=4)
    if wd == 2:  # miércoles
        return d + dt.timedelta(days=2)
    return d


def build_holidays_for_year(year: int) -> list[dict[str, Any]]:
    """Construye la lista ordenada de feriados oficiales para un año calendario."""
    items: list[dict[str, Any]] = []

    def add(d: dt.date, nombre: str, ambito: str, ley: str, irrenunciable: bool = False) -> None:
        items.append(
            {
                "fecha": d.isoformat(),
                "anio": d.year,
                "mes": d.month,
                "dia": d.day,
                "nombre": nombre,
                "ambito": ambito,  # nacional | regionalArica | chillanYChillanViejo | bancario
                "ley": ley,
                "irrenunciable": irrenunciable,
            }
        )

    # Fijos nacionales
    add(dt.date(year, 1, 1), "Año Nuevo", "nacional", "Ley 2.977", True)
    add(dt.date(year, 5, 1), "Día Nacional del Trabajo", "nacional", "Código del Trabajo Art. 35", True)
    add(dt.date(year, 5, 21), "Día de las Glorias Navales", "nacional", "Ley 2.977")
    add(dt.date(year, 7, 16), "Día de la Virgen del Carmen", "nacional", "Ley 20.148")
    add(dt.date(year, 8, 15), "Asunción de la Virgen", "nacional", "Ley 2.977")
    add(dt.date(year, 9, 18), "Independencia Nacional", "nacional", "Ley 2.977", True)
    add(dt.date(year, 9, 19), "Día de las Glorias del Ejército", "nacional", "Ley 2.977", True)
    add(dt.date(year, 11, 1), "Día de Todos los Santos", "nacional", "Ley 2.977")
    add(dt.date(year, 12, 8), "Inmaculada Concepción", "nacional", "Ley 2.977")
    add(dt.date(year, 12, 25), "Navidad", "nacional", "Ley 2.977", True)

    # Semana Santa
    pascua = easter_sunday(year)
    add(pascua - dt.timedelta(days=2), "Viernes Santo", "nacional", "Ley 2.977")
    add(pascua - dt.timedelta(days=1), "Sábado Santo", "nacional", "Ley 2.977")

    # Trasladables (Ley 19.668)
    add(ley_19668_monday_shift(dt.date(year, 6, 29)), "San Pedro y San Pablo", "nacional", "Ley 19.668")
    add(ley_19668_monday_shift(dt.date(year, 10, 12)), "Encuentro de Dos Mundos", "nacional", "Ley 19.668")

    # Iglesias Evangélicas (Ley 20.299)
    add(ley_20299_evangelicas_shift(year), "Día Nacional de las Iglesias Evangélicas y Protestantes", "nacional", "Ley 20.299")

    # Pueblos Indígenas (Ley 21.357, desde 2021)
    if year in SOLSTICIO_INVIERNO_CHILE:
        m, day = SOLSTICIO_INVIERNO_CHILE[year]
        add(dt.date(year, m, day), "Día Nacional de los Pueblos Indígenas", "nacional", "Ley 21.357")

    # Año Nuevo adicional (Ley N° 20.983: si 1-ene cae domingo -> lunes 2-ene es feriado)
    if dt.date(year, 1, 1).weekday() == 6:
        add(dt.date(year, 1, 2), "Año Nuevo (feriado adicional lunes)", "nacional", "Ley 20.983")

    # Fiestas Patrias adicionales (Art. 35 ter CT / Ley 20.215, Ley 20.983 y Ley 21.482)
    sep18_wd = dt.date(year, 9, 18).weekday()
    if sep18_wd == 1:  # martes (18-mar, 19-mié) -> lunes 17 (Art. 35 ter CT / Ley 20.215)
        add(dt.date(year, 9, 17), "Fiestas Patrias (feriado adicional)", "nacional", "Ley 20.215 / Art. 35 ter CT")
    elif sep18_wd == 2:  # miércoles (18-mié, 19-jue) -> viernes 20 (Art. 35 ter CT / Ley 20.215)
        add(dt.date(year, 9, 20), "Fiestas Patrias (feriado adicional)", "nacional", "Ley 20.215 / Art. 35 ter CT")
    elif sep18_wd == 5:  # sábado (18-sáb, 19-dom) -> viernes 17 (Ley 20.983)
        add(dt.date(year, 9, 17), "Fiestas Patrias (feriado adicional)", "nacional", "Ley 20.983")
    if year == 2022:
        add(dt.date(2022, 9, 16), "Fiestas Patrias 2022", "nacional", "Ley 21.482")

    # Regionales
    add(dt.date(year, 6, 7), "Asalto y Toma del Morro de Arica (Arica y Parinacota)", "regionalArica", "Ley 20.663")
    add(dt.date(year, 8, 20), "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", "chillanYChillanViejo", "Ley 20.768")

    # Bancario
    add(dt.date(year, 12, 31), "Feriado Bancario", "bancario", "DFL 3 Art. 38 LGB")

    items.sort(key=lambda x: (x["fecha"], x["ambito"]))
    return items


def generate_lean_module(holidays: list[dict[str, Any]], start_year: int, end_year: int) -> str:
    """Genera `LeyChilena/Kernel/FeriadosChileData.lean` con tabla tipada de feriados."""
    lines = [
        "/-",
        "  Kernel/FeriadosChileData.lean",
        f"  Tabla oficial de feriados de Chile ({start_year}–{end_year}) generada por `scripts/build_feriados_chile.py`.",
        "  Incluye feriados nacionales (Ley 2.977, 19.668, 20.299, 21.357, 20.215), territoriales",
        "  (Ley 20.663 Arica y Parinacota, Ley 20.768 Chillán y Chillán Viejo) y feriado bancario (Art. 38 LGB).",
        "-/",
        "",
        "import LeyChilena.Kernel.TiposBasicos",
        "",
        "namespace LeyChilena.Kernel",
        "",
        "/-- Ámbito territorial o sectorial de un feriado oficial en Chile. -/",
        "inductive AmbitoFeriado where",
        "  | nacional",
        "  | regionalArica",
        "  | chillanYChillanViejo",
        "  | bancario",
        "  deriving Repr, DecidableEq, BEq",
        "",
        "/-- Registro de un feriado oficial chileno. -/",
        "structure FeriadoOficial where",
        "  fecha : Fecha",
        "  nombre : String",
        "  ambito : AmbitoFeriado",
        "  irrenunciable : Bool := false",
        "  deriving Repr, DecidableEq, BEq",
        "",
    ]

    # Dividir en bloques por año para compilación rápida sin `maxRecDepth`
    by_year: dict[int, list[dict[str, Any]]] = {}
    for h in holidays:
        by_year.setdefault(h["anio"], []).append(h)

    year_vars: list[str] = []
    for y in sorted(by_year):
        var_name = f"feriadosAnio{y}"
        year_vars.append(var_name)
        lines.append(f"private def {var_name} : Array FeriadoOficial := #[")
        for idx, h in enumerate(by_year[y]):
            nom = h["nombre"].replace('"', '\\"')
            irren = "true" if h["irrenunciable"] else "false"
            comma = "," if idx + 1 < len(by_year[y]) else ""
            lines.append(
                f'  {{ fecha := {{ anio := {h["anio"]}, mes := {h["mes"]}, dia := {h["dia"]} }}, '
                f'nombre := "{nom}", ambito := .{h["ambito"]}, irrenunciable := {irren} }}{comma}'
            )
        lines.append("]")
        lines.append("")

    concat_expr = " ++ ".join(year_vars) if year_vars else "#[]"
    lines.extend(
        [
            f"/-- Tabla completa de feriados oficiales de Chile ({start_year}–{end_year}). -/",
            f"def feriadosChile : Array FeriadoOficial := {concat_expr}",
            "",
            "/-- Verifica si una fecha es feriado nacional (excluye feriados solo regionales o bancario). -/",
            "def esFeriadoNacional (f : Fecha) : Bool :=",
            "  feriadosChile.any (fun h => h.ambito == .nacional && h.fecha == f)",
            "",
            "/-- Verifica si una fecha es feriado bancario (31 de diciembre, Art. 38 LGB). -/",
            "def esFeriadoBancario (f : Fecha) : Bool :=",
            "  feriadosChile.any (fun h => h.ambito == .bancario && h.fecha == f)",
            "",
            "end LeyChilena.Kernel",
            "",
        ]
    )
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description="Genera feriados oficiales de Chile 2020–2030.")
    parser.add_argument("--start-year", type=int, default=2020)
    parser.add_argument("--end-year", type=int, default=2030)
    parser.add_argument("--out-json", type=Path, default=Path("data/feriados_chile.json"))
    parser.add_argument(
        "--out-lean", type=Path, default=Path("LeyChilena/Kernel/FeriadosChileData.lean")
    )
    args = parser.parse_args()

    all_holidays: list[dict[str, Any]] = []
    for y in range(args.start_year, args.end_year + 1):
        all_holidays.extend(build_holidays_for_year(y))

    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(
        json.dumps(
            {
                "rangoAnios": [args.start_year, args.end_year],
                "totalFeriados": len(all_holidays),
                "feriados": all_holidays,
            },
            ensure_ascii=False,
            indent=2,
        ),
        encoding="utf-8",
    )
    print(f"[OK] JSON feriados escrito en {args.out_json} ({len(all_holidays)} registros)")

    args.out_lean.parent.mkdir(parents=True, exist_ok=True)
    args.out_lean.write_text(
        generate_lean_module(all_holidays, args.start_year, args.end_year), encoding="utf-8"
    )
    print(f"[OK] Lean feriados escrito en {args.out_lean}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

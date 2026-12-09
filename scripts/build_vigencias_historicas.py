#!/usr/bin/env python3
"""
build_vigencias_historicas.py - Genera `data/vigencias_historicas.json` (rastreable en Git)
con intervalos históricos de vigencia (`vigenciaDesde`, `vigenciaHasta`, `vacanciaLegal`,
ley modificatoria) para reglas chilenas reformadas clave.

Uso:
    python scripts/build_vigencias_historicas.py
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
from typing import Any

VIGENCIAS_HISTORICAS: list[dict[str, Any]] = [
    {
        "reglaId": "ley19880-art53",
        "norma": "Ley N° 19.880 (Bases de los Procedimientos Administrativos)",
        "idNorma": 210676,
        "articulo": "53",
        "materia": "Plazo de invalidación de actos administrativos",
        "versiones": [
            {
                "vigenciaDesde": "2003-05-29",
                "vigenciaHasta": "2026-10-16",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 19.880 (texto original)",
                "valor": "2 años",
                "valorNumerico": 2,
                "unidad": "años",
            },
            {
                "vigenciaDesde": "2026-10-17",
                "vigenciaHasta": None,
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.850 Art. 4 (DO 17-oct-2026)",
                "valor": "1 año",
                "valorNumerico": 1,
                "unidad": "años",
            },
        ],
    },
    {
        "reglaId": "ley19628-art16",
        "norma": "Ley N° 19.628 (Protección de la Vida Privada)",
        "idNorma": 141599,
        "articulo": "16",
        "materia": "Reclamo judicial por denegación de habeas data (vigencia transitoria)",
        "versiones": [
            {
                "vigenciaDesde": "1999-08-28",
                "vigenciaHasta": "2027-10-14",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 19.628 (vigencia extendida por Ley N° 21.855)",
                "valor": "Vigente: 2 días hábiles + Juez de Letras Civil",
                "valorNumerico": 2,
                "unidad": "días hábiles",
            },
            {
                "vigenciaDesde": "2027-10-15",
                "vigenciaHasta": None,
                "vacanciaLegal": True,
                "leyModificatoria": "Ley N° 21.719 / Ley N° 21.855 (reemplazo integral)",
                "valor": "Derogada/reemplazada por Agencia de Protección de Datos Personales",
                "valorNumerico": 0,
                "unidad": "reemplazada",
            },
        ],
    },
    {
        "reglaId": "ley21719-datos",
        "norma": "Ley N° 21.719 (Nueva Ley de Protección de Datos Personales)",
        "idNorma": 1209272,
        "articulo": "1",
        "materia": "Entrada en vigencia del nuevo régimen y Agencia de Protección de Datos",
        "versiones": [
            {
                "vigenciaDesde": "2024-12-13",
                "vigenciaHasta": "2027-10-14",
                "vacanciaLegal": True,
                "leyModificatoria": "Ley N° 21.719 (DO 13-dic-2024) + prórroga Ley N° 21.855",
                "valor": "En vacancia legal hasta 14-oct-2027",
                "valorNumerico": 0,
                "unidad": "vacancia",
            },
            {
                "vigenciaDesde": "2027-10-15",
                "vigenciaHasta": None,
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.719 / Ley N° 21.855",
                "valor": "Vigente",
                "valorNumerico": 1,
                "unidad": "vigente",
            },
        ],
    },
    {
        "reglaId": "ley19886-art24",
        "norma": "Ley N° 19.886 (Compras Públicas)",
        "idNorma": 213004,
        "articulo": "24",
        "materia": "Efecto de la reposición administrativa sobre el plazo ante el TCP (10 días hábiles)",
        "versiones": [
            {
                "vigenciaDesde": "2003-07-30",
                "vigenciaHasta": "2024-12-11",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 19.886 (texto previo)",
                "valor": "Sin suspensión expresa del plazo TCP por reposición administrativa",
                "valorNumerico": 0,
                "unidad": "sin_suspension",
            },
            {
                "vigenciaDesde": "2024-12-12",
                "vigenciaHasta": None,
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.634 (modernización compras públicas)",
                "valor": "Reposición administrativa suspende el plazo de 10 días hábiles ante TCP",
                "valorNumerico": 1,
                "unidad": "con_suspension",
            },
        ],
    },
    {
        "reglaId": "ct-art53",
        "norma": "Código Tributario (DL 830)",
        "idNorma": 6374,
        "articulo": "53",
        "materia": "Interés penal moratorio tributario",
        "versiones": [
            {
                "vigenciaDesde": "1974-12-31",
                "vigenciaHasta": "2024-12-31",
                "vacanciaLegal": False,
                "leyModificatoria": "DL 830 Art. 53 (régimen histórico)",
                "valor": "1,5% mensual por cada mes o fracción de mes",
                "valorNumerico": 150,
                "unidad": "centesimos_porcentaje_mensual",
            },
            {
                "vigenciaDesde": "2025-01-01",
                "vigenciaHasta": None,
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.713 (DO 24-oct-2024, Cumplimiento Tributario)",
                "valor": "Interés diario: tasa corriente CMF + 3,5% anual",
                "valorNumerico": 350,
                "unidad": "centesimos_spread_anual",
            },
        ],
    },
    {
        "reglaId": "ctrab-art22",
        "norma": "Código del Trabajo (DFL 1, 2002)",
        "idNorma": 207436,
        "articulo": "22",
        "materia": "Jornada ordinaria máxima semanal (gradualidad Ley 21.561 '40 Horas')",
        "versiones": [
            {
                "vigenciaDesde": "2005-01-01",
                "vigenciaHasta": "2024-04-25",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 19.759",
                "valor": "45 horas semanales",
                "valorNumerico": 45,
                "unidad": "horas_semanales",
            },
            {
                "vigenciaDesde": "2024-04-26",
                "vigenciaHasta": "2026-04-25",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.561 (Tramo 1)",
                "valor": "44 horas semanales",
                "valorNumerico": 44,
                "unidad": "horas_semanales",
            },
            {
                "vigenciaDesde": "2026-04-26",
                "vigenciaHasta": "2028-04-25",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.561 (Tramo 2)",
                "valor": "42 horas semanales",
                "valorNumerico": 42,
                "unidad": "horas_semanales",
            },
            {
                "vigenciaDesde": "2028-04-26",
                "vigenciaHasta": None,
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.561 (Tramo final)",
                "valor": "40 horas semanales",
                "valorNumerico": 40,
                "unidad": "horas_semanales",
            },
        ],
    },
    {
        "reglaId": "ley19496-art21",
        "norma": "Ley N° 19.496 (Protección de los Derechos de los Consumidores)",
        "idNorma": 1160403,
        "articulo": "21",
        "materia": "Garantía legal general. La fecha de compra determina el régimen y el plazo corre desde la recepción.",
        "fuentes": [
            "https://www.bcn.cl/leychile/Navegar?idNorma=1170464&idParte=10296206&idVersion=2021-12-24",
            "https://www.sernac.cl/604/w3-article-64993.html",
        ],
        "versiones": [
            {
                "vigenciaDesde": "1997-06-05",
                "vigenciaHasta": "2022-03-23",
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 19.496 (texto previo)",
                "valor": "3 meses",
                "valorNumerico": 3,
                "unidad": "meses",
            },
            {
                "vigenciaDesde": "2022-03-24",
                "vigenciaHasta": None,
                "vacanciaLegal": False,
                "leyModificatoria": "Ley N° 21.398, art. quinto transitorio",
                "valor": "6 meses",
                "valorNumerico": 6,
                "unidad": "meses",
            },
        ],
    },
]


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Genera `data/vigencias_historicas.json` con intervalos históricos de vigencia."
    )
    parser.add_argument(
        "--out-json", type=Path, default=Path("data/vigencias_historicas.json")
    )
    args = parser.parse_args()

    payload = {
        "schemaVersion": 1,
        "totalReglas": len(VIGENCIAS_HISTORICAS),
        "reglas": VIGENCIAS_HISTORICAS,
    }
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(
        json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(f"[OK] Vigencias históricas escritas en {args.out_json} ({len(VIGENCIAS_HISTORICAS)} reglas)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

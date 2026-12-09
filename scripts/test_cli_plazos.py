#!/usr/bin/env python3
"""
test_cli_plazos.py - Suite E2E (>= 50 casos reales) para el subcomando `plazo`
de `leychilena` sobre el calendario real de feriados de Chile (2020–2030).
"""

from __future__ import annotations

import json
import subprocess
from pathlib import Path


def run_cli_raw(args: list[str]) -> subprocess.CompletedProcess[str]:
    exe = Path(".lake/build/bin/leychilena.exe")
    if not exe.exists():
        exe = Path(".lake/build/bin/leychilena")
    cmd = [str(exe), *args] if exe.exists() else ["lake", "exe", "leychilena", *args]
    return subprocess.run(cmd, capture_output=True, text=True, check=False)


def run_cli(args: list[str]) -> dict:
    res = run_cli_raw(args)
    if res.returncode != 0:
        raise AssertionError(f"Comando falló ({res.returncode}): {args}\nSTDERR: {res.stderr}")
    data = json.loads(res.stdout.strip())
    if "dias_plazo" in data:
        if not data["aplico_prorroga"]:
            suma = (
                data["dias_plazo"]
                + data["sabados_saltados"]
                + data["domingos_saltados"]
                + data["feriados_saltados"]
            )
            assert suma == data["dias_calendario_totales"], (
                f"Identidad rota ({suma} != {data['dias_calendario_totales']}): {data}"
            )
        else:
            assert data["dias_calendario_totales"] > data["dias_plazo"], data
    return data


def assert_fails(args: list[str], desc: str) -> None:
    res = run_cli_raw(args)
    assert res.returncode != 0, f"Debió fallar ({desc}) pero retornó 0: {res.stdout}"


def main() -> int:
    passed = 0

    def check(cond: bool, msg: str) -> None:
        nonlocal passed
        if not cond:
            raise AssertionError(msg)
        passed += 1

    # --- A. Feriados nacionales críticos y regresiones BUG-1 (10 casos) ---
    # 1-2. Art. 35 ter CT: 2024-09-20 (viernes) y 2030-09-20 (viernes)
    r = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2024-09-17", "--json"])
    check(r["fecha_vencimiento"] == "2024-09-23" and r["feriados_saltados"] == 3, f"2024-09-20: {r}")
    r = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2030-09-17", "--json"])
    check(r["fecha_vencimiento"] == "2030-09-23" and r["feriados_saltados"] == 3, f"2030-09-20: {r}")

    # 3. Ley 20.983: 2023-01-02 (lunes siguiente a domingo 1-ene)
    r = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2022-12-30", "--json"])
    check(r["fecha_vencimiento"] == "2023-01-03" and r["feriados_saltados"] >= 1, f"2023-01-02: {r}")

    # 4. Art. 35 ter CT: 2027-09-17 (viernes cuando 18-sep es sábado -> 17-sep feriado)
    r = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2027-09-16", "--json"])
    check(r["fecha_vencimiento"] == "2027-09-20", f"2027-09-17: {r}")

    # 5-7. Fiestas Patrias 2026: divergencia admin vs judicial vs corridos
    r_adm = run_cli(["plazo", "--regimen", "admin", "--dias", "15", "--desde", "2026-09-14", "--json"])
    r_jud = run_cli(["plazo", "--regimen", "judicial", "--dias", "15", "--desde", "2026-09-14", "--json"])
    r_cor = run_cli(["plazo", "--regimen", "corridos", "--dias", "15", "--desde", "2026-09-14", "--json"])
    check(r_cor["fecha_vencimiento"] == "2026-09-29", f"corr 2026-09-14: {r_cor}")
    check(r_jud["fecha_vencimiento"] == "2026-10-03" and r_jud["sabados_saltados"] == 0, f"jud 2026-09-14: {r_jud}")
    check(r_adm["fecha_vencimiento"] == "2026-10-06" and r_adm["feriados_saltados"] == 1, f"adm 2026-09-14: {r_adm}")

    # 8-9. Prórroga CPP Art. 14 inc. 3° vs Civil Art. 50 cuando cae 2026-09-18
    r_cpp = run_cli(["plazo", "--regimen", "cpp", "--dias", "4", "--desde", "2026-09-14", "--json"])
    r_civ = run_cli(["plazo", "--regimen", "corridos", "--dias", "4", "--desde", "2026-09-14", "--json"])
    check(r_civ["fecha_vencimiento"] == "2026-09-18" and not r_civ["aplico_prorroga"], f"civ 18-sep: {r_civ}")
    check(r_cpp["fecha_vencimiento"] == "2026-09-21" and r_cpp["aplico_prorroga"], f"cpp 18-sep: {r_cpp}")

    # 10. Migración Art. 141 Ley 21.325 (10 días corridos sin prórroga)
    r_mig = run_cli(["plazo", "--regimen", "migracion", "--dias", "10", "--desde", "2026-09-08", "--json"])
    check(r_mig["fecha_vencimiento"] == "2026-09-18" and not r_mig["aplico_prorroga"], f"migracion: {r_mig}")

    # --- B. Bisiestos, Semana Santa y cambios de año (8 casos) ---
    # 11-12. Año bisiesto 2024-02-29 válido
    r_bis = run_cli(["plazo", "--regimen", "corridos", "--dias", "1", "--desde", "2024-02-28", "--json"])
    check(r_bis["fecha_vencimiento"] == "2024-02-29", f"bisiesto 2024: {r_bis}")
    r_bis2 = run_cli(["plazo", "--regimen", "admin", "--dias", "2", "--desde", "2024-02-28", "--json"])
    check(r_bis2["fecha_vencimiento"] == "2024-03-01", f"bisiesto admin: {r_bis2}")

    # 13-14. Semana Santa 2026 (2026-04-03 Viernes Santo, 2026-04-04 Sábado Santo)
    r_ss_adm = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2026-04-02", "--json"])
    r_ss_jud = run_cli(["plazo", "--regimen", "judicial", "--dias", "1", "--desde", "2026-04-02", "--json"])
    check(r_ss_adm["fecha_vencimiento"] == "2026-04-06", f"SS admin: {r_ss_adm}")
    check(r_ss_jud["fecha_vencimiento"] == "2026-04-06", f"SS jud: {r_ss_jud}")

    # 15-16. Año nuevo 2025->2026 (2026-01-01 jueves feriado)
    r_ny = run_cli(["plazo", "--regimen", "admin", "--dias", "2", "--desde", "2025-12-30", "--json"])
    check(r_ny["fecha_vencimiento"] == "2026-01-02", f"NY 2026: {r_ny}")
    r_ny_cor = run_cli(["plazo", "--regimen", "corridos", "--dias", "3", "--desde", "2025-12-30", "--json"])
    check(r_ny_cor["fecha_vencimiento"] == "2026-01-02", f"NY corr: {r_ny_cor}")

    # 17-18. 2020-02-29 bisiesto y 2028-02-29 bisiesto
    r_2020 = run_cli(["plazo", "--regimen", "corridos", "--dias", "1", "--desde", "2020-02-28", "--json"])
    r_2028 = run_cli(["plazo", "--regimen", "corridos", "--dias", "1", "--desde", "2028-02-28", "--json"])
    check(r_2020["fecha_vencimiento"] == "2020-02-29", f"2020-02-29: {r_2020}")
    check(r_2028["fecha_vencimiento"] == "2028-02-29", f"2028-02-29: {r_2028}")

    # --- C. Regiones y feriado bancario (8 casos) ---
    # 19-20. Arica 7-jun-2027 (lunes)
    r_ar = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2027-06-04", "--region", "arica", "--json"])
    r_na = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2027-06-04", "--region", "nacional", "--json"])
    check(r_ar["fecha_vencimiento"] == "2027-06-08" and r_na["fecha_vencimiento"] == "2027-06-07", (r_ar, r_na))
    check(r_ar["feriados_saltados"] == 1 and r_na["feriados_saltados"] == 0, (r_ar, r_na))

    # Ley 20.768, artículo único. El jueves 20 de agosto solo es festivo en dos comunas.
    args_agosto = ["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2026-08-19", "--json", "--region"]
    for region in ("chillan", "chillan-viejo", "resto-nuble", "nacional"):
        r = run_cli([*args_agosto, region])
        festivo = region in ("chillan", "chillan-viejo")
        check(r["fecha_vencimiento"] == ("2026-08-21" if festivo else "2026-08-20")
              and r["feriados_saltados"] == int(festivo), (region, r))
    assert_fails([*args_agosto, "nuble"], "Ñuble requiere identificar la comuna")
    passed += 1

    # 23-24. Bancario 31-dic-2026 (jueves)
    r_bk = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2026-12-30", "--region", "bancario", "--json"])
    r_bn = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2026-12-30", "--region", "nacional", "--json"])
    check(r_bk["fecha_vencimiento"] == "2027-01-04" and r_bn["fecha_vencimiento"] == "2026-12-31", (r_bk, r_bn))
    check(r_bk["feriados_saltados"] == 2, f"bancario: {r_bk}")

    # 25-26. Bancario 31-dic-2025 (miércoles)
    r_bk25 = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2025-12-30", "--region", "bancario", "--json"])
    check(r_bk25["fecha_vencimiento"] == "2026-01-02" and r_bk25["feriados_saltados"] == 2, f"bk25: {r_bk25}")
    r_bn25 = run_cli(["plazo", "--regimen", "admin", "--dias", "1", "--desde", "2025-12-30", "--region", "nacional", "--json"])
    check(r_bn25["fecha_vencimiento"] == "2025-12-31", f"bn25: {r_bn25}")

    # --- D. Notificaciones y plazos largos (8 casos) ---
    # 27-29. Modos de notificación desde 2026-09-14
    r_nd = run_cli(["plazo", "--regimen", "admin", "--dias", "5", "--desde", "2026-09-14", "--notificacion", "directa", "--json"])
    r_na46 = run_cli(["plazo", "--regimen", "admin", "--dias", "5", "--desde", "2026-09-14", "--notificacion", "carta-admin", "--json"])
    r_ns11 = run_cli(["plazo", "--regimen", "tributario", "--dias", "5", "--desde", "2026-09-14", "--notificacion", "carta-sii", "--json"])
    check(r_nd["fecha_inicio"] == "2026-09-14", f"directa: {r_nd}")
    check(r_na46["fecha_inicio"] == "2026-09-17", f"carta-admin: {r_na46}")
    check(r_ns11["fecha_inicio"] == "2026-09-17", f"carta-sii: {r_ns11}")

    # 30-32. Plazos largos 60 y 90 días (sin truncamiento fuel:=60)
    r_60 = run_cli(["plazo", "--regimen", "judicial", "--dias", "60", "--desde", "2026-03-02", "--json"])
    r_90_adm = run_cli(["plazo", "--regimen", "admin", "--dias", "90", "--desde", "2026-01-05", "--json"])
    r_90_jud = run_cli(["plazo", "--regimen", "judicial", "--dias", "90", "--desde", "2026-01-05", "--json"])
    check(r_60["dias_plazo"] == 60 and r_60["dias_calendario_totales"] > 60, f"60d: {r_60}")
    check(r_90_adm["dias_plazo"] == 90 and r_90_adm["dias_calendario_totales"] > 120, f"90d adm: {r_90_adm}")
    check(r_90_jud["dias_plazo"] == 90 and r_90_jud["dias_calendario_totales"] < r_90_adm["dias_calendario_totales"], f"90d jud: {r_90_jud}")

    # 33-34. Plazo 0 días y plazo tributario SII 90 días
    r_0 = run_cli(["plazo", "--regimen", "admin", "--dias", "0", "--desde", "2026-09-14", "--json"])
    r_sii90 = run_cli(["plazo", "--regimen", "tributario", "--dias", "90", "--desde", "2026-05-04", "--json"])
    check(r_0["fecha_vencimiento"] == "2026-09-14" and r_0["dias_calendario_totales"] == 0, f"0d: {r_0}")
    check(r_sii90["dias_plazo"] == 90 and r_sii90["sabados_saltados"] >= 12, f"sii90: {r_sii90}")

    # --- E. Identidad aritmética en barrido de fechas 2020–2030 (10 casos) ---
    for anio in range(2020, 2030):
        reg = "judicial" if anio % 2 == 0 else "admin"
        r_y = run_cli(["plazo", "--regimen", reg, "--dias", "10", "--desde", f"{anio}-05-15", "--json"])
        check(r_y["dias_plazo"] == 10 and r_y["dias_calendario_totales"] >= 10, f"anio {anio}: {r_y}")

    # --- F. Rechazo fail-closed en inputs inválidos (8 casos) ---
    assert_fails(["plazo", "--regimen", "judical", "--dias", "15", "--desde", "2026-09-14", "--json"], "typo regimen")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "abc", "--desde", "2026-09-14", "--json"], "dias no numerico")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "-5", "--desde", "2026-09-14", "--json"], "dias negativo")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "15", "--desde", "2026-02-29", "--json"], "no bisiesto")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "15", "--desde", "2026-13-01", "--json"], "mes invalido")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "15", "--desde", "14-09-2026", "--json"], "formato fecha")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "15", "--desde", "2026-09-14", "--notificacion", "whatsapp", "--json"], "notificacion invalida")
    assert_fails(["plazo", "--regimen", "admin", "--dias", "15", "--desde", "2026-09-14", "--region", "valparaiso", "--json"], "region invalida")
    passed += 8

    # --- G. Compatibilidad retroactiva sin --desde (2 casos) ---
    r_leg_adm = run_cli(["plazo", "--regimen", "admin", "--dias", "15", "--json"])
    r_leg_jud = run_cli(["plazo", "--regimen", "judicial", "--dias", "15", "--json"])
    check(r_leg_adm["dias_calendario_sin_feriados"] == 19, f"legacy adm: {r_leg_adm}")
    check(r_leg_jud["dias_calendario_sin_feriados"] == 17, f"legacy jud: {r_leg_jud}")

    assert passed >= 50, f"Se esperaban >= 50 casos, solo {passed}"
    print(f"TEST_CLI_PLAZOS_OK: {passed}/{passed} escenarios verificados.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

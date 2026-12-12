#!/usr/bin/env python3
"""Evaluador de escenarios de regresión (v1.0.0).

Uso:
  python scripts/run_blind_benchmark.py --validate-schema
  python scripts/run_blind_benchmark.py [--engine auto|cli|js] [--json]
"""

from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parents[1]
BENCHMARK_PATH = REPO_ROOT / "benchmarks" / "casos_ciegos_v1.json"
WEB_ENGINE_PATH = REPO_ROOT / "web" / "engine" / "calculadoras.js"

REQUIRED_INSTITUTIONS = {"CS", "TC", "CGR", "SII"}
VALID_GROUPS = REQUIRED_INSTITUTIONS | {"Normativa"}
VALID_MOTORS = {"plazo", "igc", "prescripcion", "finiquito", "vigencia"}
VALID_EVAL_TYPES = {"determinista", "precondicion_abierta"}


def validate_schema(data: dict[str, Any]) -> list[str]:
    errors: list[str] = []
    cases = data.get("casos")
    if not isinstance(cases, list):
        return ["Campo 'casos' debe ser una lista."]
    if len(cases) < 100:
        errors.append(f"Se requieren >= 100 casos; encontrados {len(cases)}.")

    seen_ids: set[str] = set()
    insts: set[str] = set()
    for idx, c in enumerate(cases):
        if not isinstance(c, dict):
            errors.append(f"Caso #{idx} no es objeto JSON.")
            continue
        cid = c.get("id")
        if not isinstance(cid, str) or not cid.strip():
            errors.append(f"Caso #{idx} sin 'id' válido.")
        elif cid in seen_ids:
            errors.append(f"ID duplicado: {cid}")
        else:
            seen_ids.add(cid)

        inst = c.get("institucion")
        if inst not in VALID_GROUPS:
            errors.append(f"{cid}: institución inválida {inst!r}.")
        else:
            insts.add(inst)

        if not c.get("referencia_real"):
            errors.append(f"{cid}: falta 'referencia_real'.")

        motor = c.get("motor")
        if motor not in VALID_MOTORS:
            errors.append(f"{cid}: motor inválido {motor!r}.")

        teval = c.get("tipo_evaluacion")
        if teval not in VALID_EVAL_TYPES:
            errors.append(f"{cid}: tipo_evaluacion inválido {teval!r}.")

        pre = c.get("precondiciones_abiertas", [])
        if not isinstance(pre, list):
            errors.append(f"{cid}: 'precondiciones_abiertas' debe ser lista.")
        elif teval == "precondicion_abierta" and len(pre) == 0:
            errors.append(f"{cid}: tipo 'precondicion_abierta' exige >= 1 precondición explícita.")

        if not isinstance(c.get("input"), dict) or not isinstance(c.get("expected"), dict):
            errors.append(f"{cid}: 'input' y 'expected' deben ser objetos.")

    missing_insts = REQUIRED_INSTITUTIONS - insts
    if missing_insts:
        errors.append(f"Faltan instituciones requeridas: {sorted(missing_insts)}")
    return errors


def _find_leychilena_bin() -> list[str] | None:
    for cand in [
        REPO_ROOT / ".lake" / "build" / "bin" / "leychilena.exe",
        REPO_ROOT / ".lake" / "build" / "bin" / "leychilena",
    ]:
        if cand.is_file():
            return [str(cand)]
    if shutil.which("lake"):
        return ["lake", "exe", "leychilena"]
    return None


def _run_cli(bin_cmd: list[str], args: list[str]) -> dict[str, Any]:
    proc = subprocess.run(
        bin_cmd + args,
        cwd=str(REPO_ROOT),
        capture_output=True,
        text=True,
        encoding="utf-8",
        timeout=30,
        check=False,
    )
    if proc.returncode != 0:
        raise RuntimeError(f"CLI error ({proc.returncode}): {proc.stderr.strip() or proc.stdout.strip()}")
    return json.loads(proc.stdout)


def _run_js_batch(cases: list[dict[str, Any]]) -> dict[str, dict[str, Any]]:
    js_url = WEB_ENGINE_PATH.resolve().as_uri()
    payload = json.dumps(cases, ensure_ascii=False)
    script = f"""
import fs from "node:fs";
import * as calc from {json.dumps(js_url)};
const cases = JSON.parse(fs.readFileSync(0, "utf8"));
const out = {{}};
for (const c of cases) {{
  const inp = c.input;
  if (c.motor === "plazo") {{
    const r = calc.calcularPlazoChileno({{
      desde: inp.desde,
      regimen: inp.regimen,
      dias: inp.dias,
      notificacion: inp.notificacion,
      region: inp.region,
    }});
    out[c.id] = {{ fecha_vencimiento: r.fecha_vencimiento }};
  }} else if (c.motor === "igc") {{
    const r = calc.simularIGC({{
      uta: inp.uta,
      socios: inp.socios ?? 1,
      esAutoridadArt52Bis: Boolean(inp.es_autoridad),
      rentaFuncionPublicaUTA: inp.es_autoridad ? Math.max(0, inp.uta - (inp.otras_rentas_uta ?? 0)) : 0,
    }});
    out[c.id] = {{
      impuesto_individual_uta: r.impuesto_individual_uta.toFixed(2),
      impuesto_split_uta: r.impuesto_split_uta.toFixed(2),
      ahorro_uta: r.ahorro_uta.toFixed(2),
    }};
  }} else if (c.motor === "finiquito") {{
    const r = calc.calcularFiniquito({{
      causal: inp.causal,
      sueldoUF: inp.sueldo_cent_uf / 100,
      aniosCompletos: inp.anios,
      mesesFraccion: inp.meses_fraccion,
      conTope11Anios: inp.con_tope_11,
      conAvisoPrevio: !inp.sin_aviso,
      despidoDeclaradoInjustificado: inp.simular_art168 ?? false,
    }});
    out[c.id] = {{
      sueldo_base_cent_uf: Math.round(r.sueldo_base_tope_uf * 100),
      anios_computables: r.anios_computables,
      indemnizacion_anios_cent_uf: Math.round(r.indemnizacion_anios_uf * 100),
      aviso_previo_cent_uf: Math.round(r.aviso_previo_uf * 100),
      recargo_cent_uf: Math.round(r.recargo_uf * 100),
      total_cent_uf: Math.round(r.total_uf * 100),
    }};
  }}
}}
console.log(JSON.stringify(out));
"""
    proc = subprocess.run(
        ["node", "--input-type=module", "-e", script],
        cwd=str(REPO_ROOT),
        input=payload,
        capture_output=True,
        text=True,
        encoding="utf-8",
        timeout=30,
        check=False,
    )
    if proc.returncode != 0:
        raise RuntimeError(f"Node JS engine error ({proc.returncode}): {proc.stderr.strip()}")
    return json.loads(proc.stdout)


def _eval_case_cli(bin_cmd: list[str], c: dict[str, Any]) -> dict[str, Any]:
    motor = c["motor"]
    inp = c["input"]
    if motor == "plazo":
        res = _run_cli(
            bin_cmd,
            [
                "plazo",
                "--regimen", str(inp["regimen"]),
                "--dias", str(inp["dias"]),
                "--desde", str(inp["desde"]),
                "--notificacion", str(inp["notificacion"]),
                "--region", str(inp["region"]),
                "--json",
            ],
        )
        return {"fecha_vencimiento": res["fecha_vencimiento"]}
    if motor == "prescripcion":
        args = ["prescripcion", "--materia", str(inp["materia"]), "--meses", str(inp["meses"]), "--json"]
        if inp.get("derecho_minimo_legal"):
            args.append("--derecho-minimo-legal")
        if inp.get("acreedor_incapaz"):
            args.append("--acreedor-incapaz")
        res = _run_cli(bin_cmd, args)
        return {"prescrito": bool(res["prescrito"])}
    if motor == "vigencia":
        res = _run_cli(
            bin_cmd,
            ["vigencia", "--regla", str(inp["regla"]), "--fecha-hecho", str(inp["fecha_hecho"]), "--json"],
        )
        return {"estado": res["estado"], "valor": res["valor"]}
    if motor == "igc":
        res = _run_cli(
            bin_cmd,
            ["igc", "--uta", str(inp["uta"]), "--socios", str(inp.get("socios", 1)), "--json"],
        )
        return {
            "impuesto_individual_uta": f"{float(res['impuesto_individual_uta']):.2f}",
            "impuesto_split_uta": f"{float(res['impuesto_split_uta']):.2f}",
            "ahorro_uta": f"{float(res['ahorro_uta']):.2f}",
        }
    if motor == "finiquito":
        cli_causal_map = {
            "art159": "art159",
            "art161Necesidades": "art161",
            "art160Injustificado": "art160",
            "art160GraveSinMotivo": "art160-grave",
            "sinCausal": "sin-causal",
            "renuncia": "renuncia",
        }
        args = [
            "finiquito",
            "--causal", cli_causal_map.get(str(inp["causal"]), str(inp["causal"])),
            "--sueldo-cent-uf", str(inp["sueldo_cent_uf"]),
            "--anios", str(inp["anios"]),
            "--meses", str(inp["meses_fraccion"]),
            "--json",
        ]
        if not inp.get("con_tope_11", True):
            args.append("--sin-tope-11")
        if inp.get("simular_art168", False):
            args.append("--simular-art168")
        if inp.get("sin_aviso", False):
            args.append("--sin-aviso")
        res = _run_cli(bin_cmd, args)
        return {
            "sueldo_base_cent_uf": round(float(res["sueldo_base_uf"]) * 100),
            "anios_computables": res["anios_computables"],
            "indemnizacion_anios_cent_uf": round(float(res["indemnizacion_anios_uf"]) * 100),
            "aviso_previo_cent_uf": round(float(res["aviso_previo_uf"]) * 100),
            "recargo_cent_uf": round(float(res["recargo_uf"]) * 100),
            "total_cent_uf": res["total_cent_uf"],
        }
    raise ValueError(f"Motor no soportado: {motor}")


def main() -> int:
    parser = argparse.ArgumentParser(description="Regresión de escenarios documentados (v1.0.0)")
    parser.add_argument("--validate-schema", action="store_true", help="Solo valida el esquema JSON.")
    parser.add_argument("--engine", choices=["auto", "cli", "js"], default="auto")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args()

    if not BENCHMARK_PATH.is_file():
        print(f"ERROR: no existe {BENCHMARK_PATH}", file=sys.stderr)
        return 1

    data = json.loads(BENCHMARK_PATH.read_text(encoding="utf-8"))
    schema_errors = validate_schema(data)
    if schema_errors:
        print("SCHEMA_ERRORS:", json.dumps(schema_errors, ensure_ascii=False, indent=2), file=sys.stderr)
        return 1

    cases = data["casos"]
    groups = sorted({c["institucion"] for c in cases})
    if args.validate_schema:
        counts = {i: sum(1 for c in cases if c["institucion"] == i) for i in groups}
        print(f"SCHEMA_OK: {len(cases)} casos válidos {counts}")
        return 0

    bin_cmd = _find_leychilena_bin() if args.engine in ("auto", "cli") else None
    has_node = shutil.which("node") is not None and WEB_ENGINE_PATH.is_file()

    if args.engine == "cli" and not bin_cmd:
        print("ERROR: no se encontró binario leychilena.", file=sys.stderr)
        return 1
    if args.engine == "js" and not has_node:
        print("ERROR: no se encontró node o web/engine/calculadoras.js.", file=sys.stderr)
        return 1

    js_targets = [c for c in cases if c["motor"] in ("plazo", "igc", "finiquito")]
    js_results: dict[str, dict[str, Any]] = {}
    if has_node and args.engine in ("auto", "js"):
        js_results = _run_js_batch(js_targets)

    passed = 0
    failed: list[dict[str, Any]] = []
    open_explicit = 0
    open_total = 0

    for c in cases:
        cid = c["id"]
        motor = c["motor"]
        inp = c["input"]
        exp = c["expected"]
        if c["tipo_evaluacion"] == "precondicion_abierta":
            open_total += 1
            if c.get("precondiciones_abiertas"):
                open_explicit += 1

        use_js = (
            args.engine == "js"
            or (motor == "igc" and inp.get("es_autoridad"))
            or (bin_cmd is None and cid in js_results)
        )
        if use_js and cid in js_results:
            actual = js_results[cid]
        elif bin_cmd is not None:
            actual = _eval_case_cli(bin_cmd, c)
        else:
            failed.append({"id": cid, "error": "Sin motor disponible para evaluar"})
            continue

        if actual == exp:
            passed += 1
        else:
            failed.append({"id": cid, "expected": exp, "actual": actual})

    total = len(cases)
    accuracy = (passed / total) * 100.0 if total else 0.0
    explicitud = (open_explicit / open_total) * 100.0 if open_total else 100.0

    summary = {
        "total_casos": total,
        "aprobados": passed,
        "fallidos": len(failed),
        "precision_pct": round(accuracy, 2),
        "precondiciones_abiertas_total": open_total,
        "precondiciones_abiertas_explicitas": open_explicit,
        "explicitud_pct": round(explicitud, 2),
        "por_institucion": {
            i: {
                "total": sum(1 for c in cases if c["institucion"] == i),
                "aprobados": sum(
                    1 for c in cases if c["institucion"] == i and c["id"] not in {f["id"] for f in failed}
                ),
            }
            for i in groups
        },
        "detalles_fallos": failed[:20],
    }

    if args.json:
        print(json.dumps(summary, ensure_ascii=False, indent=2))
    else:
        print(
            f"BENCHMARK_RESULT: {passed}/{total} ({summary['precision_pct']}%) | "
            f"Precondiciones abiertas explícitas: {open_explicit}/{open_total} ({summary['explicitud_pct']}%)"
        )
        for inst, st in summary["por_institucion"].items():
            print(f"  - {inst}: {st['aprobados']}/{st['total']}")
        if failed:
            print("FALLOS:", json.dumps(failed[:10], ensure_ascii=False, indent=2))

    if accuracy < 95.0 or explicitud < 100.0:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

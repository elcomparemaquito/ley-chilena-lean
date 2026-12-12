#!/usr/bin/env python3
"""
test_differential.py - Verificación diferencial Lean 4 <-> JS sobre
1.000 vectores (IGC DL 824 Art. 52, Plazos Chilenos 2020–2030, y Finiquito CT).
Exige 0 discrepancias entre el binario verificado en Lean 4 (`leychilena`)
y el motor web client-side (`web/engine/calculadoras.js`).
"""

from __future__ import annotations

import concurrent.futures
import json
import random
import subprocess
from pathlib import Path


def get_exe() -> list[str]:
    exe = Path(".lake/build/bin/leychilena.exe")
    if not exe.exists():
        exe = Path(".lake/build/bin/leychilena")
    return [str(exe)] if exe.exists() else ["lake", "exe", "leychilena"]


def run_lean(args: list[str]) -> dict:
    res = subprocess.run([*get_exe(), *args], capture_output=True, text=True, check=True)
    return json.loads(res.stdout.strip())


def run_js_batch(payload: list[dict]) -> list[dict]:
    node_script = """
    import fs from 'node:fs';
    import { simularIGC, calcularPlazoChileno, calcularFiniquito } from './web/engine/calculadoras.js';
    const causalMap = {
      'art159': 'art159',
      'art161': 'art161Necesidades',
      'art160': 'art160Injustificado',
      'art160-grave': 'art160GraveSinMotivo',
      'sin-causal': 'sinCausal',
      'renuncia': 'renuncia'
    };
    const items = JSON.parse(fs.readFileSync(0, 'utf8'));
    const out = items.map((it) => {
      if (it.kind === 'igc') {
        const r = simularIGC({ uta: it.uta, socios: it.socios });
        return { imp: r.impuesto_individual_uta, split: r.impuesto_split_uta, ahorro: r.ahorro_uta };
      } else if (it.kind === 'plazo') {
        const r = calcularPlazoChileno({
          regimen: it.regimen,
          dias: it.dias,
          desde: it.desde,
          notificacion: it.notificacion,
          region: it.region
        });
        return {
          fecha_inicio: r.fecha_inicio,
          fecha_vencimiento: r.fecha_vencimiento,
          dias_calendario_totales: r.dias_calendario_totales
        };
      } else {
        const r = calcularFiniquito({
          causal: causalMap[it.causal],
          sueldoUF: it.sueldo_uf,
          aniosCompletos: it.anios,
          mesesFraccion: it.meses,
          conAvisoPrevio: !it.sin_aviso,
          conTope11Anios: !it.sin_tope_11,
          despidoDeclaradoInjustificado: it.simular_art168,
          diasAdicionales: it.dias_adicionales
        });
        return {
          anios_computables: r.anios_computables,
          escenario: r.escenario,
          dias_adicionales: r.dias_adicionales,
          sin_aviso: r.sin_aviso,
          sueldo_base_uf: r.sueldo_base_tope_uf,
          indemnizacion_anios_uf: r.indemnizacion_anios_uf,
          aviso_previo_uf: r.aviso_previo_uf,
          recargo_uf: r.recargo_uf,
          recargo_diezmilesimas_uf: r.recargo_diezmilesimas_uf,
          subtotal_diezmilesimas_uf: r.subtotal_diezmilesimas_uf,
          subtotal_indemnizaciones_uf: r.subtotal_indemnizaciones_uf
        };
      }
    });
    process.stdout.write(JSON.stringify(out));
    """
    res = subprocess.run(
        ["node", "--input-type=module", "-e", node_script],
        input=json.dumps(payload),
        capture_output=True,
        text=True,
        check=True,
    )
    return json.loads(res.stdout)


def main() -> int:
    # Regressions for the public CLI must also hold independently of the JS comparison.
    for compra, meses in [("2021-12-24", 3), ("2022-03-23", 3), ("2022-03-24", 6)]:
        vigente = run_lean(["vigencia", "--regla", "ley19496-art21", "--fecha-hecho", compra, "--json"])
        assert vigente["estado"] == "vigente" and vigente["valor"] == f"{meses} meses", vigente
    renuncia = run_lean(["finiquito", "--causal", "renuncia", "--sueldo-uf", "50", "--anios", "5", "--json"])
    assert renuncia["subtotal_indemnizaciones_cent_uf"] == renuncia["total_cent_uf"] == 0
    assert renuncia["subtotal_indemnizaciones_uf"] == renuncia["total_uf"] == 0
    assert "feriado legal o proporcional" in renuncia["alcance"]

    rng = random.Random(20260918)
    vectors: list[tuple[dict, list[str]]] = []

    # 1. 300 vectores IGC (Art. 52 DL 824)
    for i in range(300):
        uta = [0, 13, 14, 30, 50, 70, 90, 120, 150, 310, 400][i] if i < 11 else rng.randint(0, 450)
        socios = rng.choice([1, 2, 3, 4, 5])
        vectors.append((
            {"kind": "igc", "uta": uta, "socios": socios},
            ["igc", "--uta", str(uta), "--socios", str(socios), "--json"],
        ))

    # 2. 350 vectores Plazos Chilenos (2020–2030)
    regimenes = ["corridos", "cpp", "judicial", "admin", "tributario", "migracion"]
    notifs = ["directa", "carta-admin", "carta-sii"]
    regiones = ["nacional", "arica", "chillan", "chillan-viejo", "resto-nuble", "bancario"]
    edge_dates = ["2024-09-17", "2030-09-17", "2022-12-30", "2026-09-14", "2024-02-28", "2026-12-30", "2027-06-04"]
    for i in range(350):
        reg = rng.choice(regimenes)
        dias = rng.choice([0, 1, 5, 10, 15, 30, 60, 90])
        if i < len(edge_dates):
            desde = edge_dates[i]
        else:
            y = rng.randint(2020, 2029)
            m = rng.randint(1, 12)
            d = rng.randint(1, 28)
            desde = f"{y:04d}-{m:02d}-{d:02d}"
        notif = rng.choice(notifs)
        region = rng.choice(regiones)
        vectors.append((
            {"kind": "plazo", "regimen": reg, "dias": dias, "desde": desde, "notificacion": notif, "region": region},
            ["plazo", "--regimen", reg, "--dias", str(dias), "--desde", desde, "--notificacion", notif, "--region", region, "--json"],
        ))

    # 3. 350 vectores Finiquito CT (Arts. 162, 163, 168, 172)
    causales = ["art159", "art161", "art160", "art160-grave", "sin-causal", "renuncia"]
    for i in range(350):
        causal = rng.choice(causales)
        sueldo_uf = rng.choice([15, 30, 60, 90, 120, 150]) if i < 20 else rng.randint(10, 200)
        anios = 0 if i < 25 else rng.randint(0, 18)
        meses = rng.randint(0, 11)
        sin_aviso = rng.choice([False, True])
        sin_tope_11 = rng.choice([False, True])
        sueldo_cent = sueldo_uf * 100 + (i % 100 if i >= 20 else 0)
        args = ["finiquito", "--causal", causal, "--sueldo-cent-uf", str(sueldo_cent), "--anios", str(anios), "--meses", str(meses), "--json"]
        simular = causal != "renuncia" and (causal != "art161" or i % 2 == 0)
        dias_adicionales = i % 3 == 0
        if simular:
            args.append("--simular-art168")
        if dias_adicionales:
            args.append("--dias-adicionales")
        if sin_aviso:
            args.append("--sin-aviso")
        if sin_tope_11:
            args.append("--sin-tope-11")
        vectors.append((
            {"kind": "finiquito", "causal": causal, "sueldo_uf": sueldo_cent / 100, "anios": anios, "meses": meses, "sin_aviso": sin_aviso, "sin_tope_11": sin_tope_11, "simular_art168": simular, "dias_adicionales": dias_adicionales},
            args,
        ))

    assert len(vectors) == 1000
    js_results = run_js_batch([v[0] for v in vectors])

    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        lean_results = list(ex.map(lambda v: run_lean(v[1]), vectors))

    mismatches = 0
    for idx, ((spec, _), js_r, lean_r) in enumerate(zip(vectors, js_results, lean_results)):
        if spec["kind"] == "igc":
            if (
                abs(float(js_r["imp"]) - float(lean_r["impuesto_individual_uta"])) > 0.011
                or abs(float(js_r["split"]) - float(lean_r["impuesto_split_uta"])) > 0.011
            ):
                mismatches += 1
                if mismatches <= 5:
                    print(f"MISMATCH #{idx} IGC {spec}: JS={js_r} vs LEAN={lean_r}")
        elif spec["kind"] == "plazo":
            if (
                js_r["fecha_inicio"] != lean_r["fecha_inicio"]
                or js_r["fecha_vencimiento"] != lean_r["fecha_vencimiento"]
                or js_r["dias_calendario_totales"] != lean_r["dias_calendario_totales"]
            ):
                mismatches += 1
                if mismatches <= 5:
                    print(f"MISMATCH #{idx} PLAZO {spec}: JS={js_r} vs LEAN={lean_r}")
        else:
            if any(lean_r[key] != value for key, value in js_r.items()):
                mismatches += 1
                if mismatches <= 5:
                    print(f"MISMATCH #{idx} FINIQUITO {spec}: JS={js_r} vs LEAN={lean_r}")

    assert mismatches == 0, f"Se detectaron {mismatches} discrepancias en 1000 vectores!"
    print("DIFFERENTIAL_OK: 1000/1000 vectores Lean 4 <-> JS coinciden (0 discrepancias).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

"""Compare the three real executables. No floating point comparison or generated oracle."""
import argparse
from fractions import Fraction
import json
import os
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
LOCAL = ROOT / ".lake/publicable/catala/CommApp/Catala/toolchain/bin/catala.exe"
LEAN = ROOT / ".lake/build/bin/leychilena"
TAX = "catala/dl824_art52_igc.catala_en"
LAB = "catala/codigo_trabajo_finiquito.catala_en"
# SII, AT 2026, tabla ordinaria expresada en pesos. Rebajas en centavos.
TABLE = [(11265804, 0, 0), (25035120, 400, 45063216),
         (41725200, 800, 145203696), (58415280, 1350, 374692296),
         (75105360, 2300, 929637456), (100140480, 3040, 1485417120),
         (258696240, 3500, 1946063328), (None, 4000, 3239544528)]
UTA = 834504
INCOMES = sorted({0, 1, 20000, 40000, 60000, 80000, 100000, 150000, 400000}
                 | {n+d for n in (13500, 30000, 50000, 70000, 90000, 120000, 310000)
                    for d in (-1, 0, 1)})
# sueldo en centésimas, años, meses, días adicionales, simulación, subtotal en 1/10000 UF
CASES = [(12000, 14, 0, False, False, 10800000), (12000, 14, 0, False, True, 13770000),
         (5000, 3, 6, False, False, 2000000), (5000, 3, 6, True, False, 2500000),
         (5001, 1, 0, False, True, 1150230), (2000, 0, 11, True, False, 200000)]

JS = """
import * as calc from './web/engine/calculadoras.js';
const [inputs, jobs] = JSON.parse(process.argv[1]);
console.log(JSON.stringify([inputs.map(n => ({
  impuesto:calc.calcularIGCEscalaExacta(n), tasa:calc.tasaMarginalIGC(n),
  tramos:calc.TRAMOS_ART52.map(t => calc.calcularIGCEscalaExacta(n,[t]))
})), jobs.map(([s,a,m,d,j])=>calc.calcularFiniquito({sueldoUF:s/100,aniosCompletos:a,
  mesesFraccion:m,diasAdicionales:d,despidoDeclaradoInjustificado:j,conAvisoPrevio:false}))]));
"""

def run(*args, reject=False):
    p = subprocess.run(list(map(str, args)), cwd=ROOT, capture_output=True, encoding="utf8", timeout=60)
    if (p.returncode != 0) != reject:
        raise RuntimeError(f"{args[:4]} ({p.returncode}) {p.stderr} {p.stdout[:200]}")
    return p.stdout.strip()

def equal(context, *values):
    if any(v != values[0] for v in values[1:]):
        raise ValueError(f"Diferencia en {context}: {values}")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--catala", default=os.getenv("CATALA") or shutil.which("catala") or LOCAL)
    parser.add_argument("--informe", type=Path)
    cat, output = vars(parser.parse_args()).values()
    equal("versión Catala", run(cat, "--version"), "1.3.2")
    def interpret(file, *args, **opts):
        return run(cat, "interpret", file, "--no-stdlib", "--color=never", "-F", "json", *args, **opts)
    def scope(file, name, data, reject=False):
        raw = interpret(file, "-s", name, "--input", json.dumps(data), reject=reject)
        if not reject:
            return json.loads(raw)
    results = {"catala": "1.3.2", "tests": {}, "AT2026": [], "art161": []}
    for path in (LAB, TAX, "catala/plazos_chilenos.catala_en"):
        run(cat, "typecheck", path, "--no-stdlib")
        tests = [json.loads(line) for line in interpret(path).splitlines()]
        equal(path, len(tests), (ROOT / path).read_text("utf8").splitlines().count("#[test]"))
        if not tests:
            raise ValueError(path)
        results["tests"][path] = len(tests)
    js, jobs = json.loads(run("node", "--input-type=module", "-e", JS, json.dumps([INCOMES, CASES])))
    def tax(n, reject=False):
        return scope(TAX, "ImpuestoGlobalComplementario", {"contribuyente": {
            "renta_imponible_uta": n/1000, "valor_uta_clp": UTA,
            "es_autoridad_art52_bis": False, "renta_funcion_publica_uta": 0,
            "otras_rentas_uta": 0}}, reject)
    for n, browser in zip(INCOMES, js, strict=True):
        lean = json.loads(run(LEAN, "escala52", "--mili-uta", n))
        c = tax(n)
        catala = dict(impuesto=Fraction(c["impuesto_uta"]) * 10**7, tasa=Fraction(c["tasa_marginal"])*10000,
                      tramos=[Fraction(c[f"tramo_{i}_impuesto_uta"])*10**7 for i in range(1,9)])
        clp = Fraction(n*UTA, 1000)
        rate, cent = next((r,b) for lim,r,b in TABLE if lim is None or clp <= lim)
        expected = (clp*rate/10000 - Fraction(cent,100))*10**7/UTA
        equal(n, lean, browser, catala)
        equal(n, lean["impuesto"], sum(lean["tramos"]), expected)
        equal(n, lean["tasa"], rate)
        results["AT2026"].append({"miliUTA": n, **lean})
    for case, browser in zip(CASES, jobs, strict=True):
        s,a,m,d,j,expected = case
        args = ["finiquito","--causal","art161","--sueldo-cent-uf",s,
                "--anios",a,"--meses",m,"--sin-aviso","--json"]
        lean = json.loads(run(LEAN,*args,*(["--dias-adicionales"] if d else []),
                              *(["--simular-art168"] if j else [])))
        c = scope(LAB, "CalculoFiniquito", {"trabajador": {
            "sueldo_mensual_uf": s/100, "valor_uf_clp": 38000, "anios_completos": a, "meses_fraccion": m,
            "dias_adicionales": d, "simular_art168": j, "causal": "Art161Necesidades",
            "con_tope_11_anios": True, "sin_aviso_previo": True}})
        for k, ck in [("subtotal","subtotal_indemnizaciones_uf"),("recargo","recargo_art168_uf")]:
            key = k + "_diezmilesimas_uf"
            equal(case, lean[key], browser[key], Fraction(c[ck])*10000)
        equal(case, lean["anios_computables"], browser["anios_computables"], int(c["anios_computables"]))
        equal(case, lean["subtotal_diezmilesimas_uf"], expected)
        results["art161"].append({"entrada":case[:-1], "subtotal":expected, "recargo":lean["recargo_diezmilesimas_uf"]})
    tax(-1, True)
    for args in (["escala52","--mili-uta","-1"], ["igc"], ["igc","--uta","x"], ["igc","--uta","3","--socios","0"]):
        run(LEAN,*args,reject=True)
    if output:
        output.write_bytes((json.dumps(results, indent=2, ensure_ascii=False)+"\n").encode())
    print(f"Catala 1.3.2 · {results['tests']} · Lean / JS / Catala: {len(INCOMES)} bases AT 2026, {len(CASES)} art. 161.")

if __name__ == "__main__":
    main()

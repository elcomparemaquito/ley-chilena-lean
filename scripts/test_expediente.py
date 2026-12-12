"""CL-1. Comparar el hallazgo completo e incluir controles que no dependen de Lean ni JS."""
from datetime import date, timedelta
from pathlib import Path
from collections import Counter
import json
import subprocess

ROOT = Path(__file__).resolve().parents[1]
CLI = ROOT / ".lake/build/bin/leychilena"
MARCH = dict(formato="CL-1", pregunta="ADM-59", via="ordinaria", compra="", region="nacional",
             inicio="2026-03-06", corte="2026-03-16", antecedentes=[])
R = dict(acto="ingreso", tipo="consta", fecha="2026-03-13", conocido="2026-03-16",
         fuente=1, pagina=1, origen=1, confirmado=True)
NEG = dict(R, tipo="ausente", fuente=2, origen=2)
L = dict(MARCH, pregunta="LAB-177", corte="2026-03-20")
T = dict(MARCH, pregunta="TAX-123", via="art124", corte="2026-05-02")
G = dict(MARCH, pregunta="CON-21", compra="2022-03-23", inicio="2022-04-01", corte="2022-10-02")
JS = """
const e = require('./web/engine/expediente.js');
const xs = JSON.parse(require('node:fs').readFileSync(0, 'utf8'));
for (const x of xs) console.log(JSON.stringify(e.revisar(x)));
const c = e.calendario("LAB-177", "2026-03-06","nacional",5);
if (c.vence !== "2026-03-12") throw Error("Control de calendario de cinco días");
"""

def casos():
    yield MARCH, "insuficiente", "2026-03-13"
    yield dict(MARCH, antecedentes=[R], corte="2026-03-14"), "insuficiente", "2026-03-13"
    yield dict(MARCH, antecedentes=[R]), "acreditado", "2026-03-13"
    yield dict(MARCH, antecedentes=[NEG]), "excluido", "2026-03-13"
    yield dict(MARCH, antecedentes=[NEG,R]), "conflicto", "2026-03-13"
    yield dict(MARCH, antecedentes=[dict(R, confirmado=False)]), "insuficiente", None
    yield dict(MARCH, antecedentes=[dict(R,fecha="2026-03-15")]), "insuficiente", None
    yield dict(MARCH, antecedentes=[dict(NEG,fecha="2026-03-12")]), "insuficiente", None
    yield dict(MARCH, corte="2026-03-13", antecedentes=[dict(NEG,conocido="2026-03-13")]), "pendiente", None
    yield dict(MARCH, inicio=""), "faltaInicio", ""
    yield dict(MARCH, via="art124"), "preferirEspecial", ""
    yield dict(MARCH, via="incierta"), "viaIncierta", ""
    yield dict(MARCH, inicio="2025-12-30"), "sinVersion", ""
    yield dict(MARCH, corte="2026-12-13"), "sinVersion", ""
    yield dict(MARCH, region="bancario"), "region", None
    yield dict(MARCH, inicio="2026-02-29"), "fecha", None
    yield dict(MARCH, antecedentes=[dict(R,fecha="2026-03-04")]), "cronologia", None
    yield dict(MARCH, antecedentes=[dict(R,conocido="2026-03-12")]), "cronologia", None
    yield dict(MARCH, antecedentes=[dict(R,origen=0)]), "referencia", None
    yield dict(MARCH, antecedentes=[dict(R,acto="pago")]), "acto", None
    yield dict(MARCH, antecedentes=[dict(R,confirmado="false")]), "estructura", None
    yield dict(MARCH, formato="CL-0"), "formato", None
    yield dict(MARCH, pregunta="LAB-AMT"), "pregunta", None
    yield dict(MARCH, via="automatica"), "via", None
    yield dict(MARCH, compra="2026-03-01"), "compra", None
    yield dict(L,via="excluida"), "fuera", ""
    yield dict(L,antecedentes=[dict(R,acto="otorgamiento")]), "insuficiente", "2026-03-18"
    yield dict(L,antecedentes=[dict(R,acto=a) for a in ("otorgamiento","disponibilidad")]), "acreditado", "2026-03-18"
    yield T, "insuficiente", "2026-04-20"  # 3 de abril, viernes santo
    yield dict(T,via="incierta"), "viaIncierta", ""
    yield dict(T,via="excluida"), "fuera", ""
    yield G, "insuficiente", "2022-07-01"
    yield dict(G,compra="2022-03-24"), "insuficiente", "2022-10-01"
    yield dict(G,compra=""), "faltaCompra", ""
    yield dict(G,inicio=""), "faltaInicio", ""
    yield dict(G,via="incierta"), "viaIncierta", ""
    yield dict(G,inicio="2022-03-21"), "cronologia", None
    for y, end in [(2023, "2024-02-29"), (2024, "2025-02-28")]:
        d = f"{y}-08-31"
        grant = dict(G,inicio=d,compra=d,corte=end)
        yield grant, "pendiente", end
        yield dict(grant,antecedentes=[dict(R,acto="reclamo",fecha=end,conocido=end)]), "acreditado", end
    # Cobertura de feriados, sábados y zonas. No constituyen referencias independientes.
    for q in (MARCH, L, T):
        for region in ("arica","nacional","chillan","chillan-viejo","resto-nuble"):
            for offset in range(0,300,11):
                yield dict(q,region=region,inicio=str(date(2026,1,1)+timedelta(days=offset)),corte="2026-12-12"), None, None

def run(cmd, data):
    proc = subprocess.run(cmd, input=data, cwd=ROOT, encoding="utf8", capture_output=True,
                          timeout=120, check=True)
    return [json.loads(line) for line in proc.stdout.splitlines()]

def main():
    rows = list(casos())
    xs = [x for x,_,_ in rows]
    future = dict(R,fecha="2026-02-11",conocido="2026-12-15",tipo="invalido",fuente=0)
    xs.extend(dict(x,antecedentes=x["antecedentes"]+[future]) for x,_,_ in rows)
    lean = run([CLI, "expediente"], "".join(json.dumps(x)+"\n" for x in xs))
    js = run(["node","-e",JS], json.dumps(xs))
    for i,(x,l,j) in enumerate(zip(xs,lean,js,strict=True)):
        k = i % len(rows)
        _,status,end = rows[k]
        if l != j or l != lean[k] or (status and l.get("estado",l.get("error")) != status) or (
                end is not None and end != l.get("vence")):
            raise ValueError((i, x,l,j,status,end))
    print(f"CL-1 · {len(rows)} pares, {len(xs)} expedientes, Lean = JS. "
          f"{sum(s is not None for _,s,_ in rows)} controles explícitos. {dict(Counter(l.get('estado','rechazo') for l in lean))}")

if __name__ == "__main__":
    main()

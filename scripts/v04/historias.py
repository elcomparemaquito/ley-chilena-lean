"""Referencia finita para expedientes tras el cierre. Independiente de los dos motores."""
from collections import Counter
from datetime import date, timedelta
from itertools import product
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
CLI = ROOT / ".lake/build/bin/leychilena"
NODE = """const {revisar}=require('./web/engine/expediente.js');
for (const x of JSON.parse(require('node:fs').readFileSync(0,'utf8'))) console.log(JSON.stringify(revisar(x)));"""


def ejecutar(cmd, data):
    p = subprocess.run(cmd, cwd=ROOT, input=data, capture_output=True, encoding="utf8",
                       check=True, timeout=180)
    return [json.loads(s) for s in p.stdout.splitlines()]


def referencia(t, fin, corte):
    """Cada bit de w es la ocurrencia en un día. El día 0 incluye el hecho inicial."""
    valores = [set() for _ in range(64)]
    hasta = [(1 << (j+1))-1 for j in t]
    oportunos = (1 << (fin+1))-1
    for w in range(1 << (corte+1)):
        verdades = sum(1 << i for i, j in enumerate(t) if w & (1 << j))
        verdades |= sum(8 << i for i, m in enumerate(hasta) if not w & m)
        # Una historia satisface todos los subconjuntos de sus seis aserciones verdaderas.
        sub = verdades
        while True:
            valores[sub].add(bool(w & oportunos))
            if not sub:
                break
            sub = (sub-1) & verdades
    return valores


def estado(valores):
    if not valores:
        return "conflicto"
    if len(valores) == 2:
        return "insuficiente"
    return "acreditado" if True in valores else "excluido"


def familia(laboral, indice):
    # Solo enero y febrero en esta serie. Se evitan los festivos nacionales.
    inicio = date(2026, 1, 5) + timedelta(days=indice)
    dia = lambda n: (inicio + timedelta(days=n)).isoformat()
    actos = ["otorgamiento", "disponibilidad"] if laboral else ["ingreso"]
    fin, restantes = 0, 10 if laboral else 5
    while restantes:
        fin += 1
        if (inicio.weekday()+fin) % 7 < (6 if laboral else 5):
            restantes -= 1
    corte = fin + 1 + indice % 2
    t = [fin-1-indice%5, fin, corte]
    valores = referencia(t, fin, corte)
    opciones = []
    for pos, acto in enumerate(actos):
        opciones.append([dict(acto=acto, tipo=tipo, fecha=dia(d),
                              conocido=dia(corte if indice % 3 == 1 else d),
                              fuente=pos*6+i+1, pagina=1, origen=pos*6+i+1, confirmado=True)
                         for i, (tipo, d) in enumerate(product(["consta","ausente"], t))])
    for seleccion in product(range(64), repeat=len(actos)):
        filas = [r for items, mask in zip(opciones, seleccion, strict=True)
                 for i, r in enumerate(items) if mask & (1 << i)]
        if indice % 2:
            filas.reverse()
        x = dict(formato="CL-1", pregunta="LAB-177" if laboral else "ADM-59", inicio=dia(0),
                 compra="", via="ordinaria", region="nacional", corte=dia(corte), antecedentes=filas)
        posibles = [valores[m] for m in seleccion]
        conjunto = {all(z) for z in product(*posibles)}
        yield x, dict(estado=estado(conjunto), vence=dia(fin),
                      actos=[dict(acto=a, resultado=estado(v))
                             for a,v in zip(actos,posibles,strict=True)])


def evaluar(rapido=False):
    filas = []
    minimo = None
    for lab in [False,True]:
        estados = Counter()
        errores = 0
        for n in range(1 if rapido else 25):
            casos = list(familia(lab,n))
            xs = [x for x,_ in casos]
            lean = ejecutar([CLI, "expediente"], "".join(json.dumps(x)+"\n" for x in xs))
            web = ejecutar(["node","-e",NODE], json.dumps(xs))
            for (x, esperado), a, b in zip(casos, lean, web, strict=True):
                estados[esperado["estado"]] += 1
                if a != b or any(a.get(k)!=v for k,v in esperado.items()):
                    errores += 1
                    if minimo is None or len(x["antecedentes"])<len(minimo["entrada"]["antecedentes"]):
                        minimo = dict(entrada=x, esperado=esperado, lean=a, javascript=b)
        filas.append(dict(pregunta="LAB-177" if lab else "ADM-59", casos=sum(estados.values()),
                          estados=dict(estados), discrepancias=errores))
    return dict(series=filas, minimo=minimo)


if __name__=="__main__":
    informe=evaluar()
    print(json.dumps(informe,ensure_ascii=False))
    if informe["minimo"]:
        raise SystemExit(1)

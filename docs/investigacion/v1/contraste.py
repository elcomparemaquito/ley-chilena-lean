"""Preparar hipótesis internas o comparar dos fichas sin acceder al modelo."""
import argparse
import json
import re
import subprocess
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

BASE = Path(__file__).resolve().parent
ROOT = BASE.parents[2]
ARCHIVOS = ROOT / "output"
AREAS = ["laboral", "administrativo"]
CATEGORIAS = ["coincide", "diferencia", "omitida", "sin lectura", "sin respaldo", "otra"]
NEG_ADMIN = "sin ingreso oportuno acreditado por prueba de ausencia"


def leer(p):
    return json.loads(Path(p).read_text(encoding="utf-8"))


def dig(p):
    return sha256(Path(p).read_bytes()).hexdigest()


def escribir(p, obj):
    with Path(p).open("x", encoding="utf-8", newline="\n") as f:
        json.dump(obj, f, indent=2, ensure_ascii=False)
        f.write("\n")


def exigir(cond, msg):
    if not cond:
        raise ValueError(msg)


def ficha(path):
    f = leer(path)
    area = f["area"]
    exigir(area in AREAS and f["final"] is True, "Se requieren dos fichas finales")
    lotes = leer(BASE / "registro.json")["lotes"]
    exigir(f["lote"] == lotes[area]["lote"], "Versión incompatible")
    exigir(re.fullmatch("[A-Za-z0-9]{3,12}", f["codigo"]) and f["declaracion"].strip(), "Falta declaración o código")
    datos = leer(BASE / "casos.json")
    items = datos[area] + (datos["partidas"] if area == "laboral" else [])
    exigir({x[0] for x in items} == set(f["datos"]), "Faltan o sobran casos")
    campos = {}
    for id_, *caso in items:
        if len(caso) == 2:
            opciones = {"linea"+str(i): CATEGORIAS for i in range(len(caso[1]))}
            texto = ["calculo", "limites"]
        else:
            valores = ["sí", "no", "abierto", "fuera"]
            opciones = {"via": ["sí", "no", "dudoso"], "acto": valores,
                        "estado": ["acreditado", "en curso", "insuficiente", "fuera", "otra",
                                   "omisión acreditada" if area == "laboral" else NEG_ADMIN]}
            if area == "laboral":
                opciones["pago"] = valores
            v = f["datos"][id_]["vence"].strip()
            if v not in ("abierto", "fuera"):
                exigir(date.fromisoformat(v).isoformat() == v, id_+" fecha inválida")
            opciones["vence"] = [v]
            texto = ["conteo", "fuente", "soporte"]
        fila = f["datos"][id_]
        exigir(set(fila) == set(texto+["respuesta"]+list(opciones)), id_+" campos incompletos")
        exigir(all(v.strip() for v in fila.values()), id_+" campo vacío")
        exigir(all(fila[k].strip() in vals for k, vals in opciones.items()), id_+" código inválido")
        campos[id_] = {k: fila[k].strip() for k in opciones}
    return f, campos


def comparar(p, q):
    a, x = ficha(p)
    b, y = ficha(q)
    exigir(a["lote"] == b["lote"] and a["area"] == b["area"], "No mezclar lotes")
    exigir(a["codigo"].upper() != b["codigo"].upper(), "Se necesitan dos códigos distintos")
    tabla = []
    for id_, campo in x.items():
        for k, v in campo.items():
            w = y[id_][k]
            tabla.append(dict(id=id_, campo=k, a=v, b=w, acuerdo=v == w,
                              referencia=None, fundamento=None, revisor=None))
    return dict(lote=a["lote"], huellas=[dig(p), dig(q)], area=a["area"],
                aviso="Comparar también fundamentos, cálculos y desacuerdos en texto libre antes de adjudicar.",
                comparaciones=tabla, acuerdos=sum(t["acuerdo"] for t in tabla), total=len(tabla))


def ejecutar(*args, entrada=None):
    return subprocess.run(args, input=entrada, cwd=ROOT, capture_output=True, text=True,
                          encoding="utf-8", check=True).stdout.strip()


def predicciones(conf):
    """La codificación de documentos, fechas y excepciones es humana o asistida."""
    datos = leer(BASE / "casos.json")
    roles = leer(conf)
    resultados = {}
    cli = ROOT / ".lake/build/bin/leychilena"
    if cli.with_suffix(".exe").exists():
        cli = cli.with_suffix(".exe")
    lean = (BASE / "Transferencia.lean").read_text(encoding="utf-8")
    lean += '\nopen Estudio Plazo177\ndef rotulo : Valor → String\n' \
            '  | .si => "sí"\n  | .no => "no"\n  | .abierto => "abierto"\n'
    indices = []
    for area, casos in datos.items():
        exigir(set(roles[area]) == {x[0] for x in casos}, "Codificación incompleta")
        for i, *d in casos:
            exigir(re.fullmatch("[A-Z0-9]{4}", i) and i not in resultados, "ID inválido")
            v, a, b, nota = roles[area][i] if area != "partidas" else (None, *roles[area][i])
            fila = resultados[i] = dict(grupo=area, supuesto=nota)
            if area == "partidas":
                obj = dict(partidas=[dict(nombre=n, tipo="descuento" if "descontado" in n else "haber",
                                           propuesta=x, respaldo=y) for n, x, y in d[1]],
                           transcripcionCompleta=a, liquidoDeclarado=b)
                script = """const r=require('./web/engine/revisor-finiquito.js');
                console.log(JSON.stringify(r.revisar(JSON.parse(require('fs').readFileSync(0,'utf8')))))"""
                fila["javascript"] = json.loads(ejecutar("node", "-e", script, entrada=json.dumps(obj)))
                continue
            if v is None:
                fila["filtro"] = "No se ejecuta el motor. Decisión previa de alcance o activación."
                continue
            _, inicio, corte = d[:3]
            def fecha(x):
                return date.fromisoformat(inicio[:8]+x).isoformat()
            if area == "laboral":
                flags = ["plazo177", "--presencial-ordinario", "--separacion", inicio, "--corte", corte,
                         "--region", "chillan" if d[0] == "Chillán" else "nacional", "--json"]
                for flag, dato in [("--otorgamiento", a), ("--disponibilidad", b)]:
                    if dato:
                        flags += [flag, ("consta/" if dato[0] == "+" else "ausente/")+fecha(dato[1:])]
                res = json.loads(ejecutar(cli, *flags))
                exigir(res["vence"] == v, i+" revisar calendario")
                fila["leanCLI"] = res
            else:
                res = json.loads(ejecutar(cli, "plazo", "--regimen", "admin", "--desde", inicio,
                                          "--dias", "5", "--json"))
                exigir(res["fecha_vencimiento"] == v, i+" revisar calendario")
                fila["vence"] = v
                def f(s):
                    return "⟨"+",".join(str(int(t)) for t in date.fromisoformat(s).isoformat().split("-"))+"⟩"
                hecho = (".consta " if a.startswith("+") else ".sinActoHasta ")+fecha(a[1:]).replace("-", "")
                visto = fecha(str(b)).replace("-", "")
                lean += f'#eval IO.println ("EXP {i} " ++ (((presentacion {f(inicio)} {f(corte)} ' \
                        f'[⟨{hecho}, {visto}⟩]).map rotulo).getD "error"))\n'
                indices.append(i)
    with TemporaryDirectory(dir=ROOT/".lake") as tmp:
        file = Path(tmp) / "Estudio.lean"
        file.write_text(lean, encoding="utf-8")
        log = ejecutar("lake", "env", "lean", str(file))
        exigir("sorryAx" not in log, "Prueba incompleta")
        for i in indices:
            value = re.search(r"^EXP "+i+r" (sí|no|abierto)$", log, re.M)
            exigir(value, i+" sin salida")
            resultados[i]["leanExperimento"] = value[1]
    return dict(advertencia="HIPÓTESIS INTERNAS. No entregar a revisores. No constituyen dictamen.",
                codificacion=dig(conf), casos=resultados)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--preparar", type=Path)
    group.add_argument("--comparar", nargs=2, type=Path)
    parser.add_argument("--salida", required=True, type=Path)
    args = parser.parse_args()
    res = predicciones(args.preparar) if args.preparar else comparar(*args.comparar)
    escribir(args.salida, res)
    print(dig(args.salida))


if __name__ == "__main__":
    main()

"""Valida la identidad de las declaraciones publicitadas y las fichas sintéticas."""
from pathlib import Path
import json
import re
import tempfile
import subprocess
from test_expediente import ROOT, CLI, JS, run
from test_cotejo import JS as COTEJO_JS

def leer(archivo):
    return json.loads((ROOT/"docs/preguntas"/archivo).read_text("utf8"))

def comprobar():
    preguntas=leer("registro.json")
    casos=leer("ejemplos.json")
    if {x["entrada"]["pregunta"] for x in casos}!=set(preguntas):
        raise ValueError("Cobertura de fichas incompleta")
    declaraciones=[]
    for q,p in preguntas.items():
        if not all((ROOT/r).is_file() for r in p["pruebas"]):
            raise ValueError(q)
        for d in [p["definicion"]]+p["teoremas"]:
            if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_.]*",d):
                raise ValueError(d)
            declaraciones.append(d)
    with tempfile.TemporaryDirectory(dir=ROOT/".lake") as directory:
        probe=Path(directory)/"Referencias.lean"
        probe.write_text("import LeyChilena\n"+"".join(f"#check {d}\n" for d in sorted(set(declaraciones))),encoding="utf8")
        subprocess.run(["lake","env","lean",probe],cwd=ROOT,check=True,stdout=subprocess.DEVNULL)
    for cmd,script in [("expediente",JS),("cotejo",COTEJO_JS)]:
        xs=[x for x in casos if x["entrada"]["pregunta"]!="TAX-52"
            and (x["entrada"]["pregunta"]=="LAB-AMT")==(cmd=="cotejo")]
        entradas=[x["entrada"] for x in xs]
        lean=run([CLI,cmd],"".join(json.dumps(x)+"\n" for x in entradas))
        js=run(["node","-e",script],json.dumps(entradas))
        for x,l,j in zip(xs,lean,js,strict=True):
            estado=l if cmd=="cotejo" else l["estado"]
            if l!=j or estado!=x["esperado"] or (cmd=="expediente" and l["vence"]!=x["vence"]):
                raise ValueError((x,l,j))
    for x in casos:
        if x["entrada"]["pregunta"]=="TAX-52":
            [r]=run([CLI,"escala52","--mili-uta",str(x["entrada"]["miliUTA"])],"")
            if r["impuesto"]!=x["esperado"]:
                raise ValueError((x,r))
    print(f"{len(preguntas)} fichas, {len(set(declaraciones))} referencias Lean resueltas y {len(casos)} ejemplos reproducidos.")

if __name__=="__main__":
    comprobar()

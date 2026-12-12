"""Desde la raíz, python -X utf8 scripts/v04/verificar.py [--completo]"""
import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

from historias import evaluar as historias, ROOT
from mutaciones import evaluar as mutaciones, ct

OUT=ROOT/"output/edicion-0.4"
DOC="docs/investigacion/v4"
ENTRADAS=["web/engine/"+k+".js" for k in ("lector-pdf","extraer-finiquito","expediente","recargo168","feriados177","escala52","calculadoras")]
ENTRADAS += ["web/vendor/finiquitos/pdf.js","web/vendor/finiquitos/ocr.js","web/tests/lector-sintetico.html",
             "web/tests/test_extraer_finiquito.mjs","scripts/test_catala.py","scripts/test_expediente.py",
             "scripts/test_premisa168.py",ct.LAB,ct.TAX,"catala/plazos_chilenos.catala_en",
             "Main.lean","lean-toolchain","lakefile.toml",DOC+"/Historias.lean"]
ENTRADAS += ["scripts/v04/"+k for k in ["historias.py","documentos.py","mutaciones.py","separadores.mjs","verificar.py","requirements.txt"]]


def huellas():
    def digest(k):
        b=(ROOT/k).read_bytes()
        if not k.startswith("web/vendor/"):
            b=b.replace(b"\r\n",b"\n")
        return sha256(b).hexdigest()
    # Las dependencias de Lean se incluyen aunque el teorema sea un anexo.
    archivos=[p.relative_to(ROOT).as_posix() for p in (ROOT/"LeyChilena").rglob("*.lean")]
    return {s:digest(s) for s in sorted(ENTRADAS+archivos+["LeyChilena.lean"])}


def comprobar(ok,mensaje):
    if not ok:
        raise ValueError(mensaje)


def correr(*args):
    p=subprocess.run(args,cwd=ROOT,capture_output=True,encoding="utf8",errors="replace",timeout=900)
    if p.returncode:
        print(p.stdout[-3000:],p.stderr[-2000:],file=sys.stderr)
        p.check_returncode()
    return p.stdout.strip()


def verificar(d,completo=True):
    comprobar(d["huellas"]==huellas(),"Código distinto del verificado")
    comprobar(d["version"]=="0.4" and d["completo"]==completo,"Alcance equivocado")
    comprobar(d["separadores"]=={"controles":150,"ambiguas":180},"Faltan pruebas de lectura")
    h=d["historias"]
    comprobar(not h["minimo"] and [s["casos"] for s in h["series"]]==([1600,102400] if completo else [64,4096]),"Expedientes incompletos")
    comprobar(all(not s["discrepancias"] and s["casos"]==sum(s["estados"].values()) for s in h["series"]),"Estados distintos")
    if not completo:
        return
    ms=d["mutaciones"]
    comprobar(len(ms)==len({(m["motor"],m["regla"],m["antes"],m["despues"]) for m in ms})==100,"Mutaciones repetidas")
    comprobar(all(m["detectada"] and m["original"]!=m["modificada"] for m in ms),"Hay mutaciones no detectadas")
    comprobar([sum(m["motor"]==k for m in ms) for k in ["Lean","JavaScript","Catala"]]==[20,40,40],"Cobertura alterada")
    comprobar(d["catala"]=={"version":"1.3.2","tributario":30,"laboral":6,"internas":13},"Falta la comparación Catala")
    pdf=d["pdf"]
    comprobar([r["documentos"] for r in pdf]==[200,200,200,200,190,10],"Muestra PDF incompleta")
    for r in pdf:
        n=r["documentos"]
        comprobar(r["incorrectas"]==r["faltantes"]==0,"Lecturas incorrectas o perdidas")
        if r["formato"]=="espacios":
            comprobar(r["revision"]==5*n and r["exactas"]==r["completos"]==0,"Ambigüedad sin resolver")
        else:
            comprobar(r["completos"]==n and r["exactas"]==n*5 and r["revision"]==0,"PDF incompleto")


def principal():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--completo",action="store_true")
    p.add_argument("--catala",type=Path)
    p.add_argument("--channel",help="Canal Playwright, por ejemplo msedge. Chromium por defecto.")
    args=p.parse_args()
    if not __debug__:
        raise SystemExit("Ejecuta sin -O")
    OUT.mkdir(parents=True,exist_ok=True)
    out=OUT/("resultados.json" if args.completo else "rapido.json")
    print("Compilación y teorema de historias",flush=True)
    entradas=huellas()
    correr("lake","build","leychilena")
    prueba=correr("lake","env","lean",DOC+"/Historias.lean")
    comprobar(prueba=="'Historias.correspondencia' depends on axioms: [propext, Quot.sound]",prueba)
    correr("node","--test","web/tests/test_extraer_finiquito.mjs")
    sep=json.loads(correr("node","scripts/v04/separadores.mjs"))
    print("Separadores",sep,flush=True)
    h=historias(not args.completo)
    print("Historias",h["series"],flush=True)
    datos=dict(version="0.4",completo=args.completo,huellas=entradas,teorema=prueba,separadores=sep,historias=h)
    if args.completo:
        cat=str(args.catala.resolve()) if args.catala else os.environ.get("CATALA") or shutil.which("catala") or str(ct.LOCAL)
        with tempfile.TemporaryDirectory(dir=ROOT/".lake") as d:
            archivo=Path(d)/"comparacion.json"
            print(correr(sys.executable,"-X","utf8","scripts/test_catala.py","--catala",cat,"--informe",archivo),flush=True)
            comprobar(archivo.read_bytes()==(ROOT/"docs/investigacion/v2/comparacion.json").read_bytes().replace(b"\r\n",b"\n"),"Cambió el contraste de referencia")
            registros=json.loads(archivo.read_text("utf8"))
            datos["catala"]=dict(version=registros["catala"],tributario=len(registros["AT2026"]),
                                 laboral=len(registros["art161"]),internas=sum(registros["tests"].values()))
        datos["mutaciones"]=mutaciones(cat)
        from documentos import evaluar
        datos["pdf"]=evaluar(args.channel)
    estado="correcto"
    try:
        verificar(datos,args.completo)
    except ValueError:
        estado="fallo"
        raise
    finally:
        archivo=out if estado=="correcto" else out.with_suffix(".fallo.json")
        archivo.write_bytes((json.dumps(datos,ensure_ascii=False,sort_keys=True,indent=2)+"\n").encode())
        print(estado,archivo,flush=True)


if __name__=="__main__":
    principal()

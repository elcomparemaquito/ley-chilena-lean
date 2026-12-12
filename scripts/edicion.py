"""Empaquetado por lista cerrada. No publica, firma ni concede aprobación jurídica."""
import argparse
from hashlib import sha256
from html.parser import HTMLParser
import json
from pathlib import Path
import subprocess
import tempfile
import sys
from zipfile import ZipFile, ZipInfo

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "output/edicion"
V2 = "docs/investigacion/v2"
SNAP = V2 + "/fuentes.json"
PREGUNTAS = {"ADM-59":(210676,"1 25 45 46 47 59"),"LAB-177":(207436,"177"),
             "TAX-123":(6374,"10 123_bis 124"),"CON-21":(1160403,"20 21"),
             "TAX-52":(6368,"52"),"LAB-AMT":(207436,"162 163 168 172")}
WEB = """estudio.html estudio.css estudio.js engine/expediente.js engine/escala52.js
engine/feriados177.js engine/revisor-finiquito.js""".split()
FUENTES = """LICENSE Main.lean LeyChilena.lean lakefile.toml lake-manifest.json lean-toolchain
catala/codigo_trabajo_finiquito.catala_en catala/dl824_art52_igc.catala_en catala/plazos_chilenos.catala_en
docs/austria/Audit.lean docs/austria/probes.py scripts/test_catala.py scripts/test_expediente.py
scripts/test_estudio.py scripts/test_cotejo.py scripts/verificar_producto.py scripts/test_plazo177.py
scripts/test_differential.py scripts/catala_local.ps1 scripts/compile_catala_web.py data/feriados_chile.json
web/engine/plazo177.js web/engine/calculadoras.js docs/investigacion/v2/fuentes.json
docs/investigacion/v2/paper.md docs/investigacion/v2/comparacion.json docs/investigacion/v2/README.md
docs/investigacion/v2/paper.py docs/investigacion/v2/acta-tecnica.md""".split()

def leer(path):
    p = ROOT/path
    if not p.resolve().is_relative_to(ROOT) or p.is_symlink():
        raise ValueError(path)
    return p.read_bytes().replace(b"\r\n",b"\n")

def huella(data):
    return sha256(data).hexdigest()

def serial(d):
    return (json.dumps(d, ensure_ascii=False,sort_keys=True,indent=2)+"\n").encode()

def inventario():
    index = json.loads(leer("data/bcn_hashes.json"))["articles"]
    selection = {}
    for q,(norma,arts) in PREGUNTAS.items():
        keys = [(norma,art.replace("_"," ")) for art in arts.split()]
        if q=="CON-21":
            keys.extend([(172986,"48"),(1170464,"quinto transitorio")])
        row = {}
        for n,a in keys:
            found = [r["sha256"] for r in index if r["idNorma"]==n and r["articulo"]==a]
            if len(found)>1:
                raise ValueError((q,n,a,"identificador ambiguo"))
            row[f"{n}/{a}"] = found[0] if found else None
        selection[q] = row
    return {"fecha":"2026-12-12","version":"0.2","catalogoLocal":selection,
            "advertencia":"Huellas del inventario local. Un valor nulo señala una versión pendiente. Sin certificación de vigencia.",
            "calendario":{k:huella(leer(k)) for k in ["data/feriados_chile.json","LeyChilena/Kernel/FeriadosChileData.lean","web/engine/feriados177.js"]},
            "comparacion":huella(leer(V2+"/comparacion.json"))}

class Local(HTMLParser):
    def __init__(self, files):
        super().__init__()
        self.files=files
    def handle_starttag(self,tag,attrs):
        for name,value in attrs:
            if name in ["href","src"] and value not in self.files:
                if tag!="a" or not value.startswith("https://"):
                    raise ValueError(value)

def zipfile(name, files):
    files = dict(files)
    files["SHA256SUMS"] = "".join(f"{huella(files[k])}  {k}\n" for k in sorted(files)).encode()
    path = OUT/name
    with ZipFile(path,"w") as z:
        for k in sorted(files):
            item=ZipInfo(k,(2026,12,12,0,0,0))
            item.create_system=3
            item.external_attr=0o100644<<16
            z.writestr(item,files[k])
    with ZipFile(path) as z:
        if z.testzip() or set(z.namelist())!=set(files) or any(z.read(k)!=v for k,v in files.items()):
            raise ValueError("Archivo distinto de su inventario")
    print(name,huella(path.read_bytes()),flush=True)
    return path

def biblioteca():
    # Sólo módulos de la biblioteca bajo seguimiento de git. No incluir archivos de trabajo ni datos.
    paths=subprocess.check_output(["git","ls-files","-z","LeyChilena"],cwd=ROOT).decode().split("\0")
    paths=[p for p in paths if p.endswith(".lean")]
    src={p:leer(p) for p in FUENTES + paths + ["web/"+v for v in WEB]}
    src["LEEME.md"]=src[V2+"/README.md"]
    return src

def laboratorio(retirar):
    snap = json.loads(leer(SNAP))
    if inventario()!=snap:
        raise ValueError("Cambió una fuente, el calendario o la comparación. Revisar antes de distribuir.")
    files={k:leer("web/"+k) for k in WEB}
    files["LICENSE"]=leer("LICENSE")
    files["fuentes.json"]=leer(SNAP)
    files["LEEME.md"]=leer(V2+"/README.md")
    meta={"version":"0.2","revisionNucleo":"071d178","fecha":snap["fecha"],"retiradas":sorted(set(retirar)),
          "calendario":snap["calendario"],"fuentes":huella(files["fuentes.json"]),
          "codigo":{k:huella(v) for k,v in files.items() if k.endswith(".js")}}
    files["edicion.js"]=b"const Edicion = "+serial(meta).rstrip()+b";\n"
    html=files.pop("estudio.html").decode().replace('<script defer src="estudio.js">','<script defer src="edicion.js"></script>\n<script defer src="estudio.js">')
    Local(files).feed(html)
    files["index.html"]=html.encode()
    return files

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--retirar",action="append",choices=PREGUNTAS,default=[])
    p.add_argument("--reconstruir",action="store_true")
    p.add_argument("--catala",type=Path)
    args=p.parse_args()
    OUT.mkdir(parents=True,exist_ok=True)
    if set(args.retirar)==set(PREGUNTAS):
        raise ValueError("Ninguna pregunta disponible")
    web=zipfile("retiro.zip" if args.retirar else "laboratorio.zip",laboratorio(args.retirar))
    if args.retirar:
        return
    src=zipfile("metodos.zip",biblioteca())
    (OUT/"SHA256SUMS").write_bytes("".join(f"{huella(p.read_bytes())}  {p.name}\n" for p in (web,src)).encode())
    if args.reconstruir:
        (ROOT/".lake").mkdir(exist_ok=True)
        with tempfile.TemporaryDirectory(dir=ROOT/".lake") as tmp:
            with ZipFile(src) as z:
                z.extractall(tmp)
            cat=["--catala",str(args.catala.resolve())] if args.catala else []
            subprocess.run([sys.executable,"-X","utf8","scripts/verificar_producto.py",*cat],cwd=tmp,check=True)
            print("Reproducción limpia local del archivo de métodos completada.")

if __name__=="__main__":
    main()

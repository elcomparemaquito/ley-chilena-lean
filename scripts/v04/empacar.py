"""Edición 0.4 reproducible sin Git, documentos reales ni archivos privados."""
import argparse
from pathlib import Path
import json
import sys

from verificar import OUT, ROOT, DOC, verificar, comprobar
sys.path.insert(0, str(ROOT / "scripts"))
import edicion as base

REFERENCIA = "025d153562e00002c32f048dfa9d7a00243bf02187c1f47a8268ad5a2617fd34"
INFORME = ("informe.md", "resultados.json", "Historias.lean")
TALLER = ("index.html", "estilo.css", "demo.js", "muestra.js")
VENDOR = "web/vendor/finiquitos/"
AVISOS = """Fuentes.txt PDFjs-LICENSE.txt Tesseract-LICENSE.txt Tesseract-core-LICENSE.txt
Tesseract-NOTICES.txt Tesseract-worker-NOTICES.txt""".split()
EXTRAS = """.gitattributes .github/ISSUE_TEMPLATE/contraejemplo-sintetico.yml .github/workflows/v04.yml
LICENSE lake-manifest.json scripts/catala_local.ps1 scripts/edicion.py scripts/v04/empacar.py
scripts/reproducir_informe.py scripts/test_estudio.py
scripts/v04/test_demo.py scripts/pdf-vendor/package-lock.json scripts/pdf-vendor/package.json
scripts/pdf-vendor/README.md scripts/pdf-vendor/build.mjs
docs/investigacion/v2/comparacion.json docs/investigacion/v3/README.md
docs/investigacion/v3_1/README.md docs/investigacion/v3_1/fuentes.json docs/investigacion/v3_1/Inicio.lean
docs/preguntas/ejemplos.json docs/preguntas/registro.json docs/preguntas/lecturas-bcn.json
data/feriados_chile.json""".split()


def laboratorio():
    casos = base.laboratorio([])
    casos["LEEME.md"] = ("# Siete ejercicios de investigación 0.3.1\n\n"
                         "Abre index.html y usa los datos ficticios. El taller 0.4 se encuentra en la carpeta superior. "
                         "La revisión jurídica independiente sigue pendiente.\n").encode()
    archivos = {"casos/" + k: v for k, v in casos.items()}
    archivos.update({k: base.leer("web/abierto/" + k) for k in TALLER})
    for k in ["engine/extraer-finiquito.js", "engine/revisor-finiquito.js", "engine/lector-pdf.js"]:
        archivos[k] = base.leer("web/" + k)
    for k in ["pdf.js", "PDFjs-LICENSE.txt"]:
        ruta = VENDOR + k
        base.leer(ruta)
        archivos["vendor/finiquitos/" + k] = (ROOT / ruta).read_bytes()
    archivos["vendor/finiquitos/Fuentes.txt"] = (
        "PDF.js 6.5.438 · Mozilla y colaboradores · https://github.com/mozilla/pdf.js\n"
        "Licencia Apache 2.0 en PDFjs-LICENSE.txt\n").encode()
    archivos.update({k: base.leer(DOC + "/" + k) for k in INFORME})
    archivos["LICENSE"] = base.leer("LICENSE")
    archivos["LEEME.md"] = base.leer(DOC + "/README.md").split(b"## Para revisar")[0].rstrip() + b"\n"
    html = archivos["index.html"].decode().replace("../engine/", "engine/")
    html = html.replace("../estudio.html", "casos/index.html").replace("../../" + DOC + "/", "")
    base.Local(archivos).feed(html)
    archivos["index.html"] = html.encode()
    return archivos


def indice_minimo():
    # Se omiten textos, rutas y otros metadatos del catálogo del repositorio.
    articulos = json.loads(base.leer(base.SNAP))["articulos"]
    indice = {}
    for grupo in articulos.values():
        for k, v in grupo.items():
            if v["procedencia"] == "catalogoLocal":
                norma, articulo = k.split("/", 1)
                indice[k] = dict(idNorma=int(norma), articulo=articulo, sha256=v["sha256"])
    return base.serial({"articles": [indice[k] for k in sorted(indice)]})


def metodos(d):
    nombres = set(d["huellas"]) | set(EXTRAS)
    nombres.update("web/" + k for k in base.WEB)
    nombres.update("web/abierto/" + k for k in TALLER)
    nombres.update(DOC + "/" + k for k in (*INFORME, "README.md"))
    nombres.update(VENDOR + k for k in AVISOS)
    archivos = {}
    for k in nombres:
        contenido = base.leer(k)
        if k.startswith(VENDOR) and k.endswith((".js", "LICENSE.txt")):
            contenido = (ROOT / k).read_bytes()
        archivos[k] = contenido
    archivos["README.md"] = archivos[DOC + "/README.md"]
    archivos["data/bcn_hashes.json"] = indice_minimo()
    archivos[".gitignore"] = b".lake/\noutput/\ntmp/\n.venv/\n__pycache__/\nnode_modules/\n*.pdf\n.env*\n"
    return archivos


def principal():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--comparar", action="store_true", help="Exigir la reproducción local de todos los resultados.")
    opts = parser.parse_args()
    referencia = base.leer(DOC + "/resultados.json")
    comprobar(base.huella(referencia) == REFERENCIA, "Cambió la evidencia de referencia 0.4")
    d = json.loads(referencia)
    verificar(d)
    if opts.comparar:
        comprobar((OUT / "resultados.json").read_bytes() == referencia, "La reproducción difiere de la referencia")
    base.OUT = OUT
    OUT.mkdir(parents=True, exist_ok=True)
    sumas = []
    for nombre, archivos in [("laboratorio.zip", laboratorio()), ("metodos.zip", metodos(d))]:
        for k in archivos:
            ruta = Path(k)
            comprobar(not ruta.is_absolute() and ".." not in ruta.parts and "\\" not in k, k)
            comprobar(not k.lower().endswith((".pdf", ".exe", ".msi", ".zip", ".b64", ".env")), k)
        zip_path = base.zipfile(nombre, archivos)
        sumas.append(f"{base.huella(zip_path.read_bytes())}  {nombre}\n")
    (OUT / "SHA256SUMS").write_bytes("".join(sumas).encode())


if __name__ == "__main__":
    principal()

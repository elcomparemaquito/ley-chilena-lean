"""Construye un ZIP local reproducible del revisor, sin dependencias de red."""
from argparse import ArgumentParser
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "web"
OUT = ROOT / ".lake" / "preview"
# Lista cerrada para no incluir documentos privados que estén en el directorio.
ARCHIVOS = """
revisor-finiquito.html revisor-finiquito.css revisor-finiquito-ui.js
importar-finiquito.js plazo177-ui.js
engine/revisor-finiquito.js engine/lector-pdf.js engine/extraer-finiquito.js
engine/plazo177.js engine/feriados177.js
ejemplos-pdf/caso-local.js ejemplos-pdf/caso-mmdh.md ejemplos-pdf/formatos.md
ejemplos-pdf/finiquito-real-mmdh.pdf ejemplos-pdf/calculo-real-mmdh.pdf
ejemplos-pdf/respaldo-real-mmdh.pdf ejemplos-pdf/dt-papel.pdf
ejemplos-pdf/mi-dt.pdf ejemplos-pdf/coreduc.pdf
vendor/finiquitos/pdf.js vendor/finiquitos/ocr.js vendor/finiquitos/Fuentes.txt
vendor/finiquitos/PDFjs-LICENSE.txt vendor/finiquitos/Tesseract-LICENSE.txt
vendor/finiquitos/Tesseract-NOTICES.txt vendor/finiquitos/Tesseract-core-LICENSE.txt
vendor/finiquitos/Tesseract-worker-NOTICES.txt
""".split()


class VerificarEnlaces(HTMLParser):
    def __init__(self, files):
        super().__init__()
        self.files = files

    def handle_starttag(self, tag, attrs):
        for key, value in attrs:
            if key in {"href", "src"} and value:
                url = urlsplit(value)
                if url.scheme and (tag != "a" or url.scheme != "https"):
                    raise ValueError(f"Recurso externo inesperado {value}")
                if not url.scheme and url.path and url.path.removeprefix("./") not in self.files:
                    raise FileNotFoundError(value)


def archivo(p):
    data = p.read_bytes()
    # Git puede exportar los avisos y Fuentes.txt con CRLF en Windows.
    # Conserva sin cambios los archivos marcados como binarios o -text.
    preservar = "vendor" in p.parts and (p.suffix == ".js" or p.name.endswith("LICENSE.txt"))
    return data if preservar or p.suffix in (".pdf", ".png") else data.replace(b"\r\n", b"\n")


def verificar(files):
    for key, contents in files.items():
        if not contents:
            raise ValueError(f"Archivo vacío {key}")
        if key.endswith(".html"):
            VerificarEnlaces(files).feed(contents.decode("utf-8"))


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--site", type=Path, help="Directorio nuevo para el sitio estático")
    args = parser.parse_args()
    files = {name: archivo(WEB / name) for name in ARCHIVOS}
    files["LICENSE"] = archivo(ROOT / "LICENSE")
    files["LEEME.txt"] = archivo(ROOT / "docs" / "piloto-finiquito.md")
    if args.site:
        site = dict(files)
        for name in ["index.html", "styles.css", "app.js", "engine/calculadoras.js"]:
            site[name] = archivo(WEB / name)
        verificar(site)
        args.site.mkdir(parents=True, exist_ok=False)
        for name, data in site.items():
            path = args.site / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
    files["revisor-finiquito.html"] = files["revisor-finiquito.html"].replace(b"./index.html", b"./LEEME.txt")
    verificar(files)
    files["SHA256SUMS"] = "".join(f"{sha256(data).hexdigest()}  {name}\n"
                                  for name, data in sorted(files.items())).encode()
    OUT.mkdir(parents=True, exist_ok=True)
    destino = OUT / "finiquito-investigacion.zip"
    with ZipFile(destino, "w") as z:
        for name, data in sorted(files.items()):
            meta = ZipInfo(name)
            meta.create_system = 3
            meta.external_attr = 0o100644 << 16
            z.writestr(meta, data, compress_type=ZIP_DEFLATED)
    with ZipFile(destino) as z:
        assert z.testzip() is None
        for name, data in files.items():
            assert z.read(name) == data
    print(destino, sha256(destino.read_bytes()).hexdigest())


if __name__ == "__main__":
    main()

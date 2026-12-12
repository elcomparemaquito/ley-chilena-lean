"""Los controles del taller deben funcionar sin Internet ni instalación del servidor."""
import argparse
from hashlib import sha256
from pathlib import Path
import sys
from playwright.sync_api import sync_playwright,expect
from tempfile import TemporaryDirectory
from zipfile import ZipFile

ROOT=Path(__file__).resolve().parents[2]


def comprobar_zip(z):
    sumas=z.read("SHA256SUMS").decode().splitlines()
    esperado=[f"{sha256(z.read(k)).hexdigest()}  {k}" for k in sorted(z.namelist()) if k!="SHA256SUMS"]
    if sumas!=esperado or len(z.namelist())!=len(set(z.namelist())):
        raise ValueError("Inventario distinto de los archivos del ZIP")


def probar(api,archivo,opts):
    br=api.chromium.launch(channel=opts.channel)
    p=br.new_page(offline=True,locale="es-CL",viewport={"width":1330,"height":970})
    p.set_default_timeout(6000)
    errores=[]
    p.on("pageerror",lambda e: errores.append(str(e)))
    p.on("request",lambda r: errores.append(r.url) if r.url.startswith("http") else None)
    p.goto(archivo.as_uri())
    for a in p.locator("a[href]").all():
        href=a.get_attribute("href")
        if not href.startswith("https:") and not (archivo.parent/href).is_file():
            raise ValueError(href)
    conclusion=p.locator("#conclusion")
    expect(conclusion).to_contain_text("se compensan")
    expect(p.locator("#efecto0")).to_contain_text("−$20.000")
    expect(p.locator("#efecto2")).to_contain_text("+$20.000")
    if opts.captura:
        p.screenshot(path=opts.captura,full_page=True)
    p.locator("#espacios").click()
    expect(p.locator("#estadoPdf")).to_contain_text("3 cifras leídas")
    expect(p.locator("#m00")).to_have_value("200.000")
    expect(p.locator("#m20")).to_have_value("30.000")
    expect(p.locator("#declarado")).to_have_value("523.257")
    p.locator("#origen summary").click()
    expect(p.locator("#lineas")).to_contain_text("353 257")
    with p.expect_download() as evento:
        p.locator("#documento").click()
    descarga=evento.value
    if not descarga.path().read_bytes().startswith(b"%PDF-"):
        raise ValueError("Descarga de PDF inválida")
    if opts.captura:
        descarga.save_as(opts.captura.with_name("propuesta-ficticia.pdf"))
        p.screenshot(path=opts.captura.with_name("lectura.png"),full_page=True)
    expect(conclusion).to_contain_text("Falta revisar")
    expect(p.locator("#m10")).to_have_attribute("aria-invalid","true")
    expect(p.locator("#sumas")).not_to_contain_text("$")
    p.locator("#m10").fill("353.257")
    expect(conclusion).to_contain_text("coinciden")
    p.locator("#declarado").fill("1")
    expect(conclusion).to_contain_text("no cuadra")
    for v in ["9007199254740991","1.234,80","-200","12x",""]:
        p.locator("#m00").fill(v)
        expect(conclusion).to_contain_text("Falta revisar")
    p.locator("#restaurar").click()
    p.locator("#m20").fill("30.000")
    expect(p.locator("#sumas")).to_contain_text("−$20.000")
    p.set_viewport_size({"width":360,"height":850})
    for boton in ["restaurar","espacios"]:
        p.locator("#"+boton).click()
        if boton=="espacios":
            expect(conclusion).to_contain_text("Falta revisar")
            p.locator("#origen summary").click()
        if not p.evaluate("document.documentElement.scrollWidth<=innerWidth"):
            raise ValueError("Desborde de la página a 360 px")
    if opts.captura:
        p.screenshot(path=opts.captura.with_name("movil.png"),full_page=True)
    p.get_by_role("link",name="Explorar los siete casos").click()
    expect(p.locator("#opciones button")).to_have_count(7)
    expect(p.locator("#resumen")).to_contain_text("Falta evidencia")
    if errores:
        raise ValueError(errores)
    br.close()
    print("Taller, PDF generado, lectura, descarga, correcciones, enlaces, siete casos y pantalla de 360 px verificados sin red.")


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--channel")
    p.add_argument("--zip",type=Path)
    p.add_argument("--informes",action="store_true",help="Contrastar también las exportaciones del laboratorio empaquetado.")
    p.add_argument("--captura",type=Path)
    opts=p.parse_args()
    if opts.informes and not opts.zip:
        p.error("--informes requiere --zip")
    with TemporaryDirectory() as d:
        archivo=ROOT/"web/abierto/index.html"
        if opts.zip:
            with ZipFile(opts.zip) as z:
                comprobar_zip(z)
                z.extractall(d)
            archivo=Path(d)/"index.html"
        with sync_playwright() as api:
            probar(api,archivo,opts)
        if opts.informes:
            sys.path.insert(0,str(ROOT/"scripts"))
            import test_estudio
            casos=Path(d)/"casos"
            config=argparse.Namespace(zip=opts.zip,channel=opts.channel,retiro=False,captura=None)
            test_estudio.run(casos/"index.html",config,casos)

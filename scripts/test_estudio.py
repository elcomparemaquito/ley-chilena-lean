"""Pruebas del paquete extraído y de la vista local, sin red."""
import argparse
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile
import json
from playwright.sync_api import sync_playwright, expect

ROOT = Path(__file__).resolve().parents[1]

def run(app, opts, tmp):
    with sync_playwright() as api:
        browser = api.chromium.launch(channel=opts.channel)
        p = browser.new_page(locale="es-CL",offline=True, viewport={"width":1280,"height":1000})
        p.set_default_timeout(4500)
        issues = []
        p.on("pageerror",lambda e: issues.append(str(e)))
        p.on("request",lambda r: issues.append(r.url) if r.url.startswith("http") else None)
        p.on("console",lambda c: issues.append(c.text) if c.type=="error" else None)
        p.goto(app.as_uri())
        def open_case(q):
            # Cada consulta comienza en una navegación limpia. Evita acumular el
            # límite de descargas repetidas de Chromium en una misma página.
            p.reload()
            p.locator(f'[data-q="{q}"]').click()
        def report():
            with p.expect_download() as item:
                p.locator("#descargar").click()
            item.value.save_as(tmp/"caso.json")
            body = json.loads((tmp/"caso.json").read_text("utf8"))
            assert body["motor"]=="JavaScript" and body["validacionJuridica"]=="pendiente"
            if opts.zip:
                assert body["edicion"]["version"] == "0.3"
                assert body["edicion"]["preguntas"][body["hallazgo"]["pregunta"]]["pruebas"]
            assert body["explicacion"]["limites"]
            return body["hallazgo"]
        if opts.retiro:
            expect(p.locator('[data-q="ADM-59"]')).to_have_count(0)
            open_case("LAB-177")
            assert report()["estado"]=="acreditado"
            print("Retiro selectivo comprobado.")
            return
        expect(p.locator("#resumen")).to_contain_text("Falta evidencia")
        assert report()["antecedentes"]==[]
        if opts.captura:
            p.screenshot(path=opts.captura, full_page=True)
        p.locator("#corte").fill("2026-03-16")
        expect(p.locator("#resumen")).to_contain_text("oportuno")
        assert report()["vence"]=="2026-03-13"
        p.locator("#agregar").click()
        expect(p.locator("#descargar")).to_be_disabled()
        p.locator("#f2").fill("2026-03-13")
        p.locator("#k2").fill("2026-03-16")
        p.locator("#t2").select_option("ausente")
        p.locator("#c2").check()
        assert report()["estado"]=="conflicto"
        p.locator("#filas button").last.click()
        assert report()["estado"]=="acreditado"
        p.locator("#via").select_option("art124")
        assert report()["estado"]=="preferirEspecial"
        p.locator("#reiniciar").click()
        p.locator("#f1").fill("2026-03-10")
        p.locator("#k1").fill("2026-03-10")
        p.locator("#agregar").click()
        p.locator("#f2").fill("2026-03-11")
        p.locator("#k2").fill("2026-03-11")
        p.locator("#t2").select_option("ausente")
        p.locator("#c2").check()
        assert report()["estado"]=="conflicto"
        expect(p.locator("#detalle")).to_contain_text("ausencia hasta el 11/03/2026")
        open_case("LAB-177")
        assert report()["vence"]=="2026-03-18"
        p.locator("#c2").uncheck()
        assert report()["estado"]=="insuficiente"
        open_case("LAB-AMT")
        r=report()
        assert r["descuadre"]==0 and [a["diferencia"] for a in r["resultados"]]==[-20000,0,20000]
        p.locator("#p0").fill("no válido")
        expect(p.locator("#descargar")).to_be_disabled()
        open_case("LAB-168")
        inicial=report()
        assert inicial["estado"]=="insuficiente"
        assert inicial["escenarios"]==dict(base=10800000,simulacion=13770000,diferencia=2970000,unidad="0.0001 UF")
        expect(p.locator("#detalle")).to_contain_text("297 UF")
        if opts.captura:
            p.screenshot(path=opts.captura.with_name("recargo.png"), full_page=True)
        p.locator("#agregar").click()
        assert report()["estado"]=="insuficiente"
        p.locator("#c1").check()
        assert report()["estado"]=="acreditado"
        p.locator("#corte").fill("2026-11-03")
        anterior=report()
        assert anterior["antecedentes"]==[] and anterior["estado"]=="insuficiente"
        p.locator("#corte").fill("2026-11-04")
        p.locator("#t1").select_option("rechaza")
        assert report()["estado"]=="excluido"
        p.locator("#agregar").click()
        p.locator("#c2").check()
        conflicto=report()
        assert conflicto["estado"]=="conflicto" and conflicto["escenarios"]==inicial["escenarios"]
        p.locator("#meses").fill("12")
        expect(p.locator("#descargar")).to_be_disabled()
        open_case("CON-21")
        assert report()["estado"]=="acreditado"
        p.locator("#compra").fill("2022-03-23")
        assert report()["vence"]=="2022-07-01" and report()["estado"]=="insuficiente"
        open_case("TAX-123")
        assert report()["vence"]=="2026-04-20"
        open_case("TAX-52")
        p.locator("#uta").fill("13,501")
        assert report()["impuesto"]==400
        p.locator("#uta").fill("-1")
        expect(p.locator("#descargar")).to_be_disabled()
        p.set_viewport_size({"width":360,"height":820})
        for q in ["LAB-AMT","LAB-168","CON-21","TAX-123","TAX-52","LAB-177","ADM-59"]:
            p.locator(f'[data-q="{q}"]').click()
            assert p.evaluate("document.documentElement.scrollWidth <= innerWidth"),q
        assert not issues,issues
        browser.close()
        print("Siete preguntas, cambios de estado, informe, móvil y escritorio sin red verificados.")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--channel")
    parser.add_argument("--zip",type=Path)
    parser.add_argument("--captura",type=Path)
    parser.add_argument("--retiro",action="store_true")
    options=parser.parse_args()
    with TemporaryDirectory() as directory:
        path=Path(directory)
        if options.zip:
            with ZipFile(options.zip) as z:
                z.extractall(path)
        run(path/"index.html" if options.zip else ROOT/"web/estudio.html",options,path)

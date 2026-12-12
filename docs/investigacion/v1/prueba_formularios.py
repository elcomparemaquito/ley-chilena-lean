"""Prueba en Edge de paquetes extraídos con respuestas ficticias, sin transmisión."""
import argparse
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from playwright.sync_api import sync_playwright
from contraste import ARCHIVOS, BASE, AREAS, leer, dig, comparar


def probar(browser, area, tmp):
    registro = leer(BASE / "registro.json")
    archivos = ARCHIVOS / "revisores" / (area+".zip")
    assert dig(archivos) == registro["lotes"][area]["sha256"]
    with ZipFile(archivos) as z:
        assert z.namelist() == ["cuadernillo.pdf", "respuestas.html"]
        z.extractall(tmp)
    ctx = browser.new_context(accept_downloads=True, viewport={"width": 390, "height": 844})
    red = []
    errores = []
    ctx.route("http**://**/*", lambda r: (red.append(r.request.url), r.abort()))
    p = ctx.new_page()
    p.on("pageerror", lambda e: errores.append(str(e)))
    path = (tmp/"respuestas.html").as_uri()
    p.goto(path)
    p.locator("#codigo").fill("T01")
    p.locator("#declaracion").fill("Simulación técnica sin valor jurídico.")
    p.locator("#final").click()
    assert "Falta" in p.locator("#alerta").inner_text()
    p.locator('[name="via"]').select_option("dudoso")
    with p.expect_download() as d:
        p.locator("#draft").click()
    draft = tmp/"draft.json"
    d.value.save_as(draft)
    p.reload()
    p.locator("#leer").set_input_files(draft)
    p.wait_for_function("document.querySelector('[name=via]').value==='dudoso'")
    n = p.locator("#indice option").count()
    assert n == (16 if area == "laboral" else 4)
    for i in range(n):
        p.locator("#indice").select_option(index=i)
        assert p.evaluate("document.documentElement.scrollWidth <= innerWidth")
        p.evaluate("""() => document.querySelectorAll('#panel [name]').forEach(x => {
          if (x.tagName==='SELECT') x.selectedIndex = 1;
          else x.value = x.name==='vence' ? 'abierto' : 'Simulación sin valor jurídico';
          x.dispatchEvent(new Event('input'))
        })""")
    p.locator("#indice").select_option(index=0)
    p.locator('[name="vence"]').fill("2026-02-31")
    p.locator("#final").click()
    assert "Falta" in p.locator("#alerta").inner_text()
    p.locator('[name="vence"]').fill("abierto")
    def guardar(id_):
        p.locator("#codigo").fill(id_)
        with p.expect_download() as d:
            p.locator("#final").click()
        archivo = tmp/(id_+".json")
        d.value.save_as(archivo)
        return archivo
    x = guardar("T01")
    p.locator('[name="acto"]').select_option("abierto")
    y = guardar("T02")
    assert not red and not errores, (red, errores)
    ctx.close()
    r = comparar(x,y)
    assert r["total"]-r["acuerdos"] == 1
    for a, b in [(x,x), (x,draft)]:
        try:
            comparar(a,b)
        except ValueError:
            continue
        raise AssertionError("Debe rechazar duplicados o borradores")
    print(area, n, "expedientes,", r["total"], "campos categóricos. Una diferencia simulada detectada.")
    return x


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--channel", default="msedge")
    with sync_playwright() as pw, TemporaryDirectory(dir=BASE.parents[2]/".lake") as d:
        browser = pw.chromium.launch(channel=ap.parse_args().channel, headless=True)
        x,y = [probar(browser, a, Path(d)/a) for a in AREAS]
        browser.close()
        try:
            comparar(x,y)
        except ValueError:
            print("Lotes cruzados rechazados.")
        else:
            raise AssertionError("Debe rechazar lotes cruzados")

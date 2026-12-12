"""Prueba en navegador con los archivos PDF de la demostración y el revisor local.

python scripts/test_importacion_finiquito.py --channel msedge
python scripts/test_importacion_finiquito.py --channel msedge --captura docs/prueba-finiquito-real.png
Requiere Playwright para Python y el navegador indicado.
"""

from argparse import ArgumentParser
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile
import re
import json

from playwright.sync_api import expect, sync_playwright


RAIZ = Path(__file__).resolve().parents[1]
EJEMPLOS = RAIZ / "web" / "ejemplos-pdf"
REVISOR = (RAIZ / "web" / "revisor-finiquito.html").as_uri()
FORMATOS = (
    ("dt-papel", {"sueldo": 180000, "feriado": 60000, "otrosDescuentos": 20000}, 220000),
    ("mi-dt", {"feriado": 165000, "sueldo": 300000, "horasExtra": 30000, "cotizaciones": 45000}, 450000),
    ("coreduc", {"anios": 2700000}, 2700000),
)


def pesos(valor):
    return int(valor.replace("$", "").replace(".", "").replace("\xa0", "").strip())


def leer(pagina, archivo, columna):
    pagina.locator("#pdf-columna").select_option(columna)
    pagina.locator("#pdf-archivo").set_input_files(EJEMPLOS / archivo)
    pagina.locator("#pdf-leer").click()
    try:
        expect(pagina.locator("#pdf-borrador")).to_be_visible(timeout=90000)
    except AssertionError as exc:
        raise AssertionError(f"Lectura de {archivo}: {pagina.locator('#pdf-estado').inner_text()}") from exc
    return pagina.locator("#pdf-lineas .pdf-fila")


def aplicar(pagina):
    pagina.locator("#pdf-aplicar").click()
    expect(pagina.locator("#pdf-borrador")).to_be_hidden(timeout=5000)


def columna_aplicada(pagina, etiqueta):
    valores = {}
    for fila in pagina.locator("#partidas .partida").all():
        valor = fila.get_by_role("textbox", name=etiqueta + " ·", exact=False).input_value()
        if valor.strip():
            clave = fila.get_attribute("id").removeprefix("partida-")
            valores[clave] = pesos(valor)
    return valores


def probar_formato(pagina, formato, conceptos, liquido):
    pagina.goto(REVISOR)
    filas = leer(pagina, formato + ".pdf", "propuesta")
    if formato == "dt-papel":
        # Las cláusulas II y III repiten la misma suma. Usar un solo total.
        reiteracion = filas.filter(has_text="Banco")
        assert reiteracion.count() == 1
        assert pesos(reiteracion.locator(".pdf-monto").input_value()) == liquido
        reiteracion.locator(".pdf-destino").select_option("ignorar")
    aplicar(pagina)
    assert columna_aplicada(pagina, "Propuesta") == conceptos
    assert pesos(pagina.locator("#liquido").input_value()) == liquido
    assert pesos(pagina.locator("#total-neto").inner_text()) == liquido
    assert not columna_aplicada(pagina, "Respaldo")
    print(f"{formato}: {len(conceptos)} partidas y líquido ${liquido:,}.".replace(",", "."), flush=True)
    if formato == "dt-papel":
        probar_edicion(pagina)


def exportar(pagina):
    with pagina.expect_download() as descarga:
        pagina.locator("#guardar-cotejo").click()
    bruto=descarga.value.path().read_text("utf8")
    for texto in [".pdf", "ACCIDENTAL_NAME", "Feriado proporcional", "MMDH", "Pág."]:
        assert texto not in bruto, texto
    return json.loads(bruto)

def probar_edicion(pagina):
    # Ensayo deliberado de edición con el PDF ficticio, separado del caso real.
    filas = leer(pagina, "dt-papel.pdf", "propuesta")
    feriado = filas.filter(has=pagina.locator("small", has_text="Feriado proporcional"))
    assert pesos(feriado.locator(".pdf-monto").input_value()) == 60000
    feriado.locator(".pdf-monto").fill("65.000")
    # Cambiar el rótulo libre sin alterar el destino contable.
    feriado.locator(".pdf-concepto").fill("ACCIDENTAL_NAME")
    # Mientras no se aplica, el resultado anterior debe permanecer intacto.
    assert columna_aplicada(pagina, "Propuesta")["feriado"] == 60000
    aplicar(pagina)
    assert columna_aplicada(pagina, "Propuesta")["feriado"] == 65000
    pagina.locator("#completa").check()
    assert pesos(pagina.locator("#total-neto").inner_text()) == 225000
    expect(pagina.locator("#cuadratura")).to_contain_text("5.000 mayor")
    def fuente(informe):
        return next(p["propuesta"] for p in informe["partidas"] if p["concepto"]=="feriado")
    f=fuente(exportar(pagina))
    assert f["lineas"][0]["corregido"] and "leido" not in f["lineas"][0]
    assert f["aplicado"]==65000 and not f["edicionPosterior"]
    pagina.locator("#partida-feriado").get_by_role("textbox",name=re.compile("Propuesta")).fill("66000")
    pagina.locator("#incluir-lectura").check()
    informe=exportar(pagina)
    assert fuente(informe)["edicionPosterior"] and fuente(informe)["lineas"][0]["leido"]==60000
    assert informe["descuadre"]==6000
    expect(pagina.locator("#incluir-lectura")).not_to_be_checked()
    pagina.locator("#partida-feriado").get_by_role("textbox",name=re.compile("Propuesta")).fill("texto inválido")
    expect(pagina.locator("#guardar-cotejo")).to_be_disabled()
    print("Control de edición: cambiar $60.000 por $65.000 antes de aplicar produce un descuadre de $5.000 en el modelo ficticio.", flush=True)


def probar_caso_real(pagina, captura):
    filas = leer(pagina, "finiquito-real-mmdh.pdf", "propuesta")
    expect(pagina.locator("#pdf-estado")).to_contain_text("OCR local en páginas 1")
    # El escaneo dice 'Total'. Verificar el monto ANTES de confirmar su alcance.
    total = filas.filter(has=pagina.locator("small", has_text=re.compile(r"·\s*Total\b", re.IGNORECASE)))
    assert total.count() == 1
    assert pesos(total.locator(".pdf-monto").input_value()) == 353257
    total.locator(".pdf-destino").select_option("liquido")
    pagina.locator("#pdf-origen").fill("1")
    aplicar(pagina)
    expect(pagina.locator("#via-177")).to_have_value("")
    expect(pagina.locator("#otorgamiento-fuente")).to_have_value("")
    esperados = {"anios": 0, "aviso": 0, "feriado": 353257, "otraIndemnizacion": 0}
    assert columna_aplicada(pagina, "Propuesta") == esperados
    assert pesos(pagina.locator("#liquido").input_value()) == 353257
    assert not columna_aplicada(pagina, "Respaldo")
    leer(pagina, "calculo-real-mmdh.pdf", "respaldo")
    expect(pagina.locator("#pdf-estado")).to_contain_text("Lectura de texto digital")
    pagina.locator("#pdf-origen").fill("1")
    aplicar(pagina)
    assert columna_aplicada(pagina, "Propuesta") == esperados
    assert columna_aplicada(pagina, "Respaldo") == esperados
    pagina.locator("#completa").check()
    expect(pagina.locator("#cuadratura")).to_contain_text("cuadra")
    expect(pagina.locator("#partida-feriado .estado")).to_have_text("Coincide")
    expect(pagina.locator("#cotejo-liquido")).to_contain_text("353.257")
    expect(pagina.locator("#aviso-origen")).to_contain_text("origen compartido")
    informe=exportar(pagina)
    assert informe["origenLiquidos"]=="compartido" and informe["neto"]==353257
    assert len(informe["partidas"])==4 and not informe["lecturaOriginal"]
    for fila in informe["partidas"]:
        assert fila["diferencia"]==0 and fila["origen"]=="compartido"
        assert fila["propuesta"]["fuente"]!=fila["respaldo"]["fuente"]
        assert fila["propuesta"]["lineas"][0]["metodo"]=="ocr"
        assert fila["respaldo"]["lineas"][0]["metodo"]=="texto"
        assert all("leido" not in a for k in ["propuesta","respaldo"] for a in fila[k]["lineas"])
    fuente_vacaciones = pagina.locator("#comparacion-pdf tbody tr").filter(has_text="Feriado pendiente")
    for resumen in fuente_vacaciones.locator("summary").all():
        resumen.click()
    if captura:
        pagina.locator(".resultado").screenshot(path=captura)
    print("Caso real: propuesta y cálculo del empleador leídos de PDF distintos, cuatro partidas cotejadas. Líquido $353.257.", flush=True)


def probar_indemnizaciones(navegador):
    """Carga los módulos ES de la web desde el disco mediante un origen de prueba aislado."""
    origen = "https://ejemplo.invalid/"
    recursos = {"index.html": "text/html", "app.js": "text/javascript",
                "engine/calculadoras.js": "text/javascript", "styles.css": "text/css"}
    pagina = navegador.new_page(locale="es-CL")

    def servir(ruta):
        archivo = ruta.request.url.removeprefix(origen)
        if archivo in recursos:
            ruta.fulfill(path=RAIZ / "web" / archivo, content_type=recursos[archivo] + "; charset=utf-8")
        else:
            ruta.abort()

    pagina.route("**/*", servir)
    pagina.goto(origen + "index.html")
    pagina.locator('[data-tab="finiquito"]').click()
    pagina.locator("#fin-sueldo").fill("60")
    pagina.locator("#fin-anios").fill("5")
    pagina.locator("#fin-meses").fill("0")
    boton = pagina.locator("#form-finiquito button[type=submit]")
    boton.click()
    expect(pagina.locator("#result-summary")).to_contain_text("300.0000 UF")
    pagina.locator("#fin-injustificado").check()
    expect(pagina.locator("#result-summary")).to_be_empty()
    boton.click()
    expect(pagina.locator("#result-summary")).to_contain_text("390.0000 UF")
    pagina.locator("#fin-injustificado").uncheck()
    pagina.locator("#fin-causal").select_option("art159")
    boton.click()
    expect(pagina.locator("#certificado-box")).to_contain_text("Fuera de alcance")
    pagina.close()
    print("Calculadora web: 300 UF base, 390 UF con simulación y rechazo fuera de alcance.", flush=True)


def probar_plazo(pagina, captura):
    pagina.goto(REVISOR + "?ejemplo=plazo#plazo-177")
    informe = pagina.locator("#informe-177")
    expect(informe).to_have_attribute("data-fase", "faltaEvidencia")
    expect(informe).to_contain_text("13/05/2025")
    expect(informe.locator("li")).to_have_count(10)
    if captura:
        pagina.locator("#plazo-177").screenshot(path=captura)
    pagina.locator("#disponibilidad-tipo").select_option("consta")
    pagina.locator("#disponibilidad-fecha").fill("2025-05-13")
    expect(informe).to_contain_text("pendiente de confirmar")
    pagina.locator("#disponibilidad-fuente").fill("Carta de pago, pág. 2")
    expect(informe).to_have_attribute("data-fase", "acreditado")
    pagina.locator("#disponibilidad-tipo").select_option("ausente")
    expect(informe).to_have_attribute("data-fase", "omisionAcreditada")
    pagina.locator("#corte-177").fill("2025-05-13")
    expect(informe).to_have_attribute("data-fase", "pendiente")
    pagina.locator("#via-177").select_option("otra")
    expect(informe).to_contain_text("Fuera del alcance")
    pagina.locator("#via-177").select_option("ordinaria")
    pagina.set_viewport_size({"width": 390, "height": 844})
    assert pagina.locator("#plazo-177").evaluate("(el) => el.scrollWidth <= el.clientWidth")
    pagina.set_viewport_size({"width": 1180, "height": 930})
    print("Art. 177: cuatro estados, alcance, referencia obligatoria y vista móvil.", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--channel", help="Canal de Chromium instalado, por ejemplo msedge o chrome.")
    parser.add_argument("--captura", type=Path, help="Guardar el resultado visible del caso real en PNG.")
    parser.add_argument("--captura-plazo", type=Path)
    parser.add_argument("--paquete", action="store_true", help="Prueba la copia local creada por scripts/preview.py")
    args = parser.parse_args()
    if args.paquete:
        global REVISOR, EJEMPLOS
        with TemporaryDirectory() as tmp:
            with ZipFile(RAIZ / ".lake/preview/finiquito-investigacion.zip") as z:
                z.extractall(tmp)
            REVISOR = (Path(tmp) / "revisor-finiquito.html").as_uri()
            EJEMPLOS = Path(tmp) / "ejemplos-pdf"
            ejecutar(args)
    else:
        ejecutar(args)


def ejecutar(args):
    with sync_playwright() as playwright:
        navegador = playwright.chromium.launch(channel=args.channel)
        pagina = navegador.new_page(locale="es-CL", viewport={"width": 1180, "height": 930}, device_scale_factor=1.2)
        pagina.set_default_timeout(10000)
        # Las acciones de la prueba se deben poder realizar sin servicios externos.
        pagina.route("http://**/*", lambda ruta: ruta.abort())
        pagina.route("https://**/*", lambda ruta: ruta.abort())
        try:
            probar_indemnizaciones(navegador)
            for formato, conceptos, liquido in FORMATOS:
                probar_formato(pagina, formato, conceptos, liquido)
            probar_plazo(pagina, args.captura_plazo)
            probar_caso_real(pagina, args.captura)
        finally:
            navegador.close()


if __name__ == "__main__":
    main()

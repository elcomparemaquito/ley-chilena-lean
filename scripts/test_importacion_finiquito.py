"""Prueba en navegador con los archivos PDF de la demostración y el revisor local.

python scripts/test_importacion_finiquito.py --channel msedge
python scripts/test_importacion_finiquito.py --channel msedge --captura docs/prueba-finiquito-real.png
Requiere Playwright para Python y el navegador indicado.
"""

from argparse import ArgumentParser
from pathlib import Path
import re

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


def probar_edicion(pagina):
    # Ensayo deliberado de edición con el PDF ficticio, separado del caso real.
    filas = leer(pagina, "dt-papel.pdf", "propuesta")
    feriado = filas.filter(has=pagina.locator("small", has_text="Feriado proporcional"))
    assert pesos(feriado.locator(".pdf-monto").input_value()) == 60000
    feriado.locator(".pdf-monto").fill("65.000")
    # Mientras no se aplica, el resultado anterior debe permanecer intacto.
    assert columna_aplicada(pagina, "Propuesta")["feriado"] == 60000
    aplicar(pagina)
    assert columna_aplicada(pagina, "Propuesta")["feriado"] == 65000
    pagina.locator("#completa").check()
    assert pesos(pagina.locator("#total-neto").inner_text()) == 225000
    expect(pagina.locator("#cuadratura")).to_contain_text("5.000 mayor")
    print("Control de edición: cambiar $60.000 por $65.000 antes de aplicar produce un descuadre de $5.000 en el modelo ficticio.", flush=True)


def probar_caso_real(pagina, captura):
    pagina.goto(REVISOR)
    filas = leer(pagina, "finiquito-real-mmdh.pdf", "propuesta")
    expect(pagina.locator("#pdf-estado")).to_contain_text("OCR local en páginas 1")
    # El escaneo dice 'Total'. Verificar el monto ANTES de confirmar su alcance.
    total = filas.filter(has=pagina.locator("small", has_text=re.compile(r"·\s*Total\b", re.IGNORECASE)))
    assert total.count() == 1
    assert pesos(total.locator(".pdf-monto").input_value()) == 353257
    total.locator(".pdf-destino").select_option("liquido")
    aplicar(pagina)
    esperados = {"anios": 0, "aviso": 0, "feriado": 353257, "otraIndemnizacion": 0}
    assert columna_aplicada(pagina, "Propuesta") == esperados
    assert pesos(pagina.locator("#liquido").input_value()) == 353257
    assert not columna_aplicada(pagina, "Respaldo")
    leer(pagina, "calculo-real-mmdh.pdf", "respaldo")
    expect(pagina.locator("#pdf-estado")).to_contain_text("Lectura de texto digital")
    aplicar(pagina)
    assert columna_aplicada(pagina, "Propuesta") == esperados
    assert columna_aplicada(pagina, "Respaldo") == esperados
    pagina.locator("#completa").check()
    expect(pagina.locator("#cuadratura")).to_contain_text("cuadra")
    expect(pagina.locator("#partida-feriado .estado")).to_have_text("Coincide")
    expect(pagina.locator("#cotejo-liquido")).to_contain_text("353.257")
    fuente_vacaciones = pagina.locator("#comparacion-pdf tbody tr").filter(has_text="Feriado pendiente")
    for resumen in fuente_vacaciones.locator("summary").all():
        resumen.click()
    if captura:
        pagina.locator(".resultado").screenshot(path=captura)
    print("Caso real: propuesta y cálculo del empleador leídos de PDF distintos, cuatro partidas cotejadas. Líquido $353.257.", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--channel", help="Canal de Chromium instalado, por ejemplo msedge o chrome.")
    parser.add_argument("--captura", type=Path, help="Guardar el resultado visible del caso real en PNG.")
    args = parser.parse_args()
    with sync_playwright() as playwright:
        navegador = playwright.chromium.launch(channel=args.channel)
        pagina = navegador.new_page(locale="es-CL", viewport={"width": 1180, "height": 930}, device_scale_factor=1.2)
        pagina.set_default_timeout(10000)
        # Las acciones de la prueba se deben poder realizar sin servicios externos.
        pagina.route("http://**/*", lambda ruta: ruta.abort())
        pagina.route("https://**/*", lambda ruta: ruta.abort())
        try:
            for formato, conceptos, liquido in FORMATOS:
                probar_formato(pagina, formato, conceptos, liquido)
            probar_caso_real(pagina, args.captura)
        finally:
            navegador.close()


if __name__ == "__main__":
    main()

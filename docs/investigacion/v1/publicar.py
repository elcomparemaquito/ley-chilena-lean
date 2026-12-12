"""Genera los cuadernillos sin claves, formularios sin red y manuscrito."""
import json
import re
import sys
from hashlib import sha256
from pathlib import Path
from xml.sax.saxutils import escape
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from reportlab.lib.colors import HexColor
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfgen.canvas import Canvas
from reportlab.platypus import Paragraph

BASE = Path(__file__).resolve().parent
OUT = BASE.parents[2] / "output"
PDF = OUT / "pdf"
REV = OUT / "revisores"
for path in [PDF, REV]:
    path.mkdir(parents=True, exist_ok=True)
CASOS = json.loads((BASE / "casos.json").read_text(encoding="utf-8"))
PLANTILLA = (BASE / "formulario.html").read_text(encoding="utf-8")
INK, ACC, PALE, LIGHT = "#132d42", "#006459", "#e9f3f1", "#516476"
W, H = 595, 842


def huella(datos):
    return sha256(datos).hexdigest()


def lote(area):
    data = CASOS[area] + (CASOS["partidas"] if area == "laboral" else [])
    digest = huella((PLANTILLA + json.dumps(data, ensure_ascii=False)).encode())
    return dict(area=area, lote="CL1-" + digest[:12].upper(), casos=data)


def nuevo(path, title):
    c = Canvas(str(path), pagesize=(W, H), invariant=True, pageCompression=1)
    c.setTitle(title)
    c.setAuthor("Ley Chilena en Lean 4")
    return c


def txt(c, x, y, s, sz=10, font="Helvetica", color=INK, right=False):
    c.setFillColor(HexColor(color))
    c.setFont(font, sz)
    (c.drawRightString if right else c.drawString)(x, H-y, s)


def box(c, x, y, w, h, color=PALE):
    c.setFillColor(HexColor(color))
    c.rect(x, H-y-h, w, h, stroke=0, fill=1)


def par(c, y, s, sz=11.4, leading=15, x=48, w=499, font="Helvetica", color=INK):
    st = ParagraphStyle("body", fontName=font, fontSize=sz, leading=leading,
                        textColor=HexColor(color), splitLongWords=False)
    p = Paragraph(s, st)
    _, h = p.wrap(w, 800)
    p.drawOn(c, x, H-y-h)
    return y + h


def pie(c, name, right, page, footer):
    txt(c, 48, 39, name, 9, "Helvetica-Bold", ACC)
    txt(c, 547, 39, right, 9, "Helvetica", LIGHT, True)
    box(c, 48, 51, 499, 1, "#97b5b1")
    box(c, 48, 787, 499, .6, "#b5c7cb")
    txt(c, 48, 807, footer, 9, "Helvetica", LIGHT)
    txt(c, 547, 807, str(page).zfill(2), 10, "Helvetica-Bold", INK, True)


def guia(c, lab):
    txt(c, 48, 98, "Revisión laboral" if lab else "Revisión administrativa", 28, "Times-Bold")
    y = par(c, 116, "Cuadernillo para dictamen individual. " +
            ("12 expedientes sobre plazos y 4 cotejos de montos." if lab else
             "4 expedientes sobre reposición administrativa."), 13, 17)
    resumen = [
        ("01   Encargo", "Emite tu propio juicio sobre cada supuesto. Todos son ficticios, preparados con asistencia de IA. "
         "Algunos se parecen deliberadamente. Trata cada expediente como autónomo. No importes hechos de otro. "
         "Tu participación no supone avalar un producto."),
        ("02   Hechos disponibles", "Usa solo lo incorporado hasta la fecha de corte inclusive, salvo la hora indicada. "
         "Las fechas sin año pertenecen al año del expediente. A, B y C son extractos simulados. Salvo mención en contrario, cada antecedente se conoce el día que indica. "
         "Puedes objetar una inferencia, una premisa o las opciones del formulario."),
        ("03   Pregunta jurídica", ("Examina por separado si hubo otorgamiento y si el dinero estuvo disponible en plazo. "
         "La ruta de estudio es el finiquito presencial ordinario sin cuotas de contratos de más de 30 días. "
         "En los cotejos P es la propuesta y R el respaldo. Calcula el efecto de cada partida sobre el líquido en pesos chilenos.") if lab else
         ("Estudia la oportunidad de una reposición ante el órgano que dictó el acto. Determina si procede calcular el plazo general, "
          "qué hecho lo activa y qué se sabe del ingreso efectivo. No se pide resolver el fondo del recurso ni su admisibilidad completa.")),
        ("04   Criterios para responder", "Sí y no expresan una conclusión sobre el hecho oportuno. Abierto indica que no puedes resolverlo. "
         "Usa fuera si corresponde otra vía y explica cuál. Si dudas de la aplicabilidad, marca dudoso y justifica tu lectura. "
         "Anota la norma, versión, fuente oficial y días contados. Identifica por letra el respaldo y cualquier desacuerdo. Explica qué cambiaría tu conclusión."),
        ("05   Entrega privada", "Descomprime el paquete y abre respuestas.html en un navegador. Escribe el código que te asignó la coordinación. "
         "Puedes guardar y volver a cargar un borrador. Entrega el JSON final por el canal acordado, sin nombres. "
         "No compartas tus resultados con otros revisores ni consultes el sistema evaluado antes del cierre. Declara apoyos y conflictos de interés.")
    ]
    for title, body in resumen:
        y += 23
        txt(c, 48, y, title, 12, "Helvetica-Bold", ACC)
        y = par(c, y+8, body, 11.7, 16.2)
    assert y < 776, y


def ficha(c, y, item, lab):
    id_, *d = item
    monto = len(d) == 2
    box(c, 48, y, 499, 33)
    txt(c, 57, y+22, id_, 15, "Helvetica-Bold", ACC)
    if monto:
        txt(c, 537, y+21, "Cotejo de partidas en CLP", 11, "Helvetica-Bold", right=True)
        end = par(c, y+47, escape(d[0]), 11.4, 15.4)
        end += 15
        for j, row in enumerate([("Concepto", "Propuesta P", "Respaldo R")] + d[1]):
            if not j or j % 2 == 0:
                box(c, 48, end, 499, 24, "#e2eaf0" if not j else "#f2f5f8")
            for x, a, v in zip([55, 410, 539], [False, True, True], row):
                t = f"{v:,}".replace(",", ".") if type(v) is int else (v or "")
                txt(c, x, end+16, t, 10.8, "Helvetica-Bold" if not j else "Helvetica", right=a)
            end += 24
        par(c, end+10, "Informa las diferencias por fila, su efecto en el líquido y los límites de lo que se puede concluir.", 10.2, 13.5, color=LIGHT)
        end += 42
    else:
        txt(c, 126, y+21, d[0], 11, "Helvetica-Bold")
        txt(c, 537, y+21, "Corte   "+d[2], 11, "Helvetica-Bold", right=True)
        end = y+48
        for lab_, v in zip("ABC", d[3:]):
            txt(c, 49, end+11, lab_, 11, "Helvetica-Bold", ACC)
            end = par(c, end, escape(v), 11.7, 16, x=71, w=473) + 12
        par(c, end+1, "Registra tu análisis del plazo y de ambos actos." if lab else "Registra tu análisis del plazo y del ingreso del recurso.", 10, 13, color=LIGHT)
        end += 17
    assert end < y+307, (id_, end-y)
    for line in range(y+322, int(end)+5, -23):
        box(c, 48, line, 499, .45, "#c4d1d7")


def paquete(area):
    material = lote(area)
    lab = area == "laboral"
    inputs = material["casos"]
    pdf = PDF / (area+".pdf")
    c = nuevo(pdf, "Revisión independiente / "+area)
    for i in range(1+len(inputs)//2):
        pie(c, "REVISIÓN INDIVIDUAL   /   "+area.upper(), material["lote"], i+1,
            "Supuestos ficticios para revisión independiente    /    Diciembre de 2026")
        if i == 0:
            guia(c, lab)
        else:
            for j in (0, 1):
                ficha(c, 73+357*j, inputs[(i-1)*2+j], lab)
        c.showPage()
    c.save()
    html = PLANTILLA.replace("__ESTUDIO__", json.dumps(material, ensure_ascii=False).replace("<",r"\u003c"))
    archive = REV / (area+".zip")
    with ZipFile(archive, "w") as z:
        for name, data in [("cuadernillo.pdf",pdf.read_bytes()), ("respuestas.html",html.encode())]:
            info = ZipInfo(name)
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            z.writestr(info, data, compress_type=ZIP_DEFLATED)
    print(area, material["lote"], len(inputs), huella(archive.read_bytes()))


if __name__ == "__main__":
    for a in ["laboral", "administrativo"]:
        paquete(a)
    if "--paper" in sys.argv:
        from manuscrito import generar
        generar()

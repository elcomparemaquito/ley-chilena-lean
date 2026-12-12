"""Render the editable study in paper.md and verify the table against Lean."""
from reportlab.graphics import renderPDF, renderSVG
from reportlab.graphics.shapes import Drawing, Circle, Line, Rect, String
from publicar import BASE, OUT, PDF, INK, ACC, LIGHT, PALE, HexColor, escape, par, pie, box, txt, nuevo, re
from contraste import ejecutar


def timeline():
    fig = Drawing(499, 85)
    fig.add(Rect(0, 0, 499, 85, fillColor=HexColor("#f0f5f7"), strokeColor=None))
    fig.add(Line(63, 46, 436, 46, strokeWidth=1.5, strokeColor=HexColor("#8aa4a7")))
    for i, (day, label, note, color) in enumerate([
            (6, "Notification", "Trigger established", INK),
            (13, "Filed on deadline", "Event date", INK),
            (14, "No receipt yet", "Finding open", "#975308"),
            (16, "Receipt available", "Timely filing shown", ACC)]):
        x = 63+i*124
        fig.add(Circle(x, 46, 4, fillColor=HexColor(color), strokeColor=None))
        for y, s, font, size in [(61, f"{day} March", "Helvetica-Bold", 11),
                                  (27, label, "Helvetica-Bold", 10), (13, note, "Helvetica", 9.5)]:
            fig.add(String(x, y, s, fontName=font, fontSize=size, textAnchor="middle",
                           fillColor=HexColor(color)))
    svg = renderSVG.drawToString(fig)
    if isinstance(svg, bytes):
        svg = svg.decode("utf-8")
    svg = svg.replace("<title>...</title>", "<title>Filing and knowledge in March 2026</title>")
    svg = svg.replace("<desc>...</desc>", "<desc>A filing on the 13th is known on the 16th. The finding on the 14th stays open.</desc>")
    svg = svg.replace("font-family: Helvetica-Bold;", "font-family: Helvetica, Arial, sans-serif; font-weight: bold;")
    svg = svg.replace("font-family: Helvetica;", "font-family: Helvetica, Arial, sans-serif;")
    (BASE/"timeline.svg").write_text(svg, encoding="utf-8", newline="\n")
    return fig


def form(s):
    s = escape(s.replace("≤", "<="))
    s = re.sub(r"\*\*(.*?)\*\*", r"<b>\1</b>", s)
    s = re.sub(r"\*(.*?)\*", r"<i>\1</i>", s)
    return re.sub(r'\[([^\]]+)\]\((https?://[^)]+)\)',
                  r'<link href="\2" color="#006459"><u>\1</u></link>', s)


def tabla(c, y, lines):
    rows = [[col.strip() for col in row.strip("|").split("|")] for row in lines]
    del rows[1]
    title = rows[0][0]
    if title.startswith("First act"):
        out = ejecutar("lake", "env", "lean", "docs/investigacion/v1/Completaciones.lean")
        actual = re.findall(r"^([YN?]{2}) ([YN?]{3})$", out, re.M)
        assert actual == [(r[0]+k, value.replace(" ", "")) for r in rows[1:]
                          for k, value in zip(rows[0][1:], r[1:])]
    widths = {"First act / second act":[175,108,108,108],"Evidence supplied":[178,266,55],
              "Rule":[192,70,62,175],"Confirmed item":[221,139,139],
              "Evidence available on 14 May":[282,217],"Regime":[192,227,80],
              "Local check":[126,123,250]}[title]
    for j, row in enumerate(rows):
        fill = INK if not j else ("#edf3f5" if j%2 else "#f7f9fa")
        box(c, 48, y, 499, 22, fill)
        x = 48
        for i, (val, width) in enumerate(zip(row,widths)):
            right = i > 0 and title in ("Confirmed item","Rule")
            weight = not j or (title.startswith("First act") and not i)
            font = "Helvetica-Bold" if weight else "Helvetica"
            size = 9.55 if title == "Local check" else 10.1
            val = val.replace("≤", "<=")
            assert c.stringWidth(val,font,size) <= width-11, (val,width)
            txt(c, x+(width-7 if right else 7), y+14.9, val, size, font,
                "#ffffff" if not j else INK, right)
            x += width
        y += 22.5
    return y+11


def generar():
    pages = (BASE/"paper.md").read_text(encoding="utf-8").strip().split("\n\n---\n\n")
    assert len(pages) == 9
    c = nuevo(PDF/"Chilean-law-in-Lean.pdf", "What can a legal file establish?")
    for n, page in enumerate(pages, start=1):
        pie(c, "LEY CHILENA EN LEAN 4    /    RESEARCH DRAFT 0.1", "12 DECEMBER 2026", n,
            "What can a legal file establish?     /     Independent legal assessment pending")
        y = 72
        for s in page.strip().split("\n\n"):
            if s.startswith("# "):
                size = 30 if n==1 else 23.6
                y = par(c, y, form(s[2:]), size, size+5, font="Times-Bold")+13
            elif s.startswith("## "):
                y = par(c, y+6, form(s[3:]), 14, 17, font="Helvetica-Bold",color=ACC)+7
            elif s.startswith("|"):
                y = tabla(c,y+1,s.splitlines())
            elif s.startswith("!["):
                renderPDF.draw(timeline(), c, 48, 842-y-85)
                txt(c, 48, y+100, s[2:s.index("]")] + " in 2026. Spacing is schematic.", 9.6, "Helvetica",LIGHT)
                y += 111
            elif n == 9:
                y = par(c, y, form(s), 11.8, 15, font="Times-Roman")+10
            elif n == 1 and s.startswith("**Evidence"):
                y = par(c, y, form(s), 16, 20, font="Times-Roman",color=ACC)+10
            elif n == 1 and s.startswith("*Research"):
                y = par(c, y, form(s), 11.6, 14, font="Times-Roman",color=LIGHT)+9
            else:
                size = 12.8 if n in (1,2) else 12.3
                y = par(c, y, form(s), size, size*1.285, font="Times-Roman")+9
        print("Page", n, "ends at", round(y), "of 787")
        assert y < 787
        c.showPage()
    c.save()


if __name__=="__main__":
    generar()

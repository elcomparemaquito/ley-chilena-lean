"""Typeset the six sections of paper.md. ReportLab 4.4.9 and pypdf."""
from pathlib import Path
import html
import re
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import Paragraph, Table, TableStyle
from pypdf import PdfReader

HERE = Path(__file__).resolve().parent
OUT = HERE.parents[2]/"output/pdf/chilean-law-in-lean-0.2.pdf"
W,H = A4
M = 50
WIDTH = W-2*M
NAVY, GREEN, MUTED = "#112E39","#145F54","#425968"

def paragraph(text, font="Times-Roman", size=11.7, color=NAVY, lead=1.27):
    text = re.sub(r"\[([^\]]+)\]\((https://[^)]+)\)", r'<link color="#145F54" href="\2"><u>\1</u></link>',html.escape(text,quote=False))
    return Paragraph(text,ParagraphStyle("text",fontName=font,fontSize=size,leading=size*lead,textColor=HexColor(color)))

def make_table(lines):
    data = [[paragraph(cell.strip(),"Helvetica-Bold" if n==0 else "Helvetica",9.4,
                       "#ffffff" if n==0 else NAVY) for cell in row.strip("|").split("|")]
            for n,row in enumerate(lines) if n!=1]
    sizes = [0.27,0.23,0.25,0.25] if len(data[0])==4 else [0.33,0.33,0.34]
    return Table(data,colWidths=[x*WIDTH for x in sizes],style=TableStyle([
        ("BACKGROUND",(0,0),(-1,0),HexColor(GREEN)),
        ("ROWBACKGROUNDS",(0,1),(-1,-1),[HexColor("#E7F1EC"),HexColor("#F3F6F4")]),
        ("VALIGN",(0,0),(-1,-1),"MIDDLE"),("TOPPADDING",(0,0),(-1,-1),6),
        ("BOTTOMPADDING",(0,0),(-1,-1),6),("LEFTPADDING",(0,0),(-1,-1),9)]))

def blocks(section, size):
    for t in section.strip().split("\n\n"):
        if t.startswith("# "):
            yield paragraph(t[2:],"Times-Bold",26,lead=1.12),8
        elif t.startswith("## "):
            yield paragraph(t[3:],"Helvetica",14,GREEN),8
        elif t.startswith("### "):
            yield paragraph(t[4:],"Helvetica-Bold",12.4,GREEN),4
        elif t.startswith("|"):
            yield make_table(t.splitlines()),8
        elif t.startswith("["):
            yield paragraph(t,"Helvetica",9.2),4
        elif t.startswith(("Table ","Research manuscript")):
            yield paragraph(t,"Helvetica",9.4,MUTED,1.32),12
        else:
            yield paragraph(t,size=size),10

def timeline(doc, y):
    """Illustrate the first three rows of Table 1, excluding its contrary certificate."""
    if y<154:
        raise ValueError("Missing space for the timeline")
    doc.saveState()
    doc.setStrokeColor(HexColor("#9BB9B0"))
    doc.setLineWidth(1.5)
    doc.line(M+52,y-34,W-M-52,y-34)
    for i,(day,caption) in enumerate([("06 MAR","Notification"),("13 MAR","Act and deadline"),
                                    ("14 MAR","Evidence missing"),("16 MAR","Receipt available")]):
        x=M+52+i*(WIDTH-104)/3
        doc.setFillColor(HexColor("#97521B" if i==2 else GREEN))
        doc.circle(x,y-34,5,stroke=0,fill=1)
        doc.setFont("Helvetica-Bold",10)
        doc.drawCentredString(x,y-20,day)
        doc.setFont("Helvetica",10)
        doc.drawCentredString(x,y-54,caption)
    doc.setFont("Helvetica-Oblique",9.4)
    doc.setFillColor(HexColor(MUTED))
    doc.drawString(M,y-79,"Figure 1. Sequence of events on the ordinary route. Spacing is schematic.")
    doc.restoreState()

def main():
    OUT.parent.mkdir(exist_ok=True,parents=True)
    doc = Canvas(str(OUT),pagesize=A4,invariant=1)
    doc.setTitle("What can a legal file establish? | Research manuscript 0.2")
    doc.setAuthor("Chilean Law in Lean 4 | Authorship pending")
    sections=HERE.joinpath("paper.md").read_text("utf8").split("\n---\n")
    for n,section in enumerate(sections,1):
        doc.setStrokeColor(HexColor("#B6CEC7"))
        doc.setFillColor(HexColor(GREEN))
        doc.setFont("Helvetica-Bold",9.5)
        doc.drawString(M,H-37,"CHILEAN LAW IN LEAN 4")
        doc.setFillColor(HexColor(MUTED))
        doc.setFont("Helvetica",9)
        doc.drawRightString(W-M,H-37,"METHODS    /    12 DEC 2026")
        doc.line(M,H-47,W-M,H-47)
        doc.line(M,47,W-M,47)
        doc.drawString(M,30,"RESEARCH DRAFT   0.2     /     INDEPENDENT REVIEW PENDING")
        doc.drawRightString(W-M,30,f"{n:02}    /    {len(sections):02}")
        for size in (12.3,12,11.7,11.4,11.1,10.8,10.5,10.2):
            layout=list(blocks(section,size))
            heights=[obj.wrap(WIDTH,H)[1] for obj,_ in layout]
            if sum(heights)+sum(gap for _,gap in layout)<=H-124:
                break
        else:
            raise ValueError(f"Page {n} overflows")
        y=H-67
        for (obj,gap),h in zip(layout,heights):
            y-=h
            obj.drawOn(doc,M,y)
            y-=gap
        print(n, size, round(y))
        if n==1:
            timeline(doc,y)
        doc.showPage()
    doc.save()
    pdf=PdfReader(OUT)
    if len(pdf.pages)!=6 or any(len(p.extract_text())<1000 for p in pdf.pages):
        raise ValueError("Check rendered text")
    if len(pdf.pages[-1].get("/Annots",[]))<10:
        raise ValueError("Missing links in bibliography")

if __name__=="__main__":
    main()

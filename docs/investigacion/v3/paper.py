"""Maquetación 0.3. Las funciones de composición y el diagrama se comparten con 0.2."""
from pathlib import Path
import sys
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from pypdf import PdfReader

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from v2.paper import blocks, timeline, WIDTH, W, H, M, GREEN, MUTED
OUT = HERE.parents[2]/"output/pdf/chilean-law-in-lean-0.3.pdf"

def main():
    OUT.parent.mkdir(exist_ok=True,parents=True)
    doc=Canvas(str(OUT),pagesize=A4,invariant=1)
    doc.setTitle("What can a legal file establish? | Research manuscript 0.3")
    doc.setAuthor("Chilean Law in Lean 4 | Authorship pending")
    sections=HERE.joinpath("paper.md").read_text("utf8").split("\n---\n")
    for n,sec in enumerate(sections,1):
        title=sec.splitlines()[0].removeprefix("# ")
        doc.bookmarkPage(str(n))
        doc.addOutlineEntry(title,str(n))
        doc.setStrokeColor(HexColor("#B6CEC7"))
        doc.setFillColor(HexColor(GREEN))
        doc.setFont("Helvetica-Bold",9.5)
        doc.drawString(M,H-37,"CHILEAN LAW IN LEAN 4")
        doc.setFillColor(HexColor(MUTED))
        doc.setFont("Helvetica",9)
        doc.drawRightString(W-M,H-37,"METHODS    /    12 DEC 2026")
        doc.line(M,H-47,W-M,H-47)
        doc.line(M,47,W-M,47)
        doc.drawString(M,30,"RESEARCH DRAFT   0.3     /     INDEPENDENT REVIEW PENDING")
        doc.drawRightString(W-M,30,f"{n:02}    /    {len(sections):02}")
        for size in (12.3,12,11.7,11.4,11.1,10.8,10.5,10.2):
            layout=list(blocks(sec,size))
            heights=[obj.wrap(WIDTH,H)[1] for obj,_ in layout]
            if sum(heights)+sum(gap for _,gap in layout)<=H-128-(100 if n==1 else 0):
                break
        else:
            raise ValueError(f"Page {n} overflows")
        y=H-67
        for (obj,gap),h in zip(layout,heights):
            y-=h
            obj.drawOn(doc,M,y)
            y-=gap
        if n==1:
            timeline(doc,y)
        print(n,size,round(y))
        doc.showPage()
    doc.save()
    pdf=PdfReader(OUT)
    if len(pdf.pages)!=6 or any(len(p.extract_text())<1000 for p in pdf.pages):
        raise ValueError("Check rendered text")
    if len(pdf.pages[-1].get("/Annots",[]))<10 or len(pdf.outline)!=6:
        raise ValueError("Missing bibliography links or bookmarks")

if __name__=="__main__":
    main()

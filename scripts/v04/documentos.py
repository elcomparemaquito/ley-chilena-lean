"""PDF enteramente sintéticos. El valor esperado se fija antes de generar la página."""
from base64 import b64decode, b64encode
from io import BytesIO
from pathlib import Path
import json

from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.utils import ImageReader
from reportlab.lib.colors import HexColor
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parents[2]
FORMATOS = {"lineal":200, "columnas":200, "dosPaginas":200, "vertical":200, "espacios":190, "escaneo":10}
TAMANIO = 440, 505
ROTULOS = {"sueldo":"Remuneración pendiente", "feriado":"Feriado proporcional",
           "horasExtra":"Horas extraordinarias", "otrosDescuentos":"Descuento por anticipo",
           "liquido":"Total líquido a pagar"}


def caso(formato, i):
    k = i + 233*list(FORMATOS).index(formato)
    valores = dict(sueldo=180000+347*k, feriado=60000+109*k, horasExtra=10000+23*k,
                   otrosDescuentos=20000+37*k)
    valores["liquido"] = sum(valores.values())-2*valores["otrosDescuentos"]
    orden = list(valores)[:-1]
    j = i % len(orden)
    return dict(formato=formato, indice=i, valores=valores, orden=orden[j:]+orden[:j]+["liquido"])


def dibujar(x):
    formato, i = x["formato"], x["indice"]
    buffer = BytesIO()
    c = Canvas(buffer,pagesize=TAMANIO,invariant=1)
    c.setTitle("Simulación de finiquito · Solo pruebas")
    c.setAuthor("Ley chilena en Lean 4")
    paginas = [x["orden"][:2],x["orden"][2:]] if formato=="dosPaginas" else [x["orden"]]
    for p, lineas in enumerate(paginas,1):
        def rotulo(x0,y,t,tam=11,fuente="Helvetica",color="#183744",derecha=False):
            c.setFillColor(HexColor(color))
            c.setFont(fuente,tam)
            (c.drawRightString if derecha else c.drawString)(x0,y,t)
        c.setFillColor(HexColor("#143f42"))
        c.rect(0,401,440,104,fill=1,stroke=0)
        rotulo(26,472,"LEY CHILENA EN LEAN 4    /    DATOS FICTICIOS",9,"Helvetica-Bold","#bdeadd")
        rotulo(26,428,"Simulación de finiquito",27,"Times-Roman","#ffffff")
        rotulo(26,374,"DETALLE DE LA PROPUESTA",9,"Helvetica-Bold","#10695a")
        rotulo(412,374,"PESOS CHILENOS",9,"Helvetica-Bold","#10695a",True)
        for pos, key in enumerate(lineas):
            y=334-pos*57
            total=key=="liquido"
            c.setStrokeColor(HexColor("#bbd4cd"))
            c.line(26,y+23,414,y+23)
            moneda = f'{x["valores"][key]:,}'.replace(",",".")
            if formato=="espacios":
                moneda=moneda.replace("."," " if i%2==0 else "   ")
            elif formato=="escaneo" or i%3==0:
                moneda="$ "+moneda
            elif i%3==1:
                moneda="CLP "+moneda
            else:
                moneda="$ "+moneda+".-"
            font="Helvetica-Bold" if total else "Helvetica"
            t=13 if formato=="escaneo" else 11+i%3
            if formato in ("lineal","escaneo"):
                rotulo(26,y,ROTULOS[key]+"   "+moneda,t,font)
            elif formato=="vertical":
                rotulo(26,y,ROTULOS[key],t,font)
                rotulo(26,y-19,moneda,t,font)
            else:
                rotulo(26,y,ROTULOS[key],t,font)
                rotulo(411,y,moneda,t,font,derecha=True)
        rotulo(26,30,"Ejemplo de prueba sin valor legal",10,color="#456269")
        rotulo(414,30,f"Página {p} de {len(paginas)}",10,color="#456269",derecha=True)
        c.showPage()
    c.save()
    return buffer.getvalue()


def escanear(page, pdf, escala):
    # Renderizar y empaquetar únicamente el mapa de bits, sin capa de texto.
    imagen=page.evaluate("""async ([data,scale])=>{
      const bytes=Uint8Array.from(atob(data),c=>c.charCodeAt(0));
      const tarea=PdfFiniquito.getDocument({data:bytes,isEvalSupported:false,useSystemFonts:true});
      try {
        const pdf=await tarea.promise, p=await pdf.getPage(1);
        const viewport=p.getViewport({scale}), canvas=document.createElement('canvas');
        canvas.width=Math.ceil(viewport.width); canvas.height=Math.ceil(viewport.height);
        await p.render({canvasContext:canvas.getContext('2d'),viewport}).promise;
        return canvas.toDataURL('image/png').split(',')[1];
      } finally {await tarea.destroy()}
    }""",[b64encode(pdf).decode(),escala])
    data=BytesIO()
    doc=Canvas(data,pagesize=TAMANIO,invariant=1)
    doc.drawImage(ImageReader(BytesIO(b64decode(imagen))),0,0,*TAMANIO)
    doc.showPage()
    doc.save()
    return data.getvalue()


def resolver(page, archivos):
    return page.evaluate("""async entradas=>{
      const resultados=[];
      for(const base64 of entradas){
        const bytes=Uint8Array.from(atob(base64),c=>c.charCodeAt(0));
        const f=new File([bytes],"ejemplo.pdf",{type:"application/pdf"});
        const {paginas,escaneadas}=await LectorPDF.leer(f);
        const {filas}=ExtractorFiniquito.extraer(paginas);
        resultados.push({filas,paginas:paginas.length,ocr:escaneadas.length});
      }
      return resultados;
    }""", [b64encode(f).decode() for f in archivos])


def calificar(x,r):
    if r["paginas"] != (2 if x["formato"]=="dosPaginas" else 1) or r["ocr"]!=int(x["formato"]=="escaneo"):
        raise ValueError("El documento no recorrió el canal esperado")
    pendientes = dict(x["valores"])
    errores = []
    revisar = 0
    for fila in r["filas"]:
        tipo=fila["tipo"]
        if tipo=="revisar":
            revisar+=1
            continue
        if tipo=="ignorar":
            continue
        clave="liquido" if tipo=="liquido" else fila.get("destino")
        signo="liquido" if clave=="liquido" else "descuento" if clave=="otrosDescuentos" else "haber"
        if clave not in pendientes or tipo!=signo or fila["monto"]!=pendientes[clave]:
            errores.append(dict(clave=clave, tipo=tipo, leido=fila["monto"], esperado=pendientes.get(clave)))
        else:
            del pendientes[clave]
    return dict(exactas=len(x["valores"])-len(pendientes), incorrectas=len(errores), revision=revisar,
                faltantes=max(0,len(pendientes)-revisar-len(errores)), errores=errores)


def evaluar(channel=None, rapido=False, muestras=None):
    resumen = []
    red = []
    with sync_playwright() as api:
        browser=api.chromium.launch(channel=channel)
        page=browser.new_page(offline=True)
        page.on("request",lambda r: red.append(r.url) if r.url.startswith(("http:","https:")) else None)
        page.goto((ROOT/"web/tests/lector-sintetico.html").as_uri())
        for formato, cantidad in FORMATOS.items():
            n=min(3,cantidad) if rapido else cantidad
            m=dict(formato=formato,documentos=n,completos=0,exactas=0,incorrectas=0,
                   revision=0,faltantes=0,primeraDiferencia=None)
            for primero in range(0,n,25):
                xs=[caso(formato,i) for i in range(primero,min(primero+25,n))]
                archivos=[dibujar(x) for x in xs]
                if formato=="escaneo":
                    archivos=[escanear(page,f,1.5+(x["indice"]%3)*0.5) for x,f in zip(xs,archivos,strict=True)]
                if muestras and primero==0:
                    muestras.mkdir(parents=True,exist_ok=True)
                    (muestras/(formato+".pdf")).write_bytes(archivos[0])
                for x,r in zip(xs,resolver(page,archivos),strict=True):
                    med=calificar(x,r)
                    for key in ["exactas","incorrectas","revision","faltantes"]:
                        m[key]+=med[key]
                    if med["exactas"]==5 and not med["incorrectas"] and not med["revision"]:
                        m["completos"]+=1
                    elif not m["primeraDiferencia"]:
                        m["primeraDiferencia"]=dict(indice=x["indice"],comparacion=med)
            resumen.append(m)
            print(formato, n, "PDF ·",m["exactas"],"correctas ·",m["incorrectas"],"incorrectas ·",m["revision"],"pendientes",flush=True)
        browser.close()
    if red:
        raise RuntimeError("El lector intentó acceder a la red")
    return resumen


if __name__=="__main__":
    import argparse
    p=argparse.ArgumentParser()
    p.add_argument("--channel")
    p.add_argument("--rapido",action="store_true")
    args=p.parse_args()
    res=evaluar(args.channel,args.rapido,ROOT/"output/pdf/pruebas-0.4")
    out=ROOT/"output/edicion-0.4"
    out.mkdir(parents=True,exist_ok=True)
    nombre="muestra-pdf.json" if args.rapido else "pdf.json"
    (out/nombre).write_bytes((json.dumps(res,ensure_ascii=False,indent=2)+"\n").encode())
    print("Detalle en",nombre)

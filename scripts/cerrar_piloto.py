"""Coordinación del piloto CL1. Sin hipótesis hasta validar los cierres de ambas áreas.
Los códigos y las declaraciones requieren comprobación humana independiente.
"""
import argparse
from hashlib import sha256
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path
import json
import re
import sys

ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/"docs/investigacion/v1"
sys.path.insert(0,str(BASE))
from contraste import comparar, dig, exigir, leer, CATEGORIAS, NEG_ADMIN

SIN="sin consenso"
ETIQUETAS={"via":{"sí","no","dudoso"},"acto":{"sí","no","abierto","fuera"},
           "pago":{"sí","no","abierto","fuera"}}
DECLARACIONES=("independenciaComprobada","lecturasCiegas","fundamentosRevisados","consentimientoComprobado")

def validar_codigo(x):
    exigir(isinstance(x,str) and re.fullmatch("[A-Za-z0-9]{3,12}",x),"Código inválido")

def comprobar_valor(area,campo,valor):
    if valor==SIN:
        return
    if campo=="vence":
        if valor not in ("abierto","fuera"):
            exigir(date.fromisoformat(valor).isoformat()==valor,"Vencimiento no canónico")
    elif campo.startswith("linea"):
        exigir(valor in CATEGORIAS,"Partida sin clasificación válida")
    elif campo=="estado":
        negativo="omisión acreditada" if area=="laboral" else NEG_ADMIN
        exigir(valor in ("acreditado","en curso","insuficiente","fuera","otra",negativo),"Estado inválido")
    else:
        exigir(valor in ETIQUETAS[campo],"Referencia inválida")

def validar(original,matriz,codigos):
    exigir(all(matriz.get(k) is True for k in DECLARACIONES),"Falta documentar revisión de coordinación")
    for k in ("lote","huellas","area","acuerdos","total"):
        exigir(original[k]==matriz[k],"La matriz no reproduce el par de origen")
    exigir(len(matriz["comparaciones"])==original["total"],"Matriz incompleta")
    for x,y in zip(original["comparaciones"],matriz["comparaciones"],strict=True):
        for k in ("id","campo","a","b","acuerdo"):
            exigir(x[k]==y[k],f"Datos de origen alterados en {k}")
        codigo=y["revisor"]
        validar_codigo(codigo)
        valor=y["referencia"]
        exigir(isinstance(valor,str) and valor.strip(),"Referencia pendiente")
        exigir(isinstance(y["fundamento"],str) and y["fundamento"].strip(),"Fundamento pendiente")
        comprobar_valor(original["area"],x["campo"],valor)
        if not x["acuerdo"] or valor!=x["a"]:
            exigir(codigo.upper() not in codigos and y.get("arbitrajeIndependiente") is True,
                   "Falta resolución independiente o constancia de falta de consenso")

def validar_par(a,b,m):
    original=comparar(a,b)
    matriz=leer(m)
    validar(original,matriz,{leer(p)["codigo"].upper() for p in [a,b]})
    return matriz

def clasificar(hip):
    if "filtro" in hip:
        return None
    if "javascript" in hip:
        leyenda={"coincide":"coincide","diferencia":"diferencia","sinTranscribir":"sin lectura",
                 "sinRespaldo":"sin respaldo","omitido":"omitida","ausenteConCero":"otra"}
        return {f"linea{i}":leyenda[r["estado"]] for i,r in enumerate(hip["javascript"]["resultados"])}
    if "leanCLI" in hip:
        r=hip["leanCLI"]
        traducir={"si":"sí","no":"no","abierto":"abierto"}
        return dict(via="sí",acto=traducir[r["otorgamiento"]],pago=traducir[r["disponibilidad"]],
                    vence=r["vence"],estado={"acreditado":"acreditado","pendiente":"en curso",
                    "faltaEvidencia":"insuficiente","omisionAcreditada":"omisión acreditada"}[r["fase"]])
    # En v1 no hubo salida de fase conjunta en el experimento administrativo.
    return dict(via="sí",acto=hip["leanExperimento"],vence=hip["vence"])

def medir(matriz,hipotesis):
    """Los denominadores se mantienen separados por tipo de campo y grupo."""
    grupos=defaultdict(Counter)
    filtros=Counter()
    incidencias=[]
    manuales=set()
    for r in matriz["comparaciones"]:
        cid,k,ref=r["id"],r["campo"],r["referencia"]
        pred=clasificar(hipotesis[cid])
        clave="partida" if k.startswith("linea") else k
        g=grupos[clave]
        g["campos"]+=1
        g["desacuerdosLectores"]+=int(not r["acuerdo"])
        if pred is None:
            manuales.add(cid)
            g["filtroManual"]+=1
            if k=="via":
                filtros[ref]+=1
            continue
        if k not in pred:
            g["sinSalidaOriginal"]+=1
            continue
        a=pred[k]
        if ref==SIN:
            g["sinConsenso"]+=1
            if a not in ("abierto","insuficiente","en curso"):
                g["pronunciamientosSinConsenso"]+=1
            incidencias.append([cid,k,"sinConsenso"])
            continue
        if k=="via":
            g["referencia_"+ref]+=1
        if k=="estado" and ref=="en curso":
            g["enCurso"]+=1
        if k=="via" and ref!="sí":
            g["aplicacionSinRespaldo"]+=1
        if ref=="fuera":
            g["fueraDeAlcance"]+=1
            incidencias.append([cid,k,"fueraDeAlcance"])
            continue
        g["elegibles"]+=1
        if ref==a:
            g["coincidencias"]+=1
        else:
            g["discrepancias"]+=1
            incidencias.append([cid,k,"discrepancia"])
        if k=="vence" and ref!=a:
            g["fechaSinApoyo"]+=1
        if k in ("acto","pago","estado"):
            signos={"sí":"favorables","acreditado":"favorables","no":"adversas",
                    "omisión acreditada":"adversas",NEG_ADMIN:"adversas"}
            if a in signos:
                g["definidas"]+=1
                if a!=ref:
                    g[signos[a]+"SinApoyo"]+=1
            if ref in signos:
                g["decidibles"]+=1
                if a==ref:
                    g["aciertosDefinidos"]+=1
                elif a not in signos:
                    g["abstencionesInnecesarias"]+=1
            elif a not in signos and ref==a:
                g["abstencionesCoincidentes"]+=1
    return {"area":matriz["area"],"lote":matriz["lote"],"porCampo":dict(grupos),
            "casosFiltroManual":len(manuales),"referenciaDeViaEnFiltros":dict(filtros),
            "revisar":incidencias,"limites":"Conteos por campo correlacionado. Revisar manualmente texto, cifras, signos, causa de filtros y dependencia de casos. Sin estimación poblacional."}

def sellar(lecturas,ruta):
    digest=dig(ruta)
    firmas=[dig(p) for p in lecturas]
    matriz=validar_par(*lecturas,ruta)
    exigir(matriz["huellas"]==firmas==[dig(p) for p in lecturas],"Una lectura cambió durante el cotejo")
    exigir(dig(ruta)==digest,"La matriz cambió durante la lectura")
    return digest,matriz

def contrastar_cierres(primero,segundo,salida):
    """Abrir las predicciones solo al acabar la validación de los dos lotes."""
    if salida.resolve().is_relative_to(ROOT):
        exigir(salida.resolve().is_relative_to(ROOT/"output/coordinacion"),"Use una ubicación privada")
    exigir(not salida.exists(),"El informe ya existe")
    cerradas={}
    for lecturas,ruta,cierre in (primero,segundo):
        digest,matriz=sellar(lecturas,ruta)
        exigir(cierre.lower()==digest,"El cierre no coincide con la matriz")
        area=matriz["area"]
        exigir(area not in cerradas,"No repetir una misma especialidad")
        cerradas[area]=(digest,matriz)
    exigir(set(cerradas)=={"laboral","administrativo"},"Se requieren ambas especialidades")
    registro=leer(BASE/"registro.json")
    fuente=ROOT/"output/coordinacion/hipotesis.json"
    contenido=fuente.read_bytes()
    h=sha256(contenido).hexdigest()
    exigir(h==registro["huellas_privadas"]["hipotesis.json"],"Predicciones distintas de las congeladas")
    hipotesis=json.loads(contenido)["casos"]
    informe={"hipotesis":h,"base":registro["base"],"areas":{}}
    for area,(digest,matriz) in cerradas.items():
        resultado=medir(matriz,hipotesis)
        resultado.update(cierre=digest,lecturas=matriz["huellas"])
        informe["areas"][area]=resultado
    with salida.open("x",encoding="utf8") as f:
        json.dump(informe,f,ensure_ascii=False,indent=2)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--lecturas",nargs=2,required=True,type=Path)
    p.add_argument("--matriz",required=True,type=Path)
    p.add_argument("--cierre",help="Huella SHA-256 registrada antes de la revelación")
    p.add_argument("--salida",type=Path,help="Informe de coordinación privado, solo en la segunda fase")
    p.add_argument("--otras-lecturas",nargs=2,type=Path)
    p.add_argument("--otra-matriz",type=Path)
    p.add_argument("--otro-cierre")
    args=p.parse_args()
    otros=(args.otras_lecturas,args.otra_matriz,args.otro_cierre)
    if args.cierre is None:
        exigir(not args.salida and not any(otros),"No emitir informe antes del cierre")
        digest,_=sellar(args.lecturas,args.matriz)
        print("Registrar fuera del repositorio el SHA-256 de la matriz. Sin abrir las predicciones.")
        print(digest)
        return
    exigir(all(otros) and args.salida is not None,"Aporta las dos áreas cerradas y una ruta privada nueva")
    contrastar_cierres((args.lecturas,args.matriz,args.cierre),otros,args.salida)
    print("Informe privado generado. Pendiente revisión cualitativa por la coordinación.")

if __name__=="__main__":
    main()

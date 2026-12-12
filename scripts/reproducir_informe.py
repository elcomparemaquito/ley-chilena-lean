"""Cliente de ejemplo para reproducir el hallazgo de un informe local 0.3.1.
No autentica documentos, prosa, clasificación jurídica ni integridad del equipo.
"""
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[1]
CLI=ROOT/".lake/build/bin/leychilena"
INICIO="docs/investigacion/v3_1/Inicio.lean"
SNAP=ROOT/"docs/investigacion/v3_1/fuentes.json"
TRAZAS={"ADM-59","LAB-177","LAB-168","CON-21","TAX-123"}

def exigir(condicion):
    if not condicion:
        raise ValueError("Hallazgo inconsistente o edición no compatible")

def unico(pares):
    r=dict(pares)
    exigir(len(r)==len(pares))
    return r

def canon(x):
    return json.dumps(x,sort_keys=True,allow_nan=False,separators=(",",":"))

def leer(path):
    exigir(path.stat().st_size<=2_000_000)
    return json.loads(path.read_text("utf8"),object_pairs_hook=unico)

def ejecutar(args,casos):
    p=subprocess.run(args,cwd=ROOT,encoding="utf8",capture_output=True,timeout=120,check=True,
                     input="".join(canon(x)+"\n" for x in casos))
    return [json.loads(line) for line in p.stdout.splitlines()]

def natural(n,maximo=9007199254740991):
    exigir(type(n) is int and 0<=n<=maximo)
    return n

def cotejo(h):
    completa=h["transcripcionCompleta"]
    exigir(h["unidad"]=="CLP" and type(completa) is bool and type(h["origenComun"]) is bool)
    nombres=[("Remuneración pendiente","haber"),("Feriado proporcional","haber"),("Descuento","descuento")]
    filas=h["resultados"]
    controles=[]
    haberes=descuentos=0
    for (nombre,tipo),row in zip(nombres,filas,strict=True):
        exigir((row["nombre"],row["tipo"])==(nombre,tipo))
        a,b=row["ofertado"],row["referencia"]
        for n in (a,b):
            if n is not None:
                natural(n)
        if tipo=="haber":
            haberes=natural(haberes+(a or 0))
        else:
            descuentos=natural(descuentos+(a or 0))
        controles.append(dict(oferta=a,referencia=b,descuento=tipo=="descuento",completa=completa))
    deltas=ejecutar([CLI,"cotejo"],controles)
    for row,f,d in zip(filas,controles,deltas,strict=True):
        exigir(d is None or type(d) is int)
        a,b=f["oferta"],f["referencia"]
        if a is None and not completa:
            estado="sinTranscribir"
        elif b is None:
            estado="sinRespaldo"
        elif a is None:
            estado="omitido" if b else "ausenteConCero"
        else:
            estado="diferencia" if d else "coincide"
        exigir(canon(d)==canon(row["diferencia"]) and estado==row["estado"])
    neto=haberes-descuentos
    liq=h["liquidoDeclarado"]
    if liq is not None:
        natural(liq)
    delta=neto-liq if completa and liq is not None else None
    if delta is not None:
        natural(abs(delta))
    for k,n in dict(haberes=haberes,descuentos=descuentos,neto=neto,descuadre=delta).items():
        exigir(canon(h[k])==canon(n))

def reproducir(informes):
    by_mode={"ADM-1":[], "CL-1":[]}
    meta=SNAP.read_bytes().replace(b"\r\n",b"\n")
    sello=sha256(meta).hexdigest()
    snap=json.loads(meta)
    perfiles=ROOT/"docs/preguntas/registro.json"
    fichas=json.loads(perfiles.read_bytes())
    exigir(sha256(perfiles.read_bytes().replace(b"\r\n",b"\n")).hexdigest()==snap["registro"])
    for k,v in {**snap["extension"],**snap["nucleo"]}.items():
        exigir(sha256((ROOT/k).read_bytes().replace(b"\r\n",b"\n")).hexdigest()==v)
    preguntas=[]
    for r in informes:
        h=r["hallazgo"]
        q=h["pregunta"]
        ed=r["edicion"]
        exigir(ed["version"]==snap["version"] and ed["fuentes"]==sello)
        exigir(ed["fecha"]==snap["fecha"] and ed["calendario"]==snap["calendario"])
        exigir(q not in ed["retiradas"] and q in fichas)
        exigir(canon(ed["preguntas"][q])==canon({**fichas[q],"articulos":snap["articulos"][q]}))
        exigir(r["validacionJuridica"]=="pendiente" and r["motor"]=="JavaScript" and h["formato"]=="CL-1")
        exigir(("controlInicio" in r)==(q=="ADM-59"))
        if q=="LAB-AMT":
            cotejo(h)
        elif q=="TAX-52":
            n=natural(h["miliUTA"],999999999)
            [lean]=ejecutar([CLI,"escala52","--mili-uta",str(n)],[])
            esperado=dict(formato="CL-1",pregunta=q,miliUTA=n,anioTributario=2026,unidad="10^-7 UTA",
                impuesto=lean["impuesto"],tramos=lean["tramos"],tasaDiezmilesimos=lean["tasa"])
            exigir(canon(esperado)==canon(h))
        elif q=="ADM-59":
            ctrl=r["controlInicio"]
            entrada=dict(formato=ctrl["formato"],procedimiento=ctrl["procedimiento"],
                         notificacion=ctrl["notificacion"],caso=dict(h,inicio=""))
            by_mode["ADM-1"].append((entrada,dict(controlInicio=ctrl,hallazgo=h)))
        elif q in TRAZAS:
            by_mode["CL-1"].append((h,h))
        else:
            raise ValueError("Pregunta desconocida")
        preguntas.append(q)
    for modo,pares in by_mode.items():
        if not pares:
            continue
        cmd=["lake","env","lean","--run",INICIO] if modo=="ADM-1" else [CLI,"expediente"]
        resultados=ejecutar(cmd,[x for x,_ in pares])
        for y,(_,esperado) in zip(resultados,pares,strict=True):
            exigir(canon(y)==canon(esperado))
    return preguntas

def main():
    if len(sys.argv)<2:
        raise SystemExit("Indica uno o más JSON descargados del laboratorio 0.3.1")
    try:
        preguntas=reproducir([leer(Path(x)) for x in sys.argv[1:]])
    except (OSError,ValueError,AttributeError,KeyError,TypeError,RecursionError,subprocess.SubprocessError):
        raise SystemExit("No se reprodujo el hallazgo. Revisa el archivo, la edición y la compilación local.")
    print(f"Reproducidos {len(preguntas)} informes · "+", ".join(sorted(set(preguntas))))
    print("Lean contrasta los resultados formales. Python coteja los totales y etiquetas de LAB-AMT.")
    print("No verifica el relato, las fuentes originales ni la interpretación jurídica.")

if __name__=="__main__":
    main()

"""Conectar explícitamente ambas hipótesis monetarias a sus lecturas sin adjudicar."""
from itertools import product
import json
from test_expediente import CLI, JS, MARCH, R, run
from test_catala import CASES, ROOT

BASE=dict(sueldoCentUF=12000,anios=14,meses=0,diasAdicionales=False,sinAviso=True)
EXP=dict(MARCH,pregunta="LAB-168",supuestos=BASE,corte="2026-12-01")
FALLO=dict(R,acto="fallo",tipo="acoge",fecha="2026-11-02",conocido="2026-11-04")
OTRO=dict(FALLO,tipo="rechaza",fuente=2,origen=2)

def controles():
    for acoge,rechaza in product([None,True,False],repeat=2):
        for corte in ["2026-11-03","2026-11-04"]:
            ds=[dict(r,confirmado=v) for r,v in [(FALLO,acoge),(OTRO,rechaza)] if v is not None]
            esperado="insuficiente"
            if corte=="2026-11-04":
                esperado="conflicto" if acoge and rechaza else "acreditado" if acoge else "excluido" if rechaza else "insuficiente"
            yield dict(EXP,corte=corte,antecedentes=ds),esperado
    for clave,valor in [("sueldoCentUF",0),("meses",12),("anios",100)]:
        yield dict(EXP,supuestos={**BASE,clave:valor}),"supuestos"
    yield dict(EXP,supuestos=None),"supuestos"
    yield dict(EXP,via="incierta"),"viaIncierta"
    yield dict(EXP,via="excluida"),"fuera"
    yield dict(EXP,antecedentes=[dict(FALLO,fecha="2026-03-01")]),"cronologia"
    yield dict(EXP,antecedentes=[dict(FALLO,tipo="ausente")]),"acto"
    yield dict(EXP,antecedentes=[dict(FALLO,pagina=0)]),"referencia"
    yield dict(EXP,antecedentes=[dict(FALLO,conocido="2026-11-01")]),"cronologia"
    yield dict(EXP,antecedentes=[{"conocido":"2026-12-02"}]),"insuficiente"
    for s,a,m,d,j,esperado in CASES:
        yield dict(EXP,supuestos=dict(BASE,sueldoCentUF=s,anios=a,meses=m,diasAdicionales=d)),"insuficiente"
    for s,a,m,d,aviso in product([1,6001,8999,9000,9001],[0,1,10,11,14],[0,6,7],[False,True],[False,True]):
        yield dict(EXP,supuestos=dict(sueldoCentUF=s,anios=a,meses=m,diasAdicionales=d,sinAviso=aviso)),"insuficiente"

def test():
    registros=list(controles())
    xs=[x for x,_ in registros]
    lean=run([CLI,"expediente"],"".join(json.dumps(x)+"\n" for x in xs))
    js=run(["node","-e",JS],json.dumps(xs))
    for (x,status),l,j in zip(registros,lean,js,strict=True):
        if l!=j or l.get("estado",l.get("error"))!=status:
            raise ValueError((x,l,j,status))
        if status in ["acreditado","excluido","insuficiente","conflicto"]:
            s=x["supuestos"]
            anos=s["anios"]
            if anos and (s["meses"]>6 or (s["meses"]==6 and s["diasAdicionales"])):
                anos+=1
            sueldo=min(9000,s["sueldoCentUF"])
            servicio=sueldo*min(11,anos)
            base=(servicio+sueldo*int(s["sinAviso"]))*100
            esperado=dict(base=base,simulacion=base+servicio*30,diferencia=servicio*30,unidad="0.0001 UF")
            if l["escenarios"]!=esperado or l["vence"] or l["cantidad"]:
                raise ValueError((l,esperado))
        elif l.get("escenarios") is not None:
            raise ValueError(l)
    comparacion=json.loads((ROOT/"docs/investigacion/v2/comparacion.json").read_text("utf8"))
    for s,a,m,d,j,total in CASES:
        contexto=dict(BASE,sueldoCentUF=s,anios=a,meses=m,diasAdicionales=d)
        h=next(h for h in lean if h.get("supuestos")==contexto)
        cat=next(r for r in comparacion["art161"] if r["entrada"]==[s,a,m,d,j])
        if h["escenarios"]["simulacion" if j else "base"]!=cat["subtotal"] or cat["subtotal"]!=total:
            raise ValueError((h,cat))
    print(f"LAB-168 · {len(xs)} expedientes. Seis cálculos vinculados a la comparación Catala.")

if __name__=="__main__":
    test()

"""Pruebas adversas de historia, corte y privacidad del contrato CL-1."""
import itertools
import json
from test_expediente import CLI, JS, L, MARCH, R, NEG, run

def dia(i):
    return f"2026-03-{i:02d}"

def ensayos():
    # Cambiar solo un extremo, la confirmación o el orden de inserción.
    for corte in [11,13,16]:
        fechas=range(9,corte+1)
        for a,b,ac,bc,orden in itertools.product(fechas,fechas,[True,False],[True,False],[0,1]):
            registros=[dict(R,fecha=dia(a),conocido=dia(corte),confirmado=ac),
                       dict(NEG,fecha=dia(b),conocido=dia(corte),confirmado=bc)]
            if orden:
                registros.reverse()
            # Referencia por conjuntos de días, independiente de la implementación.
            presencia={a} if ac else set()
            ausencia=set(range(6,b+1)) if bc else set()
            plazo=set(range(6,14))
            if presencia & ausencia:
                estado="conflicto"
            elif presencia & plazo:
                estado="acreditado"
            elif corte>13 and plazo <= ausencia:
                estado="excluido"
            else:
                estado="pendiente" if corte<=13 else "insuficiente"
            yield dict(MARCH,corte=dia(corte),antecedentes=registros),estado
    yield dict(L,antecedentes=[dict(R,acto="otorgamiento"),
          dict(NEG,acto="disponibilidad",fecha=dia(19),conocido=dia(20))]),"excluido"
    yield dict(MARCH,via="incierta",inicio="ACCIDENTAL_NAME"),"fecha"
    yield dict(MARCH,pregunta="CON-21",compra="ACCIDENTAL_NAME",inicio=""),"fecha"
    yield dict(MARCH,antecedentes=[{"conocido":dia(12)}]),"estructura"
    yield dict(MARCH,antecedentes=[dict(R,conocido="2026-02-29")]),"fecha"
    yield dict(MARCH,antecedentes=[dict(R,confirmado=False)]),"insuficiente"

def verificar():
    casos=list(ensayos())
    originales=[x for x,_ in casos]
    futuro={"conocido":"2026-12-14","privado":"ACCIDENTAL_NAME"}
    entradas=originales+[dict(x,antecedentes=[futuro]+x["antecedentes"]) for x in originales]
    lean=run([CLI,"expediente"],"".join(json.dumps(x)+"\n" for x in entradas))
    js=run(["node","-e",JS],json.dumps(entradas))
    for i,(x,l,j) in enumerate(zip(entradas,lean,js,strict=True)):
        k=i%len(casos)
        if (l != j or lean[k] != l or l.get("error",l.get("estado"))!=casos[k][1]
                or "ACCIDENTAL_NAME" in str(l) or len(l.get("aportes",[]))!=len(l.get("antecedentes",[]))):
            raise ValueError((i,x,l,j,casos[k][1]))
    print(f"{len(casos)} controles de contradicción, separación de actos y privacidad. "
          f"{len(entradas)} expedientes comparados, incluyendo incorporación futura incompleta.")

if __name__=="__main__":
    verificar()

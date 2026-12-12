"""Validación de la puerta de inicio ADM-1 y del hallazgo CL-1 completo."""
from datetime import date, timedelta
from pathlib import Path
import json
import subprocess
from tempfile import TemporaryDirectory
from test_expediente import ROOT, MARCH, R, NEG, run

LEAN = "docs/investigacion/v3_1/Inicio.lean"
JS = """
const {resolver}=require('./web/engine/inicio.js');
for (const x of JSON.parse(require("fs").readFileSync(0,"utf8"))) console.log(JSON.stringify(resolver(x)));
"""
E=dict(tipo="eficaz",fecha="2026-03-06",conocido="2026-03-06",fuente=9,pagina=1,origen=9)
CASO=dict(MARCH,inicio="",antecedentes=[R])
BASE=dict(formato="ADM-1",procedimiento="2026-03-02",notificacion=E,caso=CASO)

def control(cond, obj):
    if not cond:
        raise ValueError(obj)

def comprobar_pruebas():
    ficha=json.loads((ROOT/"docs/preguntas/registro.json").read_text("utf8"))["ADM-59"]["controlInicio"]
    control(ficha["archivo"] == LEAN, ficha)
    nombres=ficha["teoremas"]
    control(nombres==["anterior_iff","reforma_iff","sin_procedimiento","fecha_impresa","futuro","exige_respaldo"],nombres)
    with TemporaryDirectory(dir=ROOT/".lake") as d:
        prueba=Path(d)/"Control.lean"
        codigo=(ROOT/LEAN).read_text("utf8")+"\n"
        for name in nombres:
            codigo+="#print axioms InicioAdministrativo."+name+"\n"
        prueba.write_text(codigo,encoding="utf8")
        p=subprocess.run(["lake","env","lean",prueba],cwd=ROOT,check=True,capture_output=True,encoding="utf8")
        for n in nombres:
            [line]=[s for s in p.stdout.splitlines() if s.startswith("'InicioAdministrativo."+n+"'")]
            if "does not depend on any axioms" not in line:
                ax=line.split("depends on axioms: [")[1].rstrip("]").split(", ")
                control(set(ax)<={"propext","Quot.sound","Classical.choice"},line)

def entradas():
    yield BASE,"acreditado","2026-03-13"
    yield dict(BASE,procedimiento=""),"faltaInicio",""
    yield dict(BASE,notificacion=None),"faltaInicio",""
    yield dict(BASE,notificacion=dict(E,conocido="2026-03-17")),"faltaInicio",""
    yield dict(BASE,notificacion=dict(conocido="2026-03-17",fuente="secreto")),"faltaInicio",""
    yield dict(BASE,notificacion=dict(E,conocido="2026-03-16")),"acreditado","2026-03-13"
    yield dict(BASE,caso=dict(CASO,antecedentes=[R,NEG])),"conflicto","2026-03-13"
    yield dict(BASE,notificacion=dict(E,tipo="pendiente")),"faltaInicio",""
    yield dict(BASE,notificacion=dict(E,tipo="impreso")),"faltaInicio",""
    yield dict(BASE,caso=dict(CASO,via="art124")),"preferirEspecial",""
    yield dict(BASE,caso=dict(CASO,via="incierta"),notificacion=None),"viaIncierta",""
    yield dict(BASE,caso=dict(CASO,via="excluida")),"fuera",""
    yield dict(BASE,caso=dict(CASO,corte="2026-12-13")),"sinVersion",""
    yield dict(BASE,caso=dict(CASO,antecedentes=[dict(conocido="2026-12-21")])),"insuficiente","2026-03-13"
    yield dict(BASE,procedimiento="2026-03-07"),"cronologia",None
    yield dict(BASE,procedimiento="2026-04-01"),"cronologia",None
    yield dict(BASE,procedimiento="2026-02-29"),"fecha",None
    yield dict(BASE,notificacion=dict(E,tipo="notificado")),"tipo",None
    yield dict(BASE,notificacion=dict(E,fuente=10000)),"referencia",None
    yield dict(BASE,notificacion=dict(E,pagina=0)),"referencia",None
    yield dict(BASE,notificacion=dict(E,origen=2.5)),"estructura",None
    yield dict(BASE,notificacion=dict(E,conocido="2026-03-01")),"cronologia",None
    yield dict(BASE,notificacion=dict(E,conocido="2026-02-29")),"fecha",None
    yield dict(BASE,caso=dict(CASO,inicio="2026-03-06")),"adaptador",None
    yield dict(BASE,caso=dict(CASO,pregunta="LAB-177")),"adaptador",None
    # El mismo acto puede corresponder a dos procedimientos separados por un día.
    for dia in range(-30,6):
        inicio=(date(2026,7,1)+timedelta(days=dia)).isoformat()
        for tipo in ["eficaz","pendiente","impreso"]:
            for conocido in ["2026-07-06","2026-07-14","2026-07-15"]:
                a=dict(E,fecha="2026-07-06",conocido=conocido,tipo=tipo,privado="secreto")
                ingreso=dict(R,fecha="2026-07-13",conocido="2026-07-14")
                x=dict(BASE,procedimiento=inicio,notificacion=a,
                       caso=dict(CASO,corte="2026-07-14",antecedentes=[ingreso]))
                if tipo=="eficaz" and conocido<="2026-07-14":
                    yield x,"acreditado","2026-07-13"
                else:
                    yield x,"faltaInicio",""

def contrastar(xs):
    lean=run(["lake","env","lean","--run",LEAN],"".join(json.dumps(x)+"\n" for x in xs))
    js=run(["node","-e",JS],json.dumps(xs))
    for x,l,j in zip(xs,lean,js,strict=True):
        control(l==j and "secreto" not in json.dumps(l),(x,l,j))
    return lean

def main():
    comprobar_pruebas()
    pruebas=list(entradas())
    salidas=contrastar([x for x,_,_ in pruebas])
    for (x,estado,vence),r in zip(pruebas,salidas,strict=True):
        if vence is None:
            control(r=={"error":estado},(x,r))
            continue
        h=r["hallazgo"]
        ctrl=r["controlInicio"]
        control(h["estado"]==estado and h["vence"]==vence,(x,r))
        p=x["procedimiento"]
        esperado=("incierto" if not p else "anterior" if date.fromisoformat(p)<=date(2026,6,30) else "reformado")
        control(ctrl["regimen"]==esperado,(x,r))
        if estado=="faltaInicio":
            control(h["inicio"]=="" and h["antecedentes"]==[],(x,r))
        if x["notificacion"] and x["notificacion"]["conocido"]>x["caso"]["corte"]:
            control(ctrl["notificacion"] is None,(x,r))
    control(salidas[2]==salidas[3]==salidas[4],"Una fila futura cambió el informe")
    print(f"ADM-1 · {len(pruebas)} casos cotejados de extremo a extremo. Seis teoremas del anexo auditados.")

if __name__=="__main__":
    main()

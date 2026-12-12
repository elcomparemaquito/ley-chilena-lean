"""Cambios de una regla por vez sobre copias temporales. Solo cuenta una diferencia ejecutada."""
from fractions import Fraction
from itertools import product, combinations
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"scripts"))
import test_expediente as cl
import test_premisa168 as fallo
import test_catala as ct


def reemplazar(texto, antes, despues):
    if texto.count(antes)!=1 or antes==despues:
        raise ValueError(("Sitio de mutación no único", antes))
    return texto.replace(antes,despues)


def registro(motor, regla, antes, despues, entrada, esperado, observado):
    return dict(motor=motor,regla=regla,antes=antes,despues=despues,
                detectada=esperado!=observado,entrada=entrada,original=esperado,modificada=observado)


def lean(tmp):
    fuente=(ROOT/"LeyChilena/Kernel/Evidencia.lean").read_text("utf8")
    cambios=[
        ("evaluar","dia ≤ vence","dia < vence"),
        ("evaluar","dia ≤ corte then si","dia < corte then si"),
        ("evaluar","vence < corte","vence ≤ corte"),
        ("evaluar","vence ≤ dia","vence < dia"),
        ("evaluar","dia ≤ corte then no","dia < corte then no"),
        ("evaluar","desconocida => abierto","desconocida => no"),
        ("evaluar","then si else abierto","then si else no"),
        ("leer","dia ≤ d.conocido","dia < d.conocido"),
        ("leer","d.conocido ≤ corte","d.conocido < corte"),
        ("leer","d.conocido ≤ corte","True"),
        ("ambos","| _, no => no","| _, no => abierto"),
        ("ambos","si, si => si","si, si => abierto"),
        ("ambos","_, _ => abierto","_, _ => si"),
        ("contradice","t ≤ u","t < u"),
        ("contradice","t ≤ u","t ≥ u"),
        ("visible","t ≤ d.conocido","t < d.conocido"),
        ("visible","d.conocido ≤ c","d.conocido < c"),
        ("estado","then .conflicto","then .acreditado"),
        ("estado","else .insuficiente","else .excluido"),
        ("estado","then .excluido","then .insuficiente"),
    ]
    evidencia=[".desconocida"]+[f"(.{f} {i})" for i in [1,2,3] for f in ["consta","sinActoHasta"]]
    datos=[f"⟨{d}, {i}⟩" for d in evidencia for i in [1,2,3]]
    v=[".abierto",".si",".no"]
    pruebas=dict(evaluar=[f"2 {c} {d}" for d in evidencia for c in [1,2,3]],
                 leer=[f"2 {c} {d}" for d in datos for c in [1,2,3]],
                 ambos=[" ".join(ab) for ab in product(v,repeat=2)],
                 contradice=[" ".join(ab) for ab in product(evidencia,repeat=2)],
                 visible=[f"{c} {d}" for d in datos for c in [1,2,3]],
                 estado=["[]","[.si]","[.no]","[.si,.no]"])
    lineas=["import Lean.Data.Json","import LeyChilena.Kernel.Evidencia","open LeyChilena.Kernel.PruebaTemporal","open Valor",
            "set_option maxRecDepth 8000","set_option maxHeartbeats 2000000"]
    for i,(nombre,a,b) in enumerate(cambios):
        original="def "+nombre+" "+fuente.split("\ndef "+nombre+" ",1)[1].split("\n\n",1)[0]
        mutado=reemplazar(original,a,b).replace("def "+nombre+" ",f"def m{i} ",1)
        lineas.append(mutado)
        # Se evalúan las dos funciones sobre el mismo dominio. Las advertencias
        # de compilación no cuentan como resultado.
        pares=[f"(reprStr ({nombre} {args}),reprStr (m{i} {args}))" for args in pruebas[nombre]]
        lineas.append(f'#eval IO.println ("prueba{i} " ++ (Lean.toJson [{",".join(pares)}]).compress)')
    archivo=tmp/"Cambios.lean"
    archivo.write_text("\n".join(lineas)+"\n",encoding="utf8")
    p=subprocess.run(["lake","env","lean",archivo],cwd=ROOT,capture_output=True,encoding="utf8",timeout=180)
    if p.returncode:
        raise ValueError((p.stdout+p.stderr)[:1500])
    for i,(nombre,a,b) in enumerate(cambios):
        [xs]=[json.loads(s.split(" ",1)[1]) for s in p.stdout.splitlines() if s.startswith(f"prueba{i} ")]
        indice=next((j for j,(u,w) in enumerate(xs) if u!=w),0)
        yield registro("Lean",nombre,a,b,pruebas[nombre][indice],*xs[indice])


def primera_diferencia(a,b,ruta=""):
    if isinstance(a,dict) and isinstance(b,dict):
        for k in sorted(a.keys()|b.keys()):
            if a.get(k)!=b.get(k):
                return primera_diferencia(a.get(k),b.get(k),ruta+"."+k)
    return {ruta:a},{ruta:b}


def javascript(tmp):
    cambios=[
        ('d.getUTCDay() === 0','d.getUTCDay() === 8'),
        ('pregunta !== "LAB-177"','pregunta === "LAB-177"'),
        ('feriados.has(dia)','false'),
        ('cuenta < n','cuenta <= n'),
        ('d.getUTCDate()+1','d.getUTCDate()+2'),
        ('Math.min(ultimo.getUTCDate(), d.getUTCDate())','1'),
        ('d.getUTCMonth() + n + 1','d.getUTCMonth() + n'),
        ('compra < "2022-03-24"','compra <= "2022-03-24"'),
        ('? 3 : 6','? 6 : 3'),
        ('tax ? 30','tax ? 29'),
        ('tax ? 30','tax ? 31'),
        ('"LAB-177" ? 10','"LAB-177" ? 9'),
        ('"LAB-177" ? 10','"LAB-177" ? 11'),
        ('? 10 : 5','? 10 : 4'),
        ('? 10 : 5','? 10 : 6'),
        ('corte > "2026-12-12"','corte >= "2026-12-12"'),
        ('inicio < "2026-01-01"','inicio <= "2026-01-01"'),
        ('if (!inicio)','if (inicio)'),
        ('if (con && !compra)','if (con && compra)'),
        ('if (compra > inicio)','if (false)'),
        ('if (via === "incierta")','if (false)'),
        ('if (via === "excluida")','if (false)'),
        ('via === "art124" && pregunta === "ADM-59"','false'),
        ('if (dia < inicio || dia > conocido)','if (dia < inicio)'),
        ('if (dia < inicio || dia > conocido)','if (dia > conocido)'),
        ('i<1||i>9999','i<0||i>9999'),
        ('r.conocido > corte','r.conocido >= corte'),
        ('primera <= ultima','primera < ultima'),
        ('primera <= ultima','false'),
        ('primera <= h.vence','primera < h.vence'),
        ('ultima >= h.vence','ultima > h.vence'),
        ('corte > h.vence','corte >= h.vence'),
        ('corte <= h.vence ?','corte < h.vence ?'),
        ('r.acto===acto && r.confirmado','r.acto===acto'),
        ('r.acto===acto && r.confirmado','r.confirmado'),
        ('estados.includes("conflicto")','false'),
        ('s.meses>11','s.meses>10'),
        ('s.anios>99','s.anios>98'),
        ('r.confirmado?r.tipo:"sinConfirmar"','r.tipo'),
        ('a&&b?"conflicto"','a&&b?"acreditado"'),
    ]
    src=ROOT/"web/engine"
    texto=(src/"expediente.js").read_text("utf8")
    for f in ["recargo168.js","feriados177.js"]:
        (tmp/f).write_bytes((src/f).read_bytes())
    xs=[x for x,_,_ in cl.casos()]+[x for x,_ in fallo.controles()]
    xs += [dict(fallo.EXP,supuestos=dict(fallo.BASE,anios=99)),
           dict(cl.MARCH,antecedentes=[dict(cl.R,fecha="2026-03-17")]),
           dict(cl.MARCH,antecedentes=[dict(cl.R,fecha="2026-03-01")]),
           dict(cl.L,antecedentes=[dict(cl.R,acto="disponibilidad")])]
    # El orden da preferencia al menor número de respaldos y luego al JSON más corto.
    todas={}
    for x in xs:
        for n in range(len(x["antecedentes"])+1):
            for sub in combinations(x["antecedentes"],n):
                y=dict(x,antecedentes=list(sub))
                todas[json.dumps(y,sort_keys=True)]=y
    xs=sorted(todas.values(),key=lambda x:(len(x["antecedentes"]),len(json.dumps(x))))
    for i,codigo in enumerate([texto]+[reemplazar(texto,a,b) for a,b in cambios]):
        (tmp/f"c{i}.js").write_text(codigo,encoding="utf8")
    js="""
const xs=JSON.parse(require('node:fs').readFileSync(0,'utf8'));
const resolver=i=>require(process.argv[1]+'/c'+i+'.js').revisar;
const base=xs.map(resolver(0));
console.log(JSON.stringify(base));
for(let i=1;i<=Number(process.argv[2]);i++){
  const f=resolver(i);
  const j=xs.findIndex((x,k)=>JSON.stringify(f(x))!==JSON.stringify(base[k]));
  console.log(JSON.stringify(j<0?null:[j,f(xs[j])]));
}"""
    base,*mutados=cl.run(["node","-e",js,str(tmp),str(len(cambios))],json.dumps(xs))
    referencia=cl.run([cl.CLI,"expediente"],"".join(json.dumps(x)+"\n" for x in xs))
    if referencia!=base:
        raise ValueError("El original de JavaScript ya discrepa con Lean")
    for (a,b),r in zip(cambios,mutados,strict=True):
        if r is None:
            yield registro("JavaScript","expediente",a,b,None,None,None)
        else:
            i,y=r
            yield registro("JavaScript",xs[i]["pregunta"],a,b,xs[i],*primera_diferencia(base[i],y))


def cambios_catala():
    # 13 fórmulas de aportes de tramo, tanto dentro como por encima del tramo.
    fuente=(ROOT/ct.TAX).read_text("utf8")
    filas=[s.strip() for s in fuente.splitlines() if "consequence equals (" in s and ") * " in s and s.endswith("%")]
    tramos=[13500,30000,50000,70000,90000,120000,310000]
    for i,s in enumerate(filas[:13]):
        if "contribuyente.renta_imponible_uta" not in s and i%2!=1:
            raise ValueError(s)
        # El menor punto de la cuadrícula de milésimas donde opera cada rama.
        prueba=tramos[(i+1)//2]+1
        for tasa in ["0%","1%"]:
            yield ct.TAX,s,s.rsplit(" ",1)[0]+" "+tasa,prueba
    for tramo,tasa in zip(tramos,["4","8","13.5","23","30.4","35","40"],strict=True):
        s="consequence equals "+tasa+"%"
        yield ct.TAX,s,"consequence equals 0%",tramo+1
    for a,b,idx in [
        ("consequence equals 90.0","consequence equals 91.0",0),
        ("consequence equals 11","consequence equals 12",0),
        ("trabajador.meses_fraccion > 6","trabajador.meses_fraccion >= 6",2),
        ("and trabajador.dias_adicionales","and false",3),
        ("consequence equals sueldo_base_uf","consequence equals 0.0",0),
        ("consequence equals 30%","consequence equals 31%",1),
        ("trabajador.simular_art168 and trabajador.causal = Art161Necesidades","trabajador.causal = Art161Necesidades",0)]:
        yield ct.LAB,a,b,idx


def catala(tmp,cat):
    if ct.run(cat,"--version")!="1.3.2":
        raise ValueError("Se requiere Catala 1.3.2")
    for ruta,a,b,n in cambios_catala():
        src=(ROOT/ruta).read_text("utf8")
        # Cambiar una sola línea de código, nunca el párrafo de contexto.
        match=[j for j,s in enumerate(src.splitlines()) if a in s and
               (not a.startswith("consequence") or s.strip()==a)]
        if ruta==ct.TAX:
            match=[j for j in match if j<200]
        if len(match)!=1:
            raise ValueError((a,match))
        lineas=src.splitlines()
        lineas[match[0]]=reemplazar(lineas[match[0]],a,b)
        variante=tmp/Path(ruta).name
        variante.write_text("\n".join(lineas)+"\n",encoding="utf8")
        if ruta==ct.TAX:
            scope="ImpuestoGlobalComplementario"
            datos={"contribuyente":{"renta_imponible_uta":n/1000,"valor_uta_clp":ct.UTA,
                   "es_autoridad_art52_bis":False,"renta_funcion_publica_uta":0,"otras_rentas_uta":0}}
            claves=["impuesto_uta","tasa_marginal"]
            entrada={"miliUTA":n}
        else:
            scope="CalculoFiniquito"
            s,y,m,d,j,_=ct.CASES[n]
            datos={"trabajador":{"sueldo_mensual_uf":s/100,"valor_uf_clp":38000,"anios_completos":y,
                   "meses_fraccion":m,"dias_adicionales":d,"simular_art168":j,"causal":"Art161Necesidades",
                   "con_tope_11_anios":True,"sin_aviso_previo":True}}
            claves=["subtotal_indemnizaciones_uf","anios_computables","recargo_art168_uf"]
            entrada=datos["trabajador"]
        def correr(path):
            r=json.loads(ct.run(cat,"interpret",path,"--no-stdlib","--color=never","-F","json",
                                 "-s",scope,"--input",json.dumps(datos)))
            return {k:str(Fraction(str(r[k]))) for k in claves}
        antes,despues=correr(ruta),correr(variante)
        if ruta==ct.TAX:
            lean=json.loads(ct.run(cl.CLI,"escala52","--mili-uta",n))
            if Fraction(antes["impuesto_uta"])*10**7!=lean["impuesto"] or Fraction(antes["tasa_marginal"])*10000!=lean["tasa"]:
                raise ValueError("La tabla de referencia no coincide")
        elif Fraction(antes[claves[0]])*10000!=ct.CASES[n][-1]:
            raise ValueError("El subtotal base no coincide")
        yield registro("Catala",scope,a,b,entrada,antes,despues)


def evaluar(cat):
    with TemporaryDirectory(dir=ROOT/".lake") as d:
        tmp=Path(d)
        salida=[]
        for nombre,grupo,n in [("Lean",lean(tmp),20),("JavaScript",javascript(tmp),40),("Catala",catala(tmp,cat),40)]:
            xs=list(grupo)
            if len(xs)!=n:
                raise ValueError(nombre)
            print(nombre,sum(x["detectada"] for x in xs),"/",len(xs),flush=True)
            salida.extend(xs)
        return salida


if __name__=="__main__":
    xs=evaluar(ct.LOCAL if len(sys.argv)==1 else sys.argv[1])
    for x in xs:
        if not x["detectada"]:
            print("Sobrevive",x["antes"],x["despues"])

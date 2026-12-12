"""Verificar los resultados publicados contra la ejecución actual de los programas."""
from pathlib import Path
import json
import re
import subprocess
import tempfile
from test_expediente import ROOT, CLI, MARCH, R, NEG, run

def exigir(condicion, detalle):
    if not condicion:
        raise ValueError(detalle)

def fila(valores):
    return "| "+" | ".join(map(str,valores))+" |"

def verificar(log):
    texto=(ROOT/"docs/investigacion/v3/paper.md").read_text("utf8")
    filas=[s for s in texto.splitlines() if s.startswith("| ")]
    verificadas=[]
    def comprobar(*columnas):
        f=fila(columnas)
        exigir(filas.count(f)==1,"Fila ausente o duplicada "+f)
        verificadas.append(f)
    # Tabla 1. Misma historia en tres cortes, luego un antecedente contradictorio.
    fechas=[13,14,16,16]
    entradas=[dict(MARCH,corte=f"2026-03-{d}",antecedentes=[R,NEG] if i==3 else [R]) for i,d in enumerate(fechas)]
    hallazgos=run([CLI,"expediente"],"".join(json.dumps(x)+"\n" for x in entradas))
    frases={"pendiente":"The last day is still open","insuficiente":"Evidence is insufficient",
            "acreditado":"Timely receipt established","conflicto":"Conflict requires review"}
    registros=["No receipt","Receipt dated 13 March","Receipt and contrary certificate"]
    for dia,h in zip(fechas,hallazgos,strict=True):
        exigir(h["vence"]=="2026-03-13",h)
        comprobar(f"{dia} March",registros[len(h["antecedentes"])],frases[h["estado"]])
    # Tabla 2. Leer las nueve conjunciones de la definición formal actual.
    with tempfile.TemporaryDirectory(dir=ROOT/".lake") as tmp:
        archivo=Path(tmp)/"Tabla.lean"
        archivo.write_text("""import LeyChilena.Kernel.Evidencia
open LeyChilena.Kernel.PruebaTemporal
def letra : Valor → String
  | .si => "Y"
  | .no => "N"
  | .abierto => "U"
#eval do
  let vs : List Valor := [.si, .no, .abierto]
  for a in vs do
    IO.println (String.join (letra a :: vs.map (fun b => letra (ambos a b))))
""",encoding="utf8")
        result=subprocess.check_output(["lake","env","lean",archivo],cwd=ROOT,encoding="utf8")
        lineas=result.strip().splitlines()
        exigir(len(lineas)==3,lineas)
        for linea in lineas:
            comprobar(*linea)
    # Tabla 3. Usar solo registros de las pruebas ejecutadas en este proceso.
    def cifras(patron):
        m=re.search(patron,log)
        exigir(m,"Resultado sin reproducir "+patron)
        return tuple(map(int,m.groups()))
    n,explicitos=cifras(r"CL-1 · (\d+) pares, .*? (\d+) controles explícitos")
    prev,neg=cifras(r"Art. 177: (\d+) escenarios y (\d+) rechazos")
    monto,=cifras(r"LAB-AMT · (\d+) diferencias")
    pares,=cifras(r"(\d+) controles de contradicción")
    fallo,=cifras(r"LAB-168 · (\d+) expedientes")
    teoremas,fuera=cifras(r"Theorem declarations: (\d+)\. Outside policy: (\d+)")
    decl,otras=cifras(r"Declarations: (\d+)\. Outside policy: (\d+)")
    mutaciones=len(re.findall(r"^Rejected:",log,re.MULTILINE))
    comprobar("CL-1 deadlines",f"{n} pairs matched","test_expediente.py")
    comprobar("Previous labour interface",f"{prev} cases and {neg} rejections","test_plazo177.py")
    comprobar("Signed line differences",f"{monto} combinations matched","test_cotejo.py")
    comprobar("Conflicts, privacy and cutoff",f"{pares} pairs matched","test_evidencia.py")
    comprobar("Judicial premise and amounts",f"{fallo} case files matched","test_premisa168.py")
    comprobar("Deliberate rule changes",f"{mutaciones} detected out of {mutaciones}","probes.py")
    comprobar("Compiled theorem declarations",f"{fuera} outside policy in {teoremas:,}","Audit.lean")
    exigir(f"{explicitos} explicit controls and {n-explicitos} calendar variations" in texto,"Controles declarados")
    exigir(f"{decl:,} declarations, {otras} outside" in texto,"Política de confianza")
    # Tabla 4. Informe JSON calculado por el intérprete sobre los dos escenarios.
    comparacion=json.loads((ROOT/".lake/comparacion.json").read_text(encoding="utf8"))
    for j,nombre in enumerate(["Ordinary base calculation","Explicit Article 168 simulation"]):
        [r]=[v for v in comparacion["art161"] if v["entrada"]==[12000,14,0,False,bool(j)]]
        exigir(r["recargo"]%10000==r["subtotal"]%10000==0,"UF no enteras")
        comprobar(nombre,f'{r["recargo"]//10000:,} UF',f'{r["subtotal"]//10000:,} UF')
    exigir(len(verificadas)==16,"Cantidad de filas verificables")
    print("Artículo 0.3 · 16 filas de las cuatro tablas de resultados reproducidas.")

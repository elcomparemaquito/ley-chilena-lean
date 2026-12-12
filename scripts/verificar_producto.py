"""Verificación local de la edición de investigación. No descarga herramientas ni publica."""
from pathlib import Path
import argparse
import os
import subprocess
import sys
from verificar_articulo import verificar

ROOT = Path(__file__).resolve().parents[1]

resultados=[]

def paso(*args):
    print("+", *args, flush=True)
    p=subprocess.run(args,cwd=ROOT,env={**os.environ,"PYTHONUTF8":"1"},stdout=subprocess.PIPE,
                     stderr=subprocess.STDOUT,encoding="utf8",errors="replace")
    print(p.stdout,end="",flush=True)
    p.check_returncode()
    resultados.append(p.stdout)

def py(file, *args):
    paso(sys.executable,"-X","utf8",file,*args)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--completo", action="store_true",help="Pruebas del repositorio completo, fuera del ZIP de métodos")
    p.add_argument("--catala",type=Path)
    p.add_argument("--interfaz",action="store_true")
    p.add_argument("--channel")
    a=p.parse_args()
    paso("lake","build","leychilena")
    paso("lake","env","lean","docs/austria/Audit.lean")
    py("docs/austria/probes.py")
    py("scripts/test_expediente.py")
    py("scripts/test_cotejo.py")
    py("scripts/test_evidencia.py")
    py("scripts/test_premisa168.py")
    py("scripts/test_registro.py")
    py("scripts/test_inicio.py")
    py("scripts/test_plazo177.py")
    cat = ["--catala",str(a.catala.resolve())] if a.catala else []
    py("scripts/test_catala.py",*cat,"--informe",".lake/comparacion.json")
    if (ROOT/".lake/comparacion.json").read_bytes() != (ROOT/"docs/investigacion/v2/comparacion.json").read_bytes().replace(b"\r\n",b"\n"):
        raise SystemExit("El registro de comparación cambió")
    verificar("\n".join(resultados))
    if a.completo:
        for file in ["ImputacionAFC","Plazo177"]:
            paso("lake","env","lean",f"docs/austria/{file}.lean")
        py("docs/investigacion/v1/verificar.py")
        py("scripts/test_fuentes.py")
        py("scripts/audit_drift.py","--ci")
        paso("lake","exe","leychilena","auditar","--json")
        py("scripts/test_cli_plazos.py")
        paso(sys.executable,"-m","unittest","discover","-s","mcp/tests")
        paso("node","web/tests/test_web_engine.mjs")
        paso("node","--test","web/tests/test_revisor_finiquito.mjs","web/tests/test_extraer_finiquito.mjs")
        py("scripts/test_differential.py")
        py("scripts/compile_catala_web.py")
        paso("lake","exe","leychilena","auditar-boletin","--demo","--json")
        paso("lake","exe","leychilena","auditar-boletin","--corregido","--json")
        py("scripts/parse_boletin.py","--input","data/ejemplos_boletines/boletin_prueba.json","--json")
        py("scripts/radar_diario_oficial.py","--offline-test")
        paso("lake","--file","lakefile.sharded.toml","build","LeyChilena_Shard_000")
        py("scripts/run_blind_benchmark.py","--validate-schema")
        py("scripts/run_blind_benchmark.py")
    if a.interfaz:
        channel=["--channel",a.channel] if a.channel else []
        py("scripts/test_estudio.py", *channel)

if __name__=="__main__":
    main()

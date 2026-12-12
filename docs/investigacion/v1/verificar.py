"""Verificación de fuentes, paquetes y dos experimentos del estudio local."""
import argparse
from hashlib import sha256
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from contraste import ARCHIVOS, BASE, ROOT, leer, dig, ejecutar, exigir, predicciones, escribir


def verificar(privado=False):
    registro = leer(BASE / "registro.json")
    for name, esperado in registro["huellas_fuentes_lf"].items():
        datos = (BASE/name).read_bytes().replace(b"\r\n", b"\n")
        exigir(sha256(datos).hexdigest() == esperado, name+" cambió")
    for area, spec in registro["lotes"].items():
        p = ARCHIVOS/"revisores"/(area+".zip")
        exigir(dig(p) == spec["sha256"], area+" cambió el ZIP")
        with ZipFile(p) as z:
            exigir(z.namelist() == ["cuadernillo.pdf", "respuestas.html"], "Archivos inesperados")
            exigir(z.read("cuadernillo.pdf") == (ARCHIVOS/"pdf"/(area+".pdf")).read_bytes(), area)
            exigir(spec["lote"].encode() in z.read("respuestas.html"), "Código de lote erróneo")
    for mod in ["Completaciones", "Transferencia"]:
        log = ejecutar("lake", "env", "lean", str(BASE/(mod+".lean")))
        exigir("sorry" not in log and "error:" not in log, log)
        print(log)
    with TemporaryDirectory(dir=ROOT/".lake") as tmp:
        archivo = Path(tmp)/"Mutacion.lean"
        original = (BASE/"Transferencia.lean").read_text(encoding="utf-8")
        filtro = "if corte < d.conocido then true else"
        exigir(original.count(filtro) == 1, "Revisar mutación")
        archivo.write_text(original.replace(filtro, ""), encoding="utf-8")
        mut = subprocess.run(["lake","env","lean",str(archivo)], cwd=ROOT, encoding="utf-8",
                             capture_output=True)
        exigir(mut.returncode != 0 and all(s in mut.stdout for s in
               ("did not evaluate to", "20260305", "20260316", "unsolved goals")), mut.stdout)
        print("Se detectó el fallo de cronología al retirar el filtro de conocimiento.")
        if privado:
            for name, esperado in registro["huellas_privadas"].items():
                exigir(dig(ARCHIVOS/"coordinacion"/name) == esperado, name+" cambió")
            check = Path(tmp)/"replay.json"
            escribir(check, predicciones(ARCHIVOS/"coordinacion"/"codificacion.json"))
            exigir(dig(check) == registro["huellas_privadas"]["hipotesis.json"], "Salidas distintas")
            print("Hipótesis reproducidas desde las entradas privadas.")
    print("Fuentes, experimentos y lotes verificados.")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--privado", action="store_true")
    verificar(ap.parse_args().privado)

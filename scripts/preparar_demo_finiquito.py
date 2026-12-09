"""Empaqueta los mismos PDF públicos en un script clásico para el modo file://."""
import base64
import json
from pathlib import Path

carpeta = Path(__file__).resolve().parents[1] / "web" / "ejemplos-pdf"
nombres = ("finiquito-real-mmdh.pdf", "calculo-real-mmdh.pdf")
archivos = {n: base64.b64encode((carpeta / n).read_bytes()).decode("ascii") for n in nombres}
with (carpeta / "caso-local.js").open("w", encoding="utf-8", newline="\n") as salida:
    salida.write("// Generado por scripts/preparar_demo_finiquito.py con los dos PDF de esta carpeta.\n")
    salida.write("const CasoFiniquitoLocal = " + json.dumps(archivos) + ";\n")

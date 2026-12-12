"""Genera borradores locales para el piloto congelado. No adjunta ni transmite datos."""
from pathlib import Path
from hashlib import sha256
import json

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/"output/coordinacion/borradores"
REG=json.loads((ROOT/"docs/investigacion/v1/registro.json").read_text("utf8"))

def preparar():
    OUT.mkdir(parents=True,exist_ok=True)
    for area,especialidad,tiempo,plazas in [
         ("laboral","derecho laboral","4 a 8",["L01","L02"]),
         ("administrativo","derecho administrativo","1 a 3",["A01","A02"])]:
        lote=REG["lotes"][area]
        if sha256((ROOT/"output/revisores"/(area+".zip")).read_bytes()).hexdigest()!=lote["sha256"]:
            raise ValueError("Paquete alterado")
        for codigo in plazas:
            carta=f"""Invitación a una revisión independiente de {especialidad} en Chile

Hola,

Queremos invitarte a evaluar {lote['n']} ejercicios ficticios de {especialidad}. Buscamos tu criterio individual sobre los hechos disponibles, las fuentes aplicables y el alcance de cada conclusión. Puedes cuestionar las premisas. El estudio no pide que avales el software. Estimamos una dedicación de {tiempo} horas.

Antes de compartir el material necesitamos saber si participaste en el proyecto o viste sus casos, artículo, demostraciones o resultados. Indica cualquier vínculo o conflicto relevante. Evita consultar el repositorio y comentar los ejercicios con otras personas revisoras hasta que cerremos las respuestas independientes.

Si te interesa participar, acordaremos el calendario, las condiciones, el tratamiento de tus respuestas y un canal privado de devolución. Te facilitaremos un cuadernillo y un formulario local para completar bajo el código {codigo}. Podrás consultar fuentes oficiales y declarar el apoyo recibido. No incluyas expedientes reales ni datos personales en la ficha.

Gracias por considerar la invitación.
"""
            archivo=OUT/(codigo+".txt")
            if not archivo.exists():
                with archivo.open("x",encoding="utf8") as f:
                    f.write(carta)
    print("Cuatro plazas propuestas. Borradores locales sin adjuntos, destinatarios ni envíos.")

if __name__=="__main__":
    preparar()

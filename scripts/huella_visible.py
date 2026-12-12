"""Comparar una transcripción de la vista pública de Ley Chile con la lectura registrada.
No escribe ni reenvía el texto aportado. Los hashes son de texto visible, no de HTML ni XML.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
REGISTRO = ROOT/"docs/preguntas/lecturas-bcn.json"

def transcripcion(key, text):
    text=" ".join(unicodedata.normalize("NFC", text).split())
    if key=="1170464/quinto transitorio":
        # La vista incluye la comilla y el punto que cierran la ley, fuera del artículo.
        text=re.sub(r'\.[”"]\.$',".",text)
    return {"sha256":sha256(text.encode("utf8")).hexdigest(),"caracteres":len(text)}

def comparar(key, text):
    saved=json.loads(REGISTRO.read_text(encoding="utf8"))["lecturas"][key]
    if transcripcion(key,text)!=saved:
        raise ValueError("Diferencia de texto. Revisar versión, delimitación y posibles enmiendas.")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("articulo",choices=list(json.loads(REGISTRO.read_text(encoding="utf8"))["lecturas"]))
    parser.add_argument("--archivo", type=Path, help="UTF-8. Sin archivo lee la entrada estándar.")
    args=parser.parse_args()
    comparar(args.articulo,args.archivo.read_text(encoding="utf-8-sig") if args.archivo else sys.stdin.read())
    print(args.articulo, "coincide con el texto visible registrado. Vigencia histórica pendiente.")

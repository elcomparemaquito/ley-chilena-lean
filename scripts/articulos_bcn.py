"""Números compuestos e identidad de artículos del catálogo BCN."""
import hashlib
import re

ORDINAL = r"(?:bis|ter|qu[aá]ter|quinquies|sexies|septies|octies|nonies|decies)"
# Una letra aislada (Ñ incluida) o doble con guion. No capturar el inicio de
# una oración que sigue al número, por ejemplo «Art. 1. El ...».
ART_NUM_FROM_TEXT_RE = re.compile(
    rf"^(?:Art[íi]culo|Art\.?)\s+([0-9]+(?:\s*{ORDINAL}\b)?"
    rf"(?:(?:-[a-zñ]{{1,2}}|\s+[a-zñ])\b(?:\s+{ORDINAL}\b)?)?|[A-Za-z0-9°º]+)",
    re.IGNORECASE,
)


def clave(valor):
    return re.sub(r"[°º.\s]", "", str(valor)).lower().replace("quáter", "quater")


def numero_articulo(art):
    num = str(art.get("numero") or "").strip()
    match = ART_NUM_FROM_TEXT_RE.match(str(art.get("texto") or art.get("resumen") or "").strip())
    if match:
        rotulo = match.group(1).strip()
        # Solo completar un número truncado, sin sustituir un número distinto.
        incompleto = re.match(r"^\d+", num) and re.match(
            re.escape(num) + r"(?:\s|-|$)", rotulo, re.IGNORECASE
        )
        if not num or num.startswith("#") or incompleto:
            return rotulo
    return num


def buscar_texto(datos, numero, huella=None):
    """Ante dos numeraciones iguales exige la huella revisada o rechaza la ambigüedad."""
    candidatos = [a["texto"] for a in datos.get("articulos", [])
                  if a.get("texto") and clave(numero_articulo(a)) == clave(numero)]
    if len(candidatos) == 1:
        return candidatos[0]
    if huella and len(candidatos) > 1:
        iguales = [t for t in candidatos if hashlib.sha256(t.encode("utf-8")).hexdigest() == huella]
        if len(iguales) == 1:
            return iguales[0]
    return None

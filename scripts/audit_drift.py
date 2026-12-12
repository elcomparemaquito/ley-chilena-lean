#!/usr/bin/env python3
"""
audit_drift.py - Auditoría automática de deriva normativa (BCN / chile-law vs. Lean 4)
y ausencia de `sorry`/`axiom`.

Verifica (tanto localmente como en `--ci` sin `SKIP`):
1. Que no existan `sorry` ni `axiom` en ningún archivo `.lean` bajo `LeyChilena/`.
2. Que todos los `idNorma := some <N>` citados en `LeyChilena/**/*.lean` existan en
   `data/bcn_hashes.json` (rastreable en Git) o en `data/corpus*/`.
3. Que reglas temporales/numéricas clave en archivos Lean escritos a mano coincidan con los
   extractos sellados en `data/bcn_hashes.json` (y con el SHA-256 de `data/corpus_chile_law/`
   o `data/corpus/` cuando estén presentes localmente).

Uso:
    python scripts/audit_drift.py
    python scripts/audit_drift.py --ci
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any

from articulos_bcn import buscar_texto

ID_NORMA_RE = re.compile(r"idNorma\s*:=\s*some\s+(\d+)")
EXTERNAL_ID_NORMA_RE = re.compile(r"idNorma\s*(?:=|:)\s*[\"']?(\d+)")
SORRY_AXIOM_RE = re.compile(r"\b(sorry|axiom|native_decide)\b")

# Alias de idNorma históricos cuyo texto refundido vigente está en `data/corpus/`
HISTORICAL_ID_ALIASES: dict[int, int] = {
    61438: 1160403,  # Ley 19.496 original -> DFL 3 texto refundido vigente
}

# Reglas críticas a contrastar contra `data/bcn_hashes.json` y el corpus local
DRIFT_RULES: list[dict[str, Any]] = [
    {
        "leanFile": "LeyChilena/Codigos/Plazo177.lean",
        "idNorma": 207436,
        "articulo": "177",
        "bcnPatterns": [r"otorgado por el empleador y puesto su pago a disposición del trabajador dentro de diez días hábiles"],
        "leanRequiredPatterns": [r"plazoConCobertura \.finiquitoArt177 10 separacion",
                                 r"import LeyChilena\.Kernel\.Evidencia", r"ambos \(evaluar"],
        "dependencies": {"LeyChilena/Kernel/Evidencia.lean": [r"theorem exige_ambos"]},
        "descripcion": "Código del Trabajo art. 177 inciso primero, vía presencial ordinaria",
    },
    {
        "leanFile": "LeyChilena/Constitucion/CPR.lean",
        "idNorma": 242302,
        "articulo": "66",
        "bcnPatterns": [
            r"interpreten preceptos constitucionales[^.]*cuatro séptimas",
            r"ley orgánica constitucional y las leyes de quórum calificado[^.]*mayoría absoluta",
        ],
        "leanRequiredPatterns": [r"\.interpretativa\s*=>\s*\.cuatroSeptimos",
                                 r"\.organica\s*=>\s*\.mayoriaAbsoluta",
                                 r"\.calificada\s*=>\s*\.mayoriaAbsoluta"],
        "descripcion": "Constitución art. 66, incisos 1 y 2 tras Ley 21.535",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley19880.lean",
        "idNorma": 210676,
        "articulo": "53",
        "bcnPatterns": [r"\bun año\b"],
        "leanRequiredPatterns": [r"anosDesdeNotificacion\s*≤\s*1|plazoInvalidacionAnos\s*:=\s*1|1\s*año"],
        "descripcion": "Ley 19.880 Art. 53 invalidación = 1 año (Ley 21.850)",
    },
    {
        "leanFile": "LeyChilena/Codigos/CodigoTrabajo.lean",
        "idNorma": 207436,
        "articulo": "22",
        "bcnPatterns": [r"\bcuarenta horas\b"],
        "leanRequiredPatterns": [r"40"],
        "descripcion": "Código del Trabajo Art. 22 jornada ordinaria = 40 horas",
    },
    {
        "leanFile": "LeyChilena/Codigos/CodigoTrabajo.lean",
        "idNorma": 207436,
        "articulo": "168",
        "bcnPatterns": [r"\bsesenta días hábiles\b"],
        "leanRequiredPatterns": [r"60"],
        "descripcion": "Código del Trabajo Art. 168 reclamo despido = 60 días hábiles",
    },
    {
        "leanFile": "LeyChilena/Codigos/CodigoTrabajo.lean",
        "idNorma": 207436,
        "articulo": "510",
        "bcnPatterns": [r"\bdos años\b", r"\bseis meses\b"],
        "leanRequiredPatterns": [r"24", r"6"],
        "descripcion": "Código del Trabajo Art. 510 prescripción = 2 años / 6 meses",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley19496.lean",
        "idNorma": 1160403,
        "articulo": "21",
        "bcnPatterns": [r"\bseis meses\b"],
        "leanRequiredPatterns": [r"6"],
        "descripcion": "Ley 19.496 Art. 21 garantía legal = 6 meses",
    },
    {
        "leanFile": "LeyChilena/Codigos/CodigoTributario.lean",
        "idNorma": 6374,
        "articulo": "124",
        "bcnPatterns": [r"\bnoventa días\b", r"\bun año\b"],
        "leanRequiredPatterns": [r"90", r"365"],
        "descripcion": "Código Tributario Art. 124 reclamo = 90 días / 1 año si paga",
    },
    {
        "leanFile": "LeyChilena/Codigos/CodigoTributario.lean",
        "idNorma": 6374,
        "articulo": "200",
        "bcnPatterns": [r"\btres años\b", r"\bseis años\b"],
        "leanRequiredPatterns": [r"3", r"6"],
        "descripcion": "Código Tributario Art. 200 prescripción SII = 3 / 6 años",
    },
    {
        "leanFile": "LeyChilena/Codigos/CodigoComercio.lean",
        "idNorma": 1974,
        "articulo": "822",
        "bcnPatterns": [r"\bcuatro años\b"],
        "leanRequiredPatterns": [r"4"],
        "descripcion": "Código de Comercio Art. 822 prescripción = 4 años",
    },
    {
        "leanFile": "LeyChilena/Constitucion/CPR.lean",
        "idNorma": 242302,
        "articulo": "13",
        "bcnPatterns": [r"\bdieciocho años\b"],
        "leanRequiredPatterns": [r"18"],
        "descripcion": "CPR Art. 13 ciudadanía = 18 años",
    },
    {
        "leanFile": "LeyChilena/Leyes/DL825_IVA.lean",
        "idNorma": 6369,
        "articulo": "14",
        "bcnPatterns": [r"19%"],
        "leanRequiredPatterns": [r"19"],
        "descripcion": "DL 825 Art. 14 tasa IVA = 19%",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley20285_Transparencia.lean",
        "idNorma": 276363,
        "articulo": "14",
        "bcnPatterns": [r"\bveinte días hábiles\b"],
        "leanRequiredPatterns": [r"20"],
        "descripcion": "Ley 20.285 Art. 14 plazo respuesta = 20 días hábiles",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley21325_Migracion.lean",
        "idNorma": 1158549,
        "articulo": "141",
        "bcnPatterns": [r"\bdiez días\b"],
        "leanRequiredPatterns": [r"10"],
        "descripcion": "Ley 21.325 Art. 141 reclamo expulsión = 10 días corridos",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley20720_Insolvencia.lean",
        "idNorma": 1058072,
        "articulo": "244",
        "bcnPatterns": [r"\bnúmeros 1 y 4\b"],
        "leanRequiredPatterns": [r"244"],
        "descripcion": "Ley 20.720 Art. 244 pago administrativo de créditos N° 1 y 4 sin verificación",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley19886_ComprasPublicas.lean",
        "idNorma": 213004,
        "articulo": "24",
        "bcnPatterns": [r"\bTribunal de Contratación Pública\b"],
        "leanRequiredPatterns": [r"24"],
        "descripcion": "Ley 19.886 Art. 24 competencia del Tribunal de Contratación Pública",
    },
    {
        "leanFile": "LeyChilena/Leyes/Ley19628_21719_Datos.lean",
        "idNorma": 141599,
        "articulo": "16",
        "bcnPatterns": [r"\bdos días hábiles\b"],
        "leanRequiredPatterns": [r"2"],
        "descripcion": "Ley 19.628 Art. 16 respuesta habeas data = 2 días hábiles",
    },
]


def strip_lean_comments(source: str) -> str:
    """Elimina comentarios `--` y bloques `/- ... -/` para evitar falsos positivos."""
    no_block = re.sub(r"/-[\s\S]*?-/", " ", source)
    return re.sub(r"--[^\n]*", " ", no_block)


def check_sorry_axiom(lean_files: list[Path]) -> list[str]:
    """Retorna lista de errores si encuentra `sorry` o `axiom` fuera de comentarios."""
    errors: list[str] = []
    for path in lean_files:
        clean = strip_lean_comments(path.read_text(encoding="utf-8", errors="replace"))
        matches = SORRY_AXIOM_RE.findall(clean)
        if matches:
            errors.append(f"{path}: contiene palabras prohibidas {sorted(set(matches))}")
    return errors


def load_known_ids(
    hashes_data: dict[str, Any],
    corpus_dir: Path,
    catalog_path: Path,
) -> set[int]:
    """Carga todos los `idNorma` desde `data/bcn_hashes.json` y el catálogo local si existe."""
    known: set[int] = set(int(x) for x in hashes_data.get("knownIdNormas", []))
    if corpus_dir.is_dir():
        for p in corpus_dir.glob("*.json"):
            if p.stem.isdigit():
                known.add(int(p.stem))
    if catalog_path.is_file():
        data = json.loads(catalog_path.read_text(encoding="utf-8"))
        for item in data.get("core12Summary", []):
            if "idNorma" in item:
                known.add(int(item["idNorma"]))
        for item in data.get("legalizeClIndex", []):
            if "idNorma" in item:
                known.add(int(item["idNorma"]))
    return known


def collect_external_citation_files(root: Path) -> list[Path]:
    """Recopila archivos de Catala, Web y MCP (excluyendo tests negativos) para validar `idNorma`."""
    files: list[Path] = []
    catala_dir = root / "catala"
    if catala_dir.is_dir():
        files.extend(sorted(catala_dir.glob("*.catala_en")))
    compile_web = root / "scripts" / "compile_catala_web.py"
    if compile_web.is_file():
        files.append(compile_web)
    web_dir = root / "web"
    if web_dir.is_dir():
        for p in sorted(web_dir.rglob("*.js")):
            if "tests" not in p.parts:
                files.append(p)
    mcp_pkg = root / "mcp" / "ley_chilena_mcp"
    if mcp_pkg.is_dir():
        files.extend(sorted(mcp_pkg.glob("*.py")))
    return files


def check_id_normas(
    lean_files: list[Path],
    external_files: list[Path],
    known_ids: set[int],
) -> list[str]:
    """Verifica que todo `idNorma` en `.lean`, `catala/`, `web/`, `compile_catala_web.py` y `mcp/` exista."""
    errors: list[str] = []
    for path in lean_files:
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in ID_NORMA_RE.finditer(text):
            nid = int(m.group(1))
            resolved = HISTORICAL_ID_ALIASES.get(nid, nid)
            if nid not in known_ids and resolved not in known_ids:
                errors.append(f"{path}: idNorma {nid} no encontrado en bcn_hashes.json ni catálogo local")
    for path in external_files:
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in EXTERNAL_ID_NORMA_RE.finditer(text):
            nid = int(m.group(1))
            resolved = HISTORICAL_ID_ALIASES.get(nid, nid)
            if nid not in known_ids and resolved not in known_ids:
                errors.append(f"{path}: idNorma {nid} no encontrado en bcn_hashes.json ni catálogo local")
    return errors


def find_article_text(json_path: Path, articulo_num: str, huella: str | None = None) -> str | None:
    """Obtiene el texto completo de un artículo desde un JSON de corpus."""
    if not json_path.is_file():
        return None
    data = json.loads(json_path.read_text(encoding="utf-8"))
    return buscar_texto(data, articulo_num, huella)


def check_drift_rules(
    root: Path,
    hashes_data: dict[str, Any],
    corpus_chile_law_dir: Path,
    corpus_bcn_dir: Path,
    ci_mode: bool = False,
) -> list[str]:
    """Contrasta reglas clave en `.lean` contra `data/bcn_hashes.json` y el corpus local si existe."""
    errors: list[str] = []
    hash_index: dict[tuple[int, str], dict[str, Any]] = {}
    for entry in hashes_data.get("articles", []):
        key = (int(entry["idNorma"]), re.sub(r"[°º.\s]", "", str(entry["articulo"])).lower())
        if key in hash_index:
            errors.append(f"Referencia duplicada en el inventario: {key}")
        hash_index[key] = entry

    for rule in DRIFT_RULES:
        lean_path = root / rule["leanFile"]
        if not lean_path.is_file():
            errors.append(f"{rule['leanFile']}: archivo Lean no encontrado")
            continue
        lean_text = lean_path.read_text(encoding="utf-8", errors="replace")
        for relative, patterns in rule.get("dependencies", {}).items():
            dep = root / relative
            for pattern in patterns:
                if not dep.is_file() or not re.search(pattern, dep.read_text(encoding="utf-8")):
                    errors.append(f"{rule['descripcion']}: falta {pattern} en {relative}")

        key = (int(rule["idNorma"]), re.sub(r"[°º.\s]", "", rule["articulo"]).lower())
        hash_entry = hash_index.get(key)
        if hash_entry is None:
            errors.append(
                f"{rule['descripcion']}: entrada ({rule['idNorma']}, Art. {rule['articulo']}) ausente en data/bcn_hashes.json"
            )
            continue

        # Buscar texto vivo en corpus local si está disponible, y verificar SHA-256
        art_text = None
        src = str(hash_entry.get("source", ""))
        if src.startswith("chile-law/") and corpus_chile_law_dir.is_dir():
            slug = src.split("/", 1)[1]
            art_text = find_article_text(corpus_chile_law_dir / f"{slug}.json", rule["articulo"], hash_entry["sha256"])
        if art_text is None and corpus_bcn_dir.is_dir():
            art_text = find_article_text(corpus_bcn_dir / f"{rule['idNorma']}.json", rule["articulo"], hash_entry["sha256"])

        if art_text is None and (corpus_bcn_dir / f"{rule['idNorma']}.json").is_file():
            errors.append(f"Artículo ausente o ambiguo en corpus BCN: {rule['descripcion']}")
            continue
        if art_text is not None:
            live_sha = hashlib.sha256(art_text.encode("utf-8")).hexdigest()
            if live_sha != hash_entry["sha256"]:
                errors.append(
                    f"HASH DRIFT ({rule['descripcion']}): SHA-256 local ({live_sha[:12]}) != bcn_hashes.json ({hash_entry['sha256'][:12]})"
                )
            text_to_check = str(hash_entry.get("snippet", "")) if ci_mode else art_text
        else:
            # En CI (sin data/corpus*), usamos el snippet sellado en data/bcn_hashes.json
            text_to_check = str(hash_entry.get("snippet", ""))

        for pat in rule["bcnPatterns"]:
            if not re.search(pat, text_to_check, re.IGNORECASE):
                errors.append(
                    f"DERIVA BCN ({rule['descripcion']}): patrón '{pat}' ausente en texto de referencia"
                )

        for pat in rule["leanRequiredPatterns"]:
            if not re.search(pat, lean_text, re.IGNORECASE):
                errors.append(
                    f"DERIVA LEAN ({rule['descripcion']}): patrón '{pat}' ausente en {rule['leanFile']}"
                )
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Audita deriva normativa BCN vs. Lean 4 y ausencia de `sorry`/`axiom`."
    )
    parser.add_argument("--root", type=Path, default=Path("."))
    parser.add_argument("--ci", action="store_true", help="Modo CI (usa data/bcn_hashes.json sin SKIP)")
    args = parser.parse_args()

    lean_dir = args.root / "LeyChilena"
    lean_files = sorted(lean_dir.rglob("*.lean"))
    if not lean_files:
        print("No se encontraron archivos .lean en LeyChilena/", file=sys.stderr)
        return 1

    hashes_path = args.root / "data" / "bcn_hashes.json"
    if not hashes_path.is_file():
        print(f"Error: falta {hashes_path} (requerido en local y CI)", file=sys.stderr)
        return 1
    hashes_data = json.loads(hashes_path.read_text(encoding="utf-8"))

    sorry_errors = check_sorry_axiom(lean_files)
    print(
        f"[1/3] Chequeo sorry/axiom ({len(lean_files)} archivos .lean): "
        f"{'PASS' if not sorry_errors else 'FAIL'}"
    )

    corpus_bcn_dir = args.root / "data" / "corpus"
    corpus_cl_dir = args.root / "data" / "corpus_chile_law"
    catalog_path = args.root / "data" / "catalogo_bcn.json"

    known_ids = load_known_ids(hashes_data, corpus_bcn_dir, catalog_path)
    external_files = collect_external_citation_files(args.root)
    id_errors = check_id_normas(lean_files, external_files, known_ids)
    print(
        f"[2/3] Chequeo idNorma contra catálogo/hashes ({len(known_ids)} IDs, "
        f"{len(lean_files)} .lean + {len(external_files)} externos): "
        f"{'PASS' if not id_errors else 'FAIL'}"
    )

    drift_errors = check_drift_rules(args.root, hashes_data, corpus_cl_dir, corpus_bcn_dir, ci_mode=args.ci)
    mode_tag = "CI via bcn_hashes.json" if args.ci else "local+hashes"
    print(
        f"[3/3] Chequeo deriva BCN vs. Lean ({len(DRIFT_RULES)} reglas, {mode_tag}): "
        f"{'PASS' if not drift_errors else 'FAIL'}"
    )

    all_errors = sorry_errors + id_errors + drift_errors
    if all_errors:
        print("\nERRORES DETECTADOS:")
        for err in all_errors:
            print(f"  - {err}")
        return 1

    print("\nAUDITORIA COMPLETADA: sin discrepancias en las reglas examinadas ni comandos prohibidos en la biblioteca.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

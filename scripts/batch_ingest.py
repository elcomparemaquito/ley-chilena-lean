#!/usr/bin/env python3
"""
batch_ingest.py - Auditoría masiva del corpus `legalize-dev/legalize-cl` (6.401 normas)
y generación de `LeyChilena/Catalogo.lean`.

Uso:
    python scripts/batch_ingest.py --corpus-dir data/legalize-cl/cl --out-lean LeyChilena/Catalogo.lean --out-audit data/corpus_audit.json
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any

from parse_md import extract_id_norma, parse_frontmatter, parse_markdown_law

LEY_REF_RE = re.compile(r"Ley\s+N[°º]?\s*([\d.]+)", re.IGNORECASE)
ID_NORMA_REF_RE = re.compile(r"idNorma=(\d+)", re.IGNORECASE)

CORE_NORMS: list[dict[str, Any]] = [
    {
        "leanName": "refConstitucion",
        "idNorma": 242302,
        "nombre": "Constitución Política de la República de Chile",
        "jerarquia": ".constitucion",
    },
    {
        "leanName": "refCodigoCivil",
        "idNorma": 172986,
        "nombre": "Código Civil (DFL 1, 2000, Min. Justicia)",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refCodigoPenal",
        "idNorma": 1984,
        "nombre": "Código Penal",
        "jerarquia": ".leyOrdinaria",
        "altIds": [2066],
    },
    {
        "leanName": "refCodigoTrabajo",
        "idNorma": 207436,
        "nombre": "Código del Trabajo (DFL 1, 2002)",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refCodigoTributario",
        "idNorma": 6374,
        "nombre": "Código Tributario (DL 830, 1974)",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refCodigoProcedimientoCivil",
        "idNorma": 22740,
        "nombre": "Código de Procedimiento Civil (Ley 1.552)",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refCodigoProcesalPenal",
        "idNorma": 176595,
        "nombre": "Código Procesal Penal (Ley 19.696)",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refCodigoComercio",
        "idNorma": 1974,
        "nombre": "Código de Comercio",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refCodigoOrganicoTribunales",
        "idNorma": 25563,
        "nombre": "Código Orgánico de Tribunales (Ley 7.421)",
        "jerarquia": ".leyOrganicaConst",
    },
    {
        "leanName": "refLey19880",
        "idNorma": 210676,
        "nombre": "Ley N° 19.880 (Bases de los Procedimientos Administrativos)",
        "jerarquia": ".leyOrdinaria",
    },
    {
        "leanName": "refLey18575",
        "idNorma": 191865,
        "nombre": "LOC N° 18.575 (Bases Generales de la Administración del Estado)",
        "jerarquia": ".leyOrganicaConst",
        "altIds": [29967],
    },
    {
        "leanName": "refLey19496",
        "idNorma": 61438,
        "nombre": "Ley N° 19.496 (Protección de los Derechos de los Consumidores)",
        "jerarquia": ".leyOrdinaria",
    },
]


def detect_article_gaps(articulos: list[dict[str, Any]]) -> list[tuple[int, int]]:
    """Detecta saltos de numeración enteros consecutivos (>1) en los artículos."""
    nums: list[int] = []
    for art in articulos:
        m = re.match(r"^(\d+)$", str(art.get("numero", "")).strip().rstrip("°º."))
        if m:
            nums.append(int(m.group(1)))
    if len(nums) < 2:
        return []
    gaps: list[tuple[int, int]] = []
    prev = nums[0]
    for curr in nums[1:]:
        if curr > prev + 1:
            gaps.append((prev, curr))
        prev = curr
    return gaps


def audit_corpus(corpus_dir: Path) -> dict[str, Any]:
    """Escanea todos los archivos `.md` del corpus y recopila métricas y anomalías."""
    md_files = sorted(corpus_dir.glob("*.md"))

    by_rank: Counter[str] = Counter()
    by_status: Counter[str] = Counter()
    by_official_type: Counter[str] = Counter()
    rank_by_official_type: dict[str, Counter[str]] = defaultdict(Counter)

    seen_identifiers: dict[str, list[str]] = defaultdict(list)
    corpus_ids: set[int] = set()
    known_ley_numbers: set[str] = set()

    empty_article_norms: list[str] = []
    norms_with_gaps: list[dict[str, Any]] = []
    total_articles = 0
    total_gaps = 0

    raw_ley_refs: Counter[str] = Counter()
    raw_id_refs: Counter[int] = Counter()
    id_to_meta: dict[int, dict[str, Any]] = {}

    for path in md_files:
        text = path.read_text(encoding="utf-8", errors="replace")
        meta, _ = parse_frontmatter(text)
        parsed = parse_markdown_law(text, default_title=path.stem)

        rank = meta.get("rank", "(sin rank)")
        status = meta.get("status", "(sin status)")
        official_type = meta.get("official_type", "(sin official_type)")
        official_num = meta.get("official_number", "").strip()
        ident = meta.get("identifier") or path.stem

        by_rank[rank] += 1
        by_status[status] += 1
        by_official_type[official_type] += 1
        rank_by_official_type[official_type][rank] += 1
        seen_identifiers[ident].append(path.name)

        nid = extract_id_norma(meta)
        if nid is not None:
            corpus_ids.add(nid)
            id_to_meta[nid] = {
                "file": path.name,
                "title": parsed["titulo"],
                "rank": rank,
                "status": status,
                "official_type": official_type,
                "official_number": official_num,
                "totalArticulos": parsed["totalArticulos"],
            }

        if "ley" in official_type.lower() and official_num:
            known_ley_numbers.add(re.sub(r"\D", "", official_num))

        n_arts = parsed["totalArticulos"]
        total_articles += n_arts
        if n_arts == 0:
            empty_article_norms.append(path.name)

        gaps = detect_article_gaps(parsed["articulos"])
        if gaps:
            total_gaps += len(gaps)
            if len(norms_with_gaps) < 25:
                norms_with_gaps.append(
                    {"file": path.name, "titulo": parsed["titulo"][:80], "gaps": gaps[:5]}
                )

        for m in LEY_REF_RE.finditer(text):
            num_clean = re.sub(r"\D", "", m.group(1))
            if num_clean:
                raw_ley_refs[num_clean] += 1
        for m in ID_NORMA_REF_RE.finditer(text):
            raw_id_refs[int(m.group(1))] += 1

    duplicate_identifiers = {k: v for k, v in seen_identifiers.items() if len(v) > 1}
    inconsistent_ranks = {
        otype: dict(counts)
        for otype, counts in rank_by_official_type.items()
        if len(counts) > 1
    }

    missing_ley_refs = [
        (num, cnt) for num, cnt in raw_ley_refs.most_common() if num not in known_ley_numbers
    ]
    missing_id_refs = [
        (nid, cnt) for nid, cnt in raw_id_refs.most_common() if nid not in corpus_ids
    ]

    return {
        "totalNormas": len(md_files),
        "totalArticulos": total_articles,
        "byRank": dict(by_rank.most_common()),
        "byStatus": dict(by_status.most_common()),
        "byOfficialType": dict(by_official_type.most_common()),
        "duplicateIdentifiers": duplicate_identifiers,
        "emptyArticleNormsCount": len(empty_article_norms),
        "emptyArticleNormsSample": empty_article_norms[:20],
        "normsWithGapsCount": total_gaps,
        "normsWithGapsSample": norms_with_gaps,
        "inconsistentRanks": inconsistent_ranks,
        "totalDistinctLeyRefs": len(raw_ley_refs),
        "missingLeyRefsCount": len(missing_ley_refs),
        "missingLeyRefsTop20": missing_ley_refs[:20],
        "missingIdNormaRefsCount": len(missing_id_refs),
        "missingIdNormaRefsTop10": missing_id_refs[:10],
        "corpusIds": corpus_ids,
        "idToMeta": id_to_meta,
    }


def generate_catalogo_lean(audit: dict[str, Any]) -> str:
    """Genera `LeyChilena/Catalogo.lean` con métricas del corpus y referencias verificadas."""
    corpus_ids: set[int] = audit["corpusIds"]
    lines = [
        "/-",
        "  LeyChilena/Catalogo.lean",
        "  Catálogo verificado de cuerpos normativos chilenos y métricas del corpus",
        "  `legalize-dev/legalize-cl` (generado por `scripts/batch_ingest.py`).",
        "-/",
        "",
        "import LeyChilena.Kernel.TiposBasicos",
        "import LeyChilena.Kernel.Jerarquia",
        "import LeyChilena.Kernel.Reglas",
        "",
        "namespace LeyChilena.Catalogo",
        "",
        "open LeyChilena.Kernel",
        "",
        "/-- Total de normas consolidadas auditadas en `legalize-dev/legalize-cl`. -/",
        f"def totalNormasCorpus : Nat := {audit['totalNormas']}",
        "",
        "/-- Total de artículos extraídos del corpus `legalize-cl`. -/",
        f"def totalArticulosCorpus : Nat := {audit['totalArticulos']}",
        "",
        "/-- Normas del corpus sin artículos estructurados detectados. -/",
        f"def normasSinArticulos : Nat := {audit['emptyArticleNormsCount']}",
        "",
        "/-- Referencias cruzadas a `Ley N° ...` no resueltas dentro del subconjunto `legalize-cl`. -/",
        f"def referenciasLeyNoResueltas : Nat := {audit['missingLeyRefsCount']}",
        "",
    ]

    for entry in CORE_NORMS:
        nid = entry["idNorma"]
        in_corpus = nid in corpus_ids
        if not in_corpus and "altIds" in entry:
            for alt in entry["altIds"]:
                if alt in corpus_ids:
                    nid = alt
                    in_corpus = True
                    break
        fuente_tag = "legalize-cl + BCN" if in_corpus else "BCN XML (ausente en legalize-cl)"
        lines.extend(
            [
                f"/-- {entry['nombre']} (`idNorma := {nid}`, fuente: {fuente_tag}). -/",
                f"def {entry['leanName']} (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=",
                f"  {{ idNorma := some {nid}",
                f'    nombreNorma := "{entry["nombre"]}"',
                "    articulo := articulo",
                "    inciso := inciso",
                f"    jerarquia := {entry['jerarquia']} }}",
                "",
            ]
        )

    lines.append("end LeyChilena.Catalogo")
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Audita el corpus `legalize-cl` completo y genera `LeyChilena/Catalogo.lean`."
    )
    parser.add_argument(
        "--corpus-dir",
        type=Path,
        default=Path("data/legalize-cl/cl"),
        help="Directorio con los archivos CL-*.md",
    )
    parser.add_argument(
        "--out-lean",
        type=Path,
        default=Path("LeyChilena/Catalogo.lean"),
        help="Ruta de salida para Catalogo.lean",
    )
    parser.add_argument(
        "--out-audit",
        type=Path,
        default=None,
        help="Ruta opcional para guardar el resumen JSON de auditoría",
    )
    args = parser.parse_args()

    if not args.corpus_dir.is_dir():
        print(f"No existe el directorio del corpus: {args.corpus_dir}", file=sys.stderr)
        return 1

    audit = audit_corpus(args.corpus_dir)

    args.out_lean.parent.mkdir(parents=True, exist_ok=True)
    args.out_lean.write_text(generate_catalogo_lean(audit), encoding="utf-8")
    print(f"Catalogo Lean escrito en {args.out_lean}")

    serializable = {k: v for k, v in audit.items() if k not in ("corpusIds", "idToMeta")}
    if args.out_audit:
        args.out_audit.parent.mkdir(parents=True, exist_ok=True)
        args.out_audit.write_text(
            json.dumps(serializable, ensure_ascii=False, indent=2), encoding="utf-8"
        )
        print(f"Resumen JSON escrito en {args.out_audit}")
    else:
        print(json.dumps(serializable, ensure_ascii=False, indent=2))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

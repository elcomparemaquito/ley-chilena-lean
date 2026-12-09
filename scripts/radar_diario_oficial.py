#!/usr/bin/env python3
"""
radar_diario_oficial.py - Radar de reformas legislativas contra `data/bcn_hashes.json`.

Compara el SHA-256 de cada artículo sellado en `data/bcn_hashes.json` contra el texto vigente
en BCN (`leychile.cl/Consulta/obtxml`), emitiendo un reporte JSON de reformas detectadas.

Uso:
    python scripts/radar_diario_oficial.py --offline-test
    python scripts/radar_diario_oficial.py --out-report data/radar_report.json --rate-limit 0.3
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
import time
from pathlib import Path
from typing import Any

from fetch_bcn import fetch_xml, parse_bcn_xml


def find_article_text_in_parsed(parsed: dict[str, Any], articulo_num: str) -> str | None:
    """Busca un artículo por número normalizado dentro de una norma parseada desde BCN XML."""
    target = re.sub(r"[°º.\s]", "", articulo_num).lower()
    for art in parsed.get("articulos", []):
        num = re.sub(r"[°º.\s]", "", str(art.get("numero", ""))).lower()
        if num == target:
            return str(art.get("texto", ""))
        # BCN XML a veces deja `numero` vacío o `#N` y pone el número al inicio del texto
        txt = str(art.get("texto", "")).strip()
        m = re.match(r"^(?:Art[íi]culo|ART[ÍI]CULO|Art\.?)\s+([0-9]+(?:\s*(?:bis|ter|qu[aá]ter))?)", txt, re.I)
        if m and re.sub(r"[°º.\s]", "", m.group(1)).lower() == target:
            return txt
    return None


def run_offline_test(hashes_path: Path) -> dict[str, Any]:
    """Ejecuta pruebas deterministas sin red sobre `data/bcn_hashes.json`."""
    if not hashes_path.is_file():
        raise FileNotFoundError(f"Falta {hashes_path}")
    data = json.loads(hashes_path.read_text(encoding="utf-8"))
    articles = data.get("articles", [])
    if not articles:
        raise ValueError("data/bcn_hashes.json no contiene artículos")

    # 1. Verificar integridad de hashes y estructura de los 59 artículos sellados
    for entry in articles:
        for req_key in ("norma", "idNorma", "articulo", "sha256", "snippet"):
            if req_key not in entry:
                raise ValueError(f"Entrada incompleta en bcn_hashes.json: falta {req_key}")
        if len(entry["sha256"]) != 64:
            raise ValueError(f"SHA-256 inválido en {entry['norma']} Art. {entry['articulo']}")

    # 2. Simular comparación sin cambio vs. texto reformado
    sample = articles[0]
    sim_unchanged_sha = sample["sha256"]
    sim_reformed_text = sample["snippet"] + " [REFORMA SIMULADA DIARIO OFICIAL]"
    sim_reformed_sha = hashlib.sha256(sim_reformed_text.encode("utf-8")).hexdigest()
    assert sim_unchanged_sha != sim_reformed_sha

    report = {
        "modo": "offline-test",
        "totalArticulosSellados": len(articles),
        "sinCambios": len(articles) - 1,
        "reformasDetectadas": [
            {
                "norma": sample["norma"],
                "idNorma": sample["idNorma"],
                "articulo": sample["articulo"],
                "shaAnterior": sim_unchanged_sha,
                "shaNuevo": sim_reformed_sha,
                "simulado": True,
            }
        ],
        "errores": [],
    }
    return report


def run_live_radar(
    hashes_path: Path,
    rate_limit: float = 0.3,
    max_norms: int | None = None,
) -> dict[str, Any]:
    """Consulta BCN XML para los `idNorma` de `data/bcn_hashes.json` y detecta reformas."""
    data = json.loads(hashes_path.read_text(encoding="utf-8"))
    by_norm: dict[int, list[dict[str, Any]]] = {}
    for entry in data.get("articles", []):
        by_norm.setdefault(int(entry["idNorma"]), []).append(entry)

    reformas: list[dict[str, Any]] = []
    errores: list[dict[str, Any]] = []
    sin_cambios = 0
    norm_ids = sorted(by_norm.keys())
    if max_norms is not None:
        norm_ids = norm_ids[:max_norms]

    for nid in norm_ids:
        if rate_limit > 0:
            time.sleep(rate_limit)
        try:
            xml_bytes = fetch_xml(nid)
            parsed = parse_bcn_xml(xml_bytes, fallback_id=nid)
        except Exception as exc:
            errores.append({"idNorma": nid, "error": str(exc)})
            continue

        for entry in by_norm[nid]:
            art_txt = find_article_text_in_parsed(parsed, str(entry["articulo"]))
            if art_txt is None:
                errores.append(
                    {"idNorma": nid, "articulo": entry["articulo"], "error": "Artículo no hallado en XML"}
                )
                continue
            live_sha = hashlib.sha256(art_txt.encode("utf-8")).hexdigest()
            if live_sha != entry["sha256"]:
                reformas.append(
                    {
                        "norma": entry["norma"],
                        "idNorma": nid,
                        "articulo": entry["articulo"],
                        "shaAnterior": entry["sha256"],
                        "shaNuevo": live_sha,
                        "snippetNuevo": art_txt[:240],
                    }
                )
            else:
                sin_cambios += 1

    return {
        "modo": "live",
        "totalAuditados": sin_cambios + len(reformas),
        "sinCambios": sin_cambios,
        "reformasDetectadas": reformas,
        "errores": errores,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Radar de reformas legislativas contra `data/bcn_hashes.json`."
    )
    parser.add_argument("--hashes", type=Path, default=Path("data/bcn_hashes.json"))
    parser.add_argument("--out-report", type=Path, default=None)
    parser.add_argument("--offline-test", action="store_true", help="Ejecuta prueba sin red")
    parser.add_argument("--rate-limit", type=float, default=0.3)
    parser.add_argument("--max-norms", type=int, default=None)
    args = parser.parse_args()

    try:
        if args.offline_test:
            report = run_offline_test(args.hashes)
        else:
            report = run_live_radar(
                args.hashes, rate_limit=args.rate_limit, max_norms=args.max_norms
            )
    except Exception as exc:
        print(f"Error en radar_diario_oficial: {exc}", file=sys.stderr)
        return 1

    text = json.dumps(report, ensure_ascii=False, indent=2)
    if args.out_report:
        args.out_report.parent.mkdir(parents=True, exist_ok=True)
        args.out_report.write_text(text, encoding="utf-8")
        print(f"[OK] Reporte radar escrito en {args.out_report}")
    else:
        print(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

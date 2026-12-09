"""BCN citation resolver backed by `data/bcn_hashes.json`, `data/corpus_chile_law/`, and `data/vigencias_historicas.json`."""

from __future__ import annotations

import hashlib
import json
import re
import unicodedata
from pathlib import Path
from typing import Any

from .cli_bridge import find_repo_root


BCN_URL_TEMPLATE = "https://www.bcn.cl/leychile/navegar?idNorma={id_norma}"


class CitationNotFoundError(LookupError):
    """Raised when a requested norm or article cannot be found in the BCN corpus."""


def normalize_article_number(articulo: str) -> str:
    """Normalize article designations like 'Art. 10°' or '10º' to '10'."""
    cleaned = articulo.strip()
    cleaned = re.sub(r"^(?:art(?:ículo|iculo)?\.?\s*)", "", cleaned, flags=re.IGNORECASE)
    cleaned = cleaned.rstrip("°º.")
    return cleaned.strip().lower()


def normalize_norm_key(text: str) -> str:
    """Normalize norm names/slugs (stripping accents, N°/Nº, punctuation) for deterministic lookup."""
    nfkd = unicodedata.normalize("NFKD", text.strip().lower())
    ascii_ish = "".join(ch for ch in nfkd if unicodedata.category(ch) != "Mn")
    ascii_ish = re.sub(r"\b(?:nro\.?|n[°º]?)\b", "", ascii_ish)
    return re.sub(r"[\s_\-\.°º()]+", "", ascii_ish)


def bcn_url(id_norma: int) -> str:
    """Build the canonical BCN LeyChile URL for an idNorma."""
    return BCN_URL_TEMPLATE.format(id_norma=id_norma)


class BcnCitationResolver:
    """Resolves Chilean legal norms and articles with exact BCN URLs and SHA-256 hashes."""

    def __init__(self, repo_root: Path | str | None = None) -> None:
        self.repo_root = Path(repo_root).resolve() if repo_root else find_repo_root()
        self.data_dir = self.repo_root / "data"
        self._hashes_data: dict[str, Any] | None = None
        self._corpus_index: dict[int, list[Path]] | None = None
        self._slug_path_index: dict[str, Path] | None = None
        self._corpus_cache: dict[Path, dict[str, Any]] = {}
        self._vigencias_data: dict[str, Any] | list[Any] | None = None

    def _load_hashes(self) -> dict[str, Any]:
        if self._hashes_data is None:
            path = self.data_dir / "bcn_hashes.json"
            if path.is_file():
                with path.open("r", encoding="utf-8") as fh:
                    self._hashes_data = json.load(fh)
            else:
                self._hashes_data = {"knownIdNormas": [], "articles": []}
        return self._hashes_data

    def _load_vigencias(self) -> Any:
        if self._vigencias_data is None:
            path = self.data_dir / "vigencias_historicas.json"
            if path.is_file():
                with path.open("r", encoding="utf-8") as fh:
                    self._vigencias_data = json.load(fh)
            else:
                self._vigencias_data = {}
        return self._vigencias_data

    def _ensure_corpus_index(self) -> None:
        if self._corpus_index is not None and self._slug_path_index is not None:
            return
        self._corpus_index = {}
        self._slug_path_index = {}
        corpus_dir = self.data_dir / "corpus_chile_law"
        if not corpus_dir.is_dir():
            return

        for json_path in sorted(corpus_dir.glob("*.json")):
            slug = json_path.stem
            try:
                with json_path.open("r", encoding="utf-8") as fh:
                    doc = json.load(fh)
            except (OSError, json.JSONDecodeError):
                continue
            id_norma = doc.get("idNorma")
            if isinstance(id_norma, int):
                self._corpus_index.setdefault(id_norma, []).append(json_path)
                self._slug_path_index[normalize_norm_key(slug)] = json_path
                for key_field in ("slug", "nombre", "tituloOficial"):
                    val = doc.get(key_field)
                    if isinstance(val, str) and val.strip():
                        self._slug_path_index.setdefault(normalize_norm_key(val), json_path)

    def _load_corpus_doc_by_path(self, path: Path) -> dict[str, Any]:
        if path not in self._corpus_cache:
            with path.open("r", encoding="utf-8") as fh:
                self._corpus_cache[path] = json.load(fh)
        return self._corpus_cache[path]

    def _resolve_target(
        self, id_norma: int | None, norma: str | None
    ) -> tuple[int, list[dict[str, Any]]]:
        self._ensure_corpus_index()
        assert self._corpus_index is not None and self._slug_path_index is not None

        if norma and norma.strip():
            norm_key = normalize_norm_key(norma)
            matched_path = self._slug_path_index.get(norm_key)
            if matched_path is None:
                for key, candidate_path in self._slug_path_index.items():
                    if norm_key in key:
                        matched_path = candidate_path
                        break
            if matched_path is not None:
                doc = self._load_corpus_doc_by_path(matched_path)
                resolved_id = id_norma if id_norma is not None else int(doc["idNorma"])
                return resolved_id, [doc]

            hashes = self._load_hashes()
            for entry in hashes.get("articles", []):
                candidates = (
                    str(entry.get("norma", "")),
                    str(entry.get("source", "")),
                )
                if any(norm_key in normalize_norm_key(c) for c in candidates if c):
                    eid = int(entry["idNorma"])
                    docs = [self._load_corpus_doc_by_path(p) for p in self._corpus_index.get(eid, [])]
                    return eid, docs

            vig = self._load_vigencias()
            vig_items = vig.get("reglas", []) if isinstance(vig, dict) else (vig if isinstance(vig, list) else [])
            for item in vig_items:
                if not isinstance(item, dict):
                    continue
                eid = item.get("idNorma")
                if not isinstance(eid, int):
                    continue
                candidates = (
                    str(item.get("reglaId", "")),
                    str(item.get("regla", "")),
                    str(item.get("norma", "")),
                )
                if any(norm_key in normalize_norm_key(c) for c in candidates if c):
                    docs = [self._load_corpus_doc_by_path(p) for p in self._corpus_index.get(eid, [])]
                    return eid, docs

            if id_norma is None:
                raise CitationNotFoundError(f"Norma {norma!r} not found in BCN corpus")

        if id_norma is None:
            raise ValueError("Must provide either 'id_norma' or 'norma'")

        docs = [self._load_corpus_doc_by_path(p) for p in self._corpus_index.get(id_norma, [])]
        return id_norma, docs

    def _find_hash_entry(self, id_norma: int, articulo: str) -> dict[str, Any] | None:
        hashes = self._load_hashes()
        target = normalize_article_number(articulo)
        for entry in hashes.get("articles", []):
            if entry.get("idNorma") == id_norma and normalize_article_number(str(entry.get("articulo", ""))) == target:
                return entry
        return None

    def _find_vigencias_for_norm(self, id_norma: int, slug: str | None) -> list[dict[str, Any]]:
        vig = self._load_vigencias()
        matches: list[dict[str, Any]] = []
        items: list[dict[str, Any]] = []
        if isinstance(vig, dict):
            raw = vig.get("reglas") or vig.get("rules") or []
            if isinstance(raw, list):
                items = raw
            elif isinstance(raw, dict):
                items = list(raw.values())
        elif isinstance(vig, list):
            items = vig

        slug_key = normalize_norm_key(slug) if slug else ""
        for item in items:
            if not isinstance(item, dict):
                continue
            regla_id = str(item.get("reglaId") or item.get("regla") or "")
            if item.get("idNorma") == id_norma or (slug_key and slug_key in normalize_norm_key(regla_id)):
                matches.append(item)
        return matches

    def consultar_norma_bcn(
        self,
        id_norma: int | None = None,
        norma: str | None = None,
        articulo: str | None = None,
    ) -> dict[str, Any]:
        """Retrieve exact article text, BCN URL, and SHA-256 hash for a Chilean legal norm."""
        resolved_id, docs = self._resolve_target(id_norma, norma)
        hashes = self._load_hashes()
        known_ids = set(hashes.get("knownIdNormas", []))
        primary_doc = docs[0] if docs else None

        if not docs and resolved_id not in known_ids:
            hash_articles = [e for e in hashes.get("articles", []) if e.get("idNorma") == resolved_id]
            if not hash_articles:
                raise CitationNotFoundError(f"idNorma {resolved_id} not found in BCN corpus or knownIdNormas")

        url = bcn_url(resolved_id)

        if articulo is None or not articulo.strip():
            hash_entries = [
                {
                    "articulo": e.get("articulo"),
                    "sha256": e.get("sha256"),
                    "leanFile": e.get("leanFile"),
                }
                for e in hashes.get("articles", [])
                if e.get("idNorma") == resolved_id
            ]
            result: dict[str, Any] = {
                "idNorma": resolved_id,
                "bcn_url": url,
                "known_in_bcn": resolved_id in known_ids,
                "hashed_articles_count": len(hash_entries),
                "hashed_articles": hash_entries,
            }
            if primary_doc is not None:
                result.update(
                    {
                        "slug": primary_doc.get("slug"),
                        "nombre": primary_doc.get("nombre"),
                        "tituloOficial": primary_doc.get("tituloOficial"),
                        "tipoNorma": primary_doc.get("tipoNorma"),
                        "totalArticulos": primary_doc.get("totalArticulos"),
                        "vigentes": primary_doc.get("vigentes"),
                        "derogados": primary_doc.get("derogados"),
                    }
                )
            else:
                for entry in hashes.get("articles", []):
                    if entry.get("idNorma") == resolved_id and entry.get("norma"):
                        result["nombre"] = entry["norma"]
                        break
            vigencias = self._find_vigencias_for_norm(
                resolved_id, primary_doc.get("slug") if primary_doc else None
            )
            if vigencias:
                result["vigencias_historicas"] = vigencias
            return result

        # Article-level lookup across candidate docs for this norm
        target_art = normalize_article_number(articulo)
        corpus_article: dict[str, Any] | None = None
        matched_doc: dict[str, Any] | None = primary_doc
        for doc in docs:
            for art in doc.get("articulos", []):
                if normalize_article_number(str(art.get("numero", ""))) == target_art:
                    corpus_article = art
                    matched_doc = doc
                    break
            if corpus_article is not None:
                break

        hash_entry = self._find_hash_entry(resolved_id, articulo)

        if corpus_article is None and hash_entry is None:
            norm_label = matched_doc.get("nombre") if matched_doc else f"idNorma {resolved_id}"
            raise CitationNotFoundError(f"Article {articulo!r} not found in {norm_label} (idNorma={resolved_id})")

        texto = (
            corpus_article.get("texto")
            if corpus_article is not None
            else hash_entry.get("snippet", "")
        ) or ""

        if hash_entry is not None and hash_entry.get("sha256"):
            sha256 = hash_entry["sha256"]
            hash_source = "bcn_hashes.json"
        else:
            sha256 = hashlib.sha256(texto.encode("utf-8")).hexdigest()
            hash_source = "corpus_sha256"

        result = {
            "idNorma": resolved_id,
            "norma": (matched_doc.get("nombre") if matched_doc else None)
            or (hash_entry.get("norma") if hash_entry else None),
            "slug": matched_doc.get("slug") if matched_doc else None,
            "articulo": (corpus_article.get("numero") if corpus_article else None)
            or (hash_entry.get("articulo") if hash_entry else articulo),
            "texto": texto,
            "estado": corpus_article.get("estado") if corpus_article else None,
            "fechaVersion": corpus_article.get("fechaVersion") if corpus_article else None,
            "tituloLibro": corpus_article.get("tituloLibro") if corpus_article else None,
            "bcn_url": url,
            "sha256": sha256,
            "hash_source": hash_source,
            "leanFile": hash_entry.get("leanFile") if hash_entry else None,
        }
        return result

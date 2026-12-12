"""Recount the two source trees. Run at the audited Chilean revision or a clean copy.
Pass an optional path to an extracted Austrian tree at the revision cited in the report.
No network, no execution of code from the Austrian tree. Counts are textual, like the paper.
"""
from collections import Counter
import json
from pathlib import Path
import re
import sys

# Same syntax filters as Austrian tools/paper_zahlen.py at 01b55a1.
THEOREM = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected)\s+)*(?:theorem|lemma)\s", re.M)
EXAMPLE = re.compile(r"^\s*example\b", re.M)
DEFINITION = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial)\s+)*"
                        r"(?:def|structure|inductive|abbrev|instance|class)\s", re.M)


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def count(sources):
    result = Counter()
    for text in sources:
        result["files"] += 1
        result["lines"] += text.count("\n")
        result["theorems"] += len(THEOREM.findall(text))
        result["examples"] += len(EXAMPLE.findall(text))
        result["definitions"] += len(DEFINITION.findall(text))
        result["native_decide"] += len(re.findall(r"\bnative_decide\b", text))
    return dict(result)


def library(root, name):
    sources = {p.relative_to(root): p.read_text(encoding="utf-8")
               for p in (root / name).rglob("*.lean")}
    if not sources:
        raise ValueError(f"Missing {name} in {root}")
    print(name, count(sources.values()))
    return sources


def chile(root):
    sources = library(root, "LeyChilena")
    catalogue = {p for p in sources if "LeyesCitadas" in p.parts or "_Complet" in p.name}
    print("Cited laws + full-body files", count(sources[p] for p in catalogue))
    print("Catalogue theorem names", dict(Counter(
        name for p in catalogue for name in re.findall(r"^theorem (\S+)", sources[p], re.M))))
    print("Other files", count(t for p, t in sources.items() if p not in catalogue))
    print("Native calls", {p.name: t.count("native_decide") for p, t in sources.items() if "native_decide" in t})
    modules = {".".join(p.with_suffix("").parts): text for p, text in sources.items()}
    modules["LeyChilena"] = (root / "LeyChilena.lean").read_text(encoding="utf-8")
    seen = set()
    pending = ["LeyChilena"]
    while pending:
        module = pending.pop()
        if module in seen:
            continue
        seen.add(module)
        pending.extend(re.findall(r"^import\s+(LeyChilena\.[\w.]+)", modules[module], re.M))
    print("Unreachable from library root", sorted(set(modules) - seen))
    hashes = read_json(root / "data/bcn_hashes.json")
    rows = hashes["articles"]
    print("BCN IDs, hash rows, distinct instruments, distinct article keys",
          len(set(hashes["knownIdNormas"])), len(rows), len({r["idNorma"] for r in rows}),
          len({(r["idNorma"], r["articulo"]) for r in rows}))
    print("Manifest rows", len(read_json(root / "data/manifiesto_nivel_a.json")["normas"]))
    versions = read_json(root / "data/vigencias_historicas.json")["reglas"]
    print("Temporal keys, rows", len(versions), sum(len(r["versiones"]) for r in versions))
    cases = read_json(root / "benchmarks/casos_ciegos_v1.json")["casos"]
    print("Benchmarks by function", dict(Counter(c["motor"] for c in cases)))
    print("JS authority cases", sum(c["motor"] == "igc" and bool(c["input"].get("es_autoridad")) for c in cases))
    for group in sorted({c["institucion"] for c in cases}):
        refs = [c["referencia_real"] for c in cases if c["institucion"] == group]
        print(group, len(refs), "references containing a URL", sum("http" in r for r in refs))
    files = list((root / "docs").glob("*.md"))
    print("Local file links in docs/*.md", sum(p.read_text(encoding="utf-8").count("file:///") for p in files))


def austria(root):
    sources = library(root, "AustrianLawLean")
    rows = read_json(root / "stand.json")["normen"]
    print("RIS rows, instruments", len(rows), len({r.get("gesetzesnummer") or r.get("kurz") for r in rows}))
    print("RS identifiers", len({rs for t in sources.values() for rs in re.findall(r"RS[0-9]{7}", t)}))
    print("Modules with tension heading", sum(bool(re.search(r"^## Spannungen", t, re.M)) for t in sources.values()))
    for group in ["Faelle", "Fragen", "Pruefungen", "Praxisfaelle"]:
        print(group, len(list((root / "AustrianLawLean" / group).glob("*.lean"))))
    rights = read_json(root / "site/grundrechte.json")
    print("Rights templates, statuses", len(rights["schablonen"]),
          dict(Counter(e["stand"] for c in rights["kataloge"] for e in c["eintraege"])))
    levies = read_json(root / "site/steuern.json")
    print("Levies, with module", len(levies), sum(bool(r["module"]) for r in levies))
    defaults = read_json(root / "verify/bool_defaults.json")
    print("Boolean baseline files, defaults", len(defaults), sum(defaults.values()))
    print("Review files", len(list((root / "reviews").rglob("*.md"))))


if __name__ == "__main__":
    chile(Path.cwd())
    if len(sys.argv) > 1:
        austria(Path(sys.argv[1]))

# Lexifina Project Analysis: Formalizing Law in Lean 4

Research summary of the **Lexifina** computational law and formal verification project, its Lean 4 architecture, modeling patterns, empirical results, and lessons learned for formalizing Chilean legislation (`ley-chilena-lean`).

---

## 1. Project Overview & Primary Sources

Lexifina ([lexifina.com](https://lexifina.com), led by Alan Yahya) combines version-controlled statutory corpora with formal verification in **Lean 4** to audit tax codes, statutes, and judicial precedent.

### Key Repositories (`github.com/lexifina`)
- **`lexifina/global-law`** ("Git for Global Law", CC0): Meta-repository that pins per-country statutory repositories (including **`lexifina/chile-law`** under `chile/national/acts` with `REPRODUCE.md`) as Git submodules, interleaving commits by exact effective date so `git blame` / `git log` trace every word of law to its enacting statute. Includes Python tooling (`tools/law.py`), an MCP server (`tools/mcp_server.py`), and a `lean-proofs/` workspace (`cd lean-proofs && lake build`).
- **`lexifina/lean-tax-models`** (imported in `global-law` under `lean-proofs/tax/lean-tax-models`): Formal Lean 4 models of personal/national income tax systems across 197–200+ countries and territories, built on a shared computational kernel.

### Key Technical Articles (`lexifina.com/blog`)
- *Formalizing all US case law in Lean* (6.9M decisions, ~48M citations, >260k holdings)
- *Recreating Tax Court rulings in Lean* (Nov 11, 2026)
- *One master equation for all global tax* (Nov 22, 2026)
- *Formalizing Tax Code Globally (with 1 Lean equation)* (197 countries; **Chile scored 98%** exact match against official benchmarks)
- *Formalizing Taxation Across 38 Nations Using Lean* (3,568+ definitions and theorems)
- *Formalizing the French tax code in Lean* (cross-checked against DGFiP)
- *Auditing the IRS and four other national tax systems with Lean*
- *Formally detecting logical errors in US law* (Dec 5, 2026)

---

## 2. Lean 4 Architecture

### Core Paradigm: LLMs as Heuristics, Lean 4 as the Invariant
Lexifina decouples extraction from verification:
1. **Heuristic Translation:** LLMs (e.g., Claude) parse statutory XML/HTML and judicial prose into structured intermediate representations and Lean 4 declarations (`def`, `structure`, `theorem`).
2. **Deterministic Verification:** Lean 4's dependent type checker acts as an unyielding verifier—rejecting invalid types, missing cross-references, and logical contradictions.

### Repository & Module Structure (`lean-tax-models`)
- **Shared Kernel (`global/<region>/common/kernel/`):** Common Lean 4 library defining foundational types for currency, arithmetic, temporal bounds (tax years / effective dates), and transactional entities.
- **Jurisdiction Modules (`global/<region>/<cc>/lean/`):** Country-specific statutory rules import the shared kernel rather than reinventing primitives.
- **Unified Concept Layers (`CX*`, `CP`, `MF*`):** Map jurisdiction-specific statutory terms (e.g., gross income variants, deductions, credits) to shared semantic inputs.
- **Cross-Jurisdictional Composer (`global/loopholes/cover/`):** Chains entities, payments, and multi-year timelines across borders to compile global tax interactions into a shared equation.
- **Point-in-Time Legal State:** By pairing `global-law` Git history with Lean temporal parameters, rules can be evaluated as they stood on any historical date (e.g., recreating 2012–2024 US Tax Court rulings).

---

## 3. How Lexifina Models Legal Primitives

### Legal Articles & Granular Decomposition
- **Statutes:** Statutory text is versioned per act/amendment in Git (`global-law`). In Lean, articles are decomposed into modular `def`s (progressive rate tables, rounding rules, thresholds, credits, deductions) and `theorem`s asserting invariants.
- **Case Law:** Rather than treating a court decision as a monolithic boolean, decisions are broken into **atomic holdings** (>260,000 extracted), isolating each legal rule from unrelated parts of the same opinion.

### Definitions
- Domain concepts (taxpayer status, income categories, jurisdictional tiers, court levels) are normalized into typed structures and shared concept layers (`CX*`, `CP`, `MF*`), allowing theorems and calculators to operate uniformly across disparate legal texts.

### Obligations & Rules
- **Statutory Obligations:** Modeled as pure, deterministic Lean functions mapping a typed fact record (income, filing status, dates, entity type) to legal outcomes (tax liability, withholding, eligibility).
- **Precedential Authority:** Modeled via conditional authority rules encoding *stare decisis*—tracking whether a holding is binding, persuasive, or non-citable based on court hierarchy, panel type, publication status, and subject matter.

### Exceptions & Defeasibility
- **Defeasible Rules:** Statutory and precedential rules are structured with explicit defeating conditions ("holds *unless* exception X applies"), delineating where formal deduction ends and judicial discretion begins.
- **Partial Overrulings & Jurisdictional Exceptions:** Breaking decisions into atomic holdings allows an overruling "in part" to excise a single holding without collapsing the rest of a case. Structural exceptions—such as **express preemption** or inherited pre-split circuit precedents—are isolated explicitly in the logic checker.
- **Exact-Sentence Certificates:** In case-law formalization, no exception, treatment, or overruling is taken on trust; each requires a verifiable certificate pointing to the exact sentence position, confirming it originates from the **majority opinion** (not a dissent) and that the issuing court possessed authority.

### Contradictions, Discrepancies & *Discordancias*
Lexifina uses Lean to detect three classes of legal bugs:
1. **Statute vs. Official Implementation Discrepancies:** Cross-checking 38 formalized national tax codes against official government software and OECD datasets uncovered **179 discrepancies across 37 of 38 countries**—including benefit cliffs, frozen/outdated tax tables (>10 years old), systematic withholding overpayments, and broken internal cross-references (pointers to non-existent sections).
2. **Loopholes via Automated Search:** Running blind exploratory searches and induction over Lean tax models (without hardcoded strategies) replicated known tax strategies (e.g., backdoor Roth) and flagged **1,000+ novel structural loopholes** and anomalous marginal rate interactions.
3. **Case-Law Contradictions ("Zombie Precedent"):** Running *stare decisis* axioms over 6.9M US decisions showed that when reduced to exact turning facts, most lines of precedent are internally consistent (outside express preemption and circuit splits), while exposing thousands of **"zombie precedents"**—holdings still cited by courts long after being explicitly or implicitly overruled.

---

## 4. Limitations & Lessons Learned

- **The "Development Gap" (Overfitting to Training Samples):** Rules that achieved **85–90%** accuracy while reading development samples dropped to **82%** on fresh, unseen blind audits:
  - *US Tax Court benchmark (16 unseen opinions, 79 figures):* **82%** exact match, **86%** within $5.
  - *US Case Law blind audit:* **82%** treatment accuracy, **72%** holding accuracy; **93%** (141/152) recall against the Supreme Court Database of overrulings.
  - *Lesson:* Reading decisions while writing rules introduces subtle overfitting; frozen-model blind evaluation is essential.
- **Incomplete Record Facts & Discretion:** Formal models can only compute from facts explicitly found in the record; open-ended standards ("reasonableness", factual disputes) sit outside deductive verification.
- **Official Data Is Not Ground Truth:** Government calculators, OECD reference tables, and official overruling lists themselves contain bugs, stale constants, and missed implicit overrulings.
- **LLM Grounding Discipline:** LLMs naturally treat textual citations and cross-reference checks as optional unless constrained by strict type checking and exact-sentence/article certificates.

---

## 5. Takeaways for `ley-chilena-lean`

1. **Separate Textual Versioning from Formalization:** Leverage `lexifina/chile-law` (or a clean article-level corpus) for point-in-time statutory text, keeping Lean 4 formalizations linked to exact article/inciso/effective-date provenance.
2. **Build a Small Shared Kernel First:** Define Chilean legal primitives (UTM/UF/CLP, *plazos*, *capacidad*, *obligaciones*, *excepciones*, *derogación tácita/expresa*) in a common Lean 4 kernel before encoding individual codes.
3. **Model Exceptions as Explicit Defeaters:** Civil law codes rely heavily on general rules followed by *salvo*, *sin perjuicio de*, and *no obstante*; encode these as explicit defeasible conditions or priority/lex specialis rules rather than ad-hoc nested `if/else`.
4. **Target *Discordancias* & Cross-References as Theorems:** Use Lean's type checker and `theorem`s to catch broken article cross-references, conflicting thresholds, and overlapping/contradictory obligations (*antinomias*).
5. **Enforce Blind Validation:** Reserve unseen statutory articles or court rulings to measure true generalization and avoid the Lexifina "development gap."

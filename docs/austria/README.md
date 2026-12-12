# From a Chilean statute to a checkable finding

**Publication assessment · 11 December 2026**

This report compares *Austrian Law in Lean 4* by Harald Schilly and collaborators, edition 1.6, with *Ley Chilena en Lean 4* at local commit `51a2981`.

> **Version note.** This audit describes the historical baseline. Use commit `369cfa0` to repeat the original experiments on that product version. The [research preview](../piloto-finiquito.md) now includes a limited [Article 177 evaluator](../../LeyChilena/Codigos/Plazo177.lean). The updated checks reject the quorum, boundary and coverage failures described below. The current probes require rejection of four deliberate mutations. The compiled check now fails on unapproved theorem dependencies. The Austrian comparison and original counts are preserved for reference.

## Decision

**Publish the research as a bounded, reproducible study of Chilean employment termination once the release conditions below pass. Hold the current broad legal-verification claim.** The most promising contribution is an evidence-aware finiquito review. Given a dated rule and a set of confirmed documents, it should show what can be established, what depends on a judgment, and what single missing fact would change a result. The same mechanism can later serve other areas of Chilean law.

Three observations drive the decision.

1. A theorem with **zero axiom dependencies** gives the wrong current legislative quorum. The project's own statutory extract contains the correct rule. This is a failure in translating a provision into a specification.
2. For a worker with five years of service, a 60 UF base and prior notice, the calculator shows **300 or 390 UF** in the indemnity scenario depending on how the interface handles a judicial finding. The 1,000-vector comparison passes. This is a failure to communicate and test the assumptions at the interface.
3. For a real public finiquito, the reviewer finds **$353,257 CLP** in both the scan and the employer’s calculation. That establishes agreement between two documents. Establishing the vacation balance or timely availability of funds requires different evidence. This is the research opportunity. [Case file](../../web/ejemplos-pdf/caso-mmdh.md)

The [worked model](Plazo177.lean), [diagram](plazo177.png) and [historical court example](ImputacionAFC.lean) accompanying this assessment are experimental research artifacts. The production calculators and PDF reviewer at the audited revision still have the limitations described here.

[Counts](#1-what-the-austrian-project-measured) · [Method](#2-how-austria-builds-and-challenges-a-rule) · [The image](#3-reconstructing-the-image-from-the-post) · [Release blockers](#4-chilean-findings-ranked-by-publication-impact) · [Chilean examples](#5-three-chilean-demonstrations-three-different-questions) · [Publication plan](#6-how-to-build-the-first-publishable-chilean-version)

### Evidence and scope

The [post](https://x.com/Ha_Sch/status/2131427309676597705) announces the English **aiXiv v5**, dated 11 December, and illustrates a contractual default example. I matched the [paper record and AI disclosure](https://aixiv.online/abs/2612.02726) to the [English source at the release tag](https://github.com/haraldschilly/austrian-law-lean/blob/bericht-v1.6/paper/austrian-law-in-lean4.tex). The tag is `7b82315`. The figures refer to **an earlier code snapshot**, [`01b55a1`](https://github.com/haraldschilly/austrian-law-lean/tree/01b55a126981116341587efce60e694d9adef009). Its own paper directory still contains the earlier German edition. Comparing current branch tips would mix versions.

I independently recounted the Austrian source tree, inspected the obligations, interpretation, checking and review code, and verified the [successful Austrian CI steps](https://github.com/haraldschilly/austrian-law-lean/actions/runs/48811250535). Austria's kernel build here is evidenced by that run. I did not rebuild all 1,405 Austrian library files locally. For Chile I built the library and CLI, inspected the compiled environment, ran the tests and new experiments below, and checked selected provisions against official sources. This is a methods and release audit with targeted legal checks. A provision-by-provision review of Chile's entire catalogue remains outstanding.

Chile's [public main at the time of review](https://github.com/elcomparemaquito/ley-chilena-lean/tree/f671a1ed84dbe267370d83fbfc686cb66527002c) was `f671a1e`. The local branch `codex/revisor-finiquito` at `51a2981457a3e29d950780c21f3d2f5db941cc8b` includes two further commits. All Chilean measurements below use this local version unless specifically marked as hosted CI.

## 1. What the Austrian project measured

The authors report 968 commits over nine calendar days at the measured revision. Their 191,612 compiled declarations include automatically generated material. They also report 494 open issues and 105 closed at the time of counting. Those are indicators of development activity and outstanding questions. They do not estimate the number of legal mistakes. The paper's script counts source constructs by regular expression. Repeating its method gives the following results. One article can generate dozens of lemmas. A single theorem can also range over every input. The counts describe the size and composition of the artifact. [Counting method](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/tools/paper_zahlen.py) · [English figures](https://github.com/haraldschilly/austrian-law-lean/blob/bericht-v1.6/paper/zahlen-en.tex) · [Recount script](inventory.py)

| Measure | Austria | Chile | Interpretation |
|---|---:|---:|---|
| Lean files under the library directory | 1,405 | 151 | The Austrian paper includes its root file for 1,406. Chile has 152 with its root, 153 with the CLI. |
| Lines under the directory | 376,759 | 29,874 | Includes comments, quotations and generated data. |
| Named theorem or lemma declarations | 14,194 | 474 | Same source filter, excluding root and CLI. |
| Definitions and related declarations | 14,945 | 1,618 | Includes structures, inductives, instances, classes and abbreviations. |
| Unnamed `example` declarations | 2,127 | 0 | Chile also uses named examples and external executable tests. |
| `native_decide` occurrences | 0 | 27 | Different trust policies. See §4. |
| Statutory evidence | 4,313 RIS records, 603 instruments | 313 article hashes, 21 instruments | Different units of coverage. Neither is a count of verified legal conclusions. |
| Links to practice | 33 decided-case or promulgation test modules | 110 regression scenarios | Different methods of constructing expected outcomes. |

Chile's **108** cited-law and `_Complet*` files account for **21,936 lines** and **216 theorems**. Every one of those files proves two metadata facts, `total_articulos_declarado` and `referencia_id`. That is **45.6%** of named theorems. The other 43 files contain 258 named theorems, including examples, infrastructure and structural checks. Their legal content still needs classification. The 8,768 figure sums declared article counts of 12 bodies. The 6,623 identifiers and 22,811 manifest rows are separate inventories. Combining these figures into a single percentage of formalized law would give an uninterpretable denominator. [Example catalogue entry](../../LeyChilena/LeyesCitadas/Ley_81905.lean) · [Core statute audit](../../LeyChilena/Analisis/AuditoriaCompleta.lean) · [Manifest](../../data/manifiesto_nivel_a.json)

For Chile, publish a matrix with one row per **provision, version and legal question**. Record independent columns for text captured, interpretable rule, executable function, theorem type, boundary pair, external case, legal review and user-facing implementation. A row may have a verified source and no executable rule. Publish the denominator, exclusions and date of every ratio.

## 2. How Austria builds and challenges a rule

The [paper’s introduction](https://github.com/haraldschilly/austrian-law-lean/blob/bericht-v1.6/paper/austrian-law-in-lean4.tex#L171) helps explain the design choice. It distinguishes audits of large collections of legal texts from the task of deriving a specific legal consequence. The authors credit L4 for the obligation-and-event pattern, implement it directly in Lean, and discuss Catala as a language for executable legislation. They identify systematic cross-reference auditing and independent sampling as areas for future work. Chile already has useful infrastructure for both a broad catalogue and a narrow executable model. Keep the catalogue for discovery and amendment tracking. Use a separate chain of evidence for each public answer.

| Step | Austrian example | Existing Chilean asset | Missing link for a release |
|---|---|---|---|
| Locate the applicable text | RIS document and cutoff | BCN identifiers, hashes, historical rows | Exact paragraph and operative version for each rule |
| Identify what remains discretionary | Explicit readings and three-valued judgments | Defeasible rules and critical questions | Machine-readable open reasons reaching every interface |
| Reconstruct the event history | Dated obligations and observation date | Calendar, calculators and confirmed PDF rows | Separate acts, evidence, legal classification and observation cutoff |
| Challenge the result | Paired witnesses, court replays and adversarial review | Named proofs, fixtures and CLI comparison | Independent answers, adverse readings and mutation results |
| Explain the output | Structured findings with law and case references | Spanish review by concept | An auditable path from each finding back to a specific source and confirmed fact |
| Reproduce the claim | Compiled dependencies and generated documentation | Lake builds and Actions | A tested release artifact built from the same reviewed commit |

### 2.1 From an official text to a work package

Austria organizes work by a question or group of cross-referenced provisions. A maintainer chooses domains and approves releases. The working instructions put corrections and changes in law ahead of breadth. A lead model coordinates work, a worker reads the primary material and writes the formalization, and a reviewer checks the result against the sources. The authors disclose that much of this work uses related models, with a second model contributing to issue triage, audit and drafting. A separate model pass can catch errors while retaining correlated assumptions. [Work instructions](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AGENTS.md) · [Author disclosure](https://aixiv.online/abs/2612.02726)

The RIS provides document identifiers for individual versions. `stand.json` records the instrument, provision, cited document and dependent files. The text check looks for longer quotations in the documents cited by each file, handling omitted fragments. A sentence found in another cited provision can still be wrongly attributed. Case-law quotations require a separate review. The live quote check is run during package preparation. Offline CI checks identifier presence, imports and tool behavior. The Austrian government itself distinguishes the consolidated research database from authentic promulgation. [RIS documentation](https://ris.bka.gv.at/UI/Erv/Info.aspx) · [Source registry](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/stand.json) · [Quotation check](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/tools/zitate.py) · [CI](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/.github/workflows/lean.yml)

**Apply in Chile.** Keep the Diario Oficial promulgated text or publication reference, the [BCN consolidated provision](https://www.bcn.cl/leychile/navegar?idNorma=207436), the amending law and its transition clause. Keep DT opinions, SII circulars, CGR decisions and judgments in typed records with their own issuing body, scope and date. A hand-reviewed paraphrase, a verbatim extract and an inference each need a distinct provenance label. The current [BCN parser](../../scripts/fetch_bcn.py) already extracts `idParte` and `fechaVersion`. Preserve them in the committed evidence and the result, alongside the exact paragraph and a hash of defined, reproducible bytes.

### 2.2 Legal semantics before arithmetic

The Austrian project uses core Lean, disables implicit creation of undeclared identifiers, and uses integer money and explicit rounding. Legal amounts can depend on a regulation subsequent to the base statute. A missing current rate remains unresolved. Its shared calendar provides arithmetic, while each domain specifies which clock, cutoff and holiday rule it uses. A version is selected using the legally relevant fact, such as the contract date. [Build configuration](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/lakefile.toml) · [Date library](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Datum.lean) · [Version-change tests](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Aenderungen.lean)

The three-valued type `Wertung` has *yes*, *no* and *open*. In conjunction, a decisive negative eliminates a necessary condition even when another condition is open. A positive result requires every condition. In disjunction, one decisive positive suffices. Refinement permits an open value to become specified. The two settled values are incomparable. Thus a proved monotone expression preserves a settled answer when open judgments are filled in **with other facts unchanged**. Correcting a mistaken input or replacing the statutory version is a new evaluation. A monotonicity theorem alone also permits an evaluator that always abstains. Require witnesses for each outcome and ask whether all consistent completions agree whenever precision matters. [Truth operations and order](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Wertung.lean)

A useful stress test is `p ∨ ¬p`. With `p` open, straightforward three-valued evaluation stays open even though either Boolean completion gives yes. The distinction between a sound conservative result and the most informative result matters when the same fact appears twice. In Chile, preserve stable fact identifiers for shared conditions and record the reason for an open result. A missing payslip, conflicting dates, unresolved judicial assessment and an unsupported contract type call for different actions.

### 2.3 Interpretation, conflicts and rights

The Austrian interpretation module treats a reading as a set of covered cases. It can compare narrower and broader readings, state conditions for analogy or reduction, and exhibit a case in which alternative weights on wording and purpose change the outcome. In criminal law it models a specific prohibition of adverse analogy. The hierarchy is a directed relation with some incomparable norms. EU application priority is treated separately. Its balancing experiment asks whether an earlier rationale extends to a new set of factors. Conflicting or absent support can leave the outcome open. The paper acknowledges synthetic balancing examples. [Interpretation](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/ABGB/Auslegung.lean) · [Hierarchy](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Stufenbau.lean) · [EU relations](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Unionsrecht.lean) · [Balancing](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Abwaegung.lean)

Chile already enumerates interpretive elements in [Código Civil](../../LeyChilena/Codigos/CodigoCivil.lean), but `interpretaSegunTenorClaroArt19` selects one of two labels from a Boolean. [Jerarquia.lean](../../LeyChilena/Kernel/Jerarquia.lean) assigns a single rank to each type and applies a fixed conflict order. [Reglas.lean](../../LeyChilena/Kernel/Reglas.lean) returns `none` for both a failed condition and a defeating exception. Consequently, `esLaguna` can be true for a deliberately excluded case. That is a computational observation about the supplied rules. Concluding that legislation has an unintended gap would require a further legal argument.

For Chile, use Civil Code arts. 19–24 and subject-specific authority to document alternative readings. Record competence, subject-matter reservation, hierarchy, scope and temporal overlap before choosing a priority rule. For two competing readings require a separating example, the authority for each, and a result when the choice is unresolved. Civil Code art. 3 makes the scope of judicial effect especially important. Preserve the court, deciding issue and procedural posture. [Chilean Civil Code, arts. 3 and 19–24](https://www.bcn.cl/leychile/navegar?idNorma=172986)

The Austrian rights map tracks 104 entries across six catalogues. I counted 87 modelled, 11 text-only, three outside current force and three explicitly unmodelled. Eight reusable templates drive the checks. The map verifies referenced modules and reasons for gaps. A Chilean first map could connect Constitution art. 19 Nos. 2, 4 and 16 to the relevant Labor Code art. 485 routes. Each link needs its own eligibility, status and remedy review. A discrimination or privacy allegation should lead to a distinct review path, never to a conclusion inferred from the settlement amount. [Rights catalogue](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/site/grundrechte.json) · [Map validator](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/tools/grundrechte_karte.py) · [Chilean Constitution](https://www.bcn.cl/leychile/navegar?idNorma=242302) · [Labor Code](https://www.bcn.cl/leychile/navegar?idNorma=207436)

### 2.4 Cases, review and publication

I counted 176 worked-case modules, 182 question modules, 12 checks and **33** practice-test modules. The first three groups should never be added to the last as external validation. A practice test identifies the decision or promulgation, inputs facts and judgments already established by the deciding body, and compares one computed consequence with that decision. A changed fact often supplies a counterexample. The dependency runs from the case into the rule. Production rules cannot import a practice test. [Source gate](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/verify/check_sources.sh)

Their first test reproduces a limitation calculation with two tolling intervals of 365 and 40 days. The original calculation missed a Sunday-to-Monday adjustment after tolling. The retained test shows the earlier result and the corrected date, with a caveat about data missing for a different timing question. This is exemplary error reporting. The example helped repair the specification, so it is a regression case for future releases. [Court replay](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Praxisfaelle/VStGStrafbarkeit1.lean)

The report counts **2,758 pre-fix findings** across 181 classified reviews, including 78 reversed comparisons or rounding errors and 455 direct substantive contradictions. **147 of 181** had at least one of those two classes. The other categories were 1,004 overclaims and 1,221 smaller imprecisions. The count comes from review prose, with variable formats. It estimates what reviewers found. The residual error rate is unknown. I counted 208 review files overall and 1,529 legacy Boolean defaults in 272 files in the gate's recorded baseline. The static gate limits increases, with narrower automated checks than the full semantic policy. [Review-count method](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/tools/paper_zahlen.py) · [Static gate](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/verify/kernlogik.py) · [Recorded baseline](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/verify/bool_defaults.json) · [Core-logic review](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/reviews/2026-12-11-kernlogik-audit.md)

The Austrian release combines warnings-as-errors, source inclusion and prohibited-command checks, compiled axiom inspection, offline source-tool tests and a documentation link check. Publishing builds API documentation and a dependency map. The paper workflow recounts metrics at a named commit. Some figures are hand-counted separately and some depend on a compiled environment or GitHub. The aiXiv record provides a public, versioned technical report and author disclosure. It does not establish external peer or legal review. [Axiom check](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/verify/Axioms.lean) · [Site build](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/.github/workflows/docs.yml) · [Paper workflow](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/.github/workflows/paper.yml) · [Hand-counted figures](https://github.com/haraldschilly/austrian-law-lean/blob/bericht-v1.6/paper/zahlen-hand.tex)

### 2.5 How to distinguish a discovery from a coding error

Austria keeps several kinds of findings separate. The distinction is central to a credible Chilean paper.

| Kind | Austrian method | Test for a Chilean submission |
|---|---|---|
| Choice of interpretation | Two readings of the toll-sticker cutoff differ for periods straddling the cutoff. A theorem characterizes their disagreement. | State both predicates. Exhibit the smallest deciding fact. If a choice is unresolved, return only consequences common to the supported readings. |
| Statute and case law diverge | An unenforceable fixed term can still extend a rent challenge deadline under the cited court reading. A dedicated section requires the literal and judicial answers to differ. | Record both authorities and a separating case. A judgment specifying an open term, a dissent and a superseded ruling are different evidence types. |
| Structural finding | The register packages 11 entries with Lean proofs, including alternative readings, an ineffective provision, a threshold jump and a reference broken for some dates. | State the intended domain, incompatibility relation or temporal predicate externally. Prove a witness within it. Have a reviewer challenge those premises before attributing a defect to legislation. |
| Implementation defect | A reviewer checks direction, rounding, active rate and missing-data defaults. The coding rules change when mistakes recur. | The art. 66 result below is our transcription error. File it against the model. A constitutional defect would require a separate argument. |

I found 153 modules with a `Spannungen` heading and 1,324 distinct identifiers matching the Austrian court-summary format. Those counts include references in comments. They measure neither unique decisions tested nor disagreements confirmed. The compiled API index resolves names in the prose, with exceptions for non-declarations. A reviewer must still compare the prose to the theorem statement. Chile should build a similar index from the release binary's imported modules, and verify any finding's identifier, hypotheses, conclusion, displayed source version and public wording together. [Cutoff example](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/BStMG/Vignette.lean) · [Finding types](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Befund.lean) · [Register](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Befunde/Register.lean) · [API index](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/verify/ApiIndex.lean) · [English report, §§3–4](https://github.com/haraldschilly/austrian-law-lean/blob/bericht-v1.6/paper/austrian-law-in-lean4.tex)

One particularly useful review rule is to label a result that follows by expanding a definition as *declared*. A boundary example can be valuable even if its proof is one line. The test is whether an independently sourced change to the expected answer would fail, and whether the example distinguishes the intended rule from plausible errors. For a municipality-specific rate, for instance, the power to set a rate, its statutory cap, the enacted rate, the effective date and an unsuccessful lookup are five different facts. Apply this same discipline to Chilean monthly units, UF conversion, regional holidays and collective agreements. [Austrian rate example](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean)

## 3. Reconstructing the image from the post

The contract in the example begins on 1 March 2027, with 30 days for performance. The diagram is the example `ablaufBeispiel` in the [§ 918 ABGB model](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/ABGB/Verzug.lean). It focuses on **late performance** in a contract for consideration. Section 918(1) also concerns place and manner and provides an alternative involving performance and delay damages. The model studies one branch. In the example a party has already warned of withdrawal if performance is missed. A highlighted red box describes a state where the model's conditions can be satisfied. It does not itself issue a declaration of withdrawal. [Statutory text](https://www.ris.bka.gv.at/NormDokument.wxe?Abfrage=Bundesnormen&FassungVom=2026-11-10&Gesetzesnummer=10001622&Paragraf=918) · [Exact graph](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/site/dot/abgb-verzug.dot)

| Observation date in 2027 | Event history supplied to the model | Phase and result for the modelled route |
|---|---|---|
| 31 March | Original deadline, no performance recorded yet | Performance still possible. Timely performance that day would exclude this route. |
| 1 April | Original deadline passed, no impediment, grace period still in the future | Original obligation missed. The required grace-period route is unavailable at this point. |
| 6 April | Grace period set through 20 April, with warning assumed | Cure obligation is running. Withdrawal conditions remain open. |
| 20 April | Last day, no cure yet | Still open. Performance that day rules out the illustrated withdrawal. |
| 21 April | Neither timely performance nor cure, both impediments excluded | The model gives yes under the stated judgments. Performance on 21 April does not count as a timely cure. |
| 21 April, same dates | Adequacy of the period left open | The grace period can have elapsed while the legal conclusion remains open. |

The legal test uses three-valued conjunction over consideration, failure of the original performance obligation, warning and failure of an adequate opportunity to cure. The last term uses three-valued disjunction over grace periods set by the observation date. With no period, that disjunction gives no. The model has one shared adequacy judgment across periods. Cure during a *single* period has a stronger guarantee than cure when several periods overlap. A case involving a second notice, a change of terms or performance between the due date and the grace period calls for extra analysis. The authors also exclude automatic holiday shifts in this example. [Decision function](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/ABGB/Verzug.lean#L140) · [Checked timeline](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/ABGB/Verzug.lean#L289)

### What makes the graph credible

1. **Two linked obligations.** A generic record holds actor, action, start, end and judgments about early performance and impediments. The evaluator takes an event list and observation date. In § 918 a dated grace-period event creates a second obligation. An event in the future is ignored. [Obligation template](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Pflichtschablone.lean)
2. **Legal predicates have sources.** The authors cite RIS document `NOR12018643`, identify the approach to warning in OGH RS0018362 and RS0018375, and use RS0018340 for the actual opportunity to cure. They treat adequacy as a judgment. They list other lines of authority allowing exceptions outside the implemented path. The 14-day difference between the grace dates in the picture is a supplied fact, never a statutory constant. [Module header and judgment fields](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/ABGB/Verzug.lean#L1)
3. **Properties constrain a family of cases.** The generic evaluator proves invariance under permutation, duplicates and future events. Persistence of breach assumes later-added events really happened after the prior observation date. An earlier event discovered late can change the assessment. The specialized theorem `ruecktritt_ja_iff` gives necessary and sufficient conditions. The cure theorem states its single-grace-period hypothesis. Boundary theorems distinguish the last day and the following day.
4. **Rendering has its own contract.** A Lean function assigns one of six phases. A separately authored graph has six nodes and five edges. Lean proves unique IDs, valid edge endpoints and that precisely the phase's node is highlighted. The serializer proves inclusion of node and edge lines. A script regenerates DOT and compares the text. Graphviz lays it out, with the paper using top-to-bottom orientation. Those properties leave the legal meaning of labels and the rendered pixels to review. [Graph data and proofs](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Grundlagen/Diagramm.lean) · [Exporter](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/tools/DotExport.lean) · [Regeneration](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/tools/dot_export.sh)
5. **The review exposes a counterexample.** A grace period of 10–20 March ending before the 31 March due date can still produce yes on 1 April. The code does not enforce the order. The reviewer also tried changing defaults and found surviving mutations. The authors documented the edge case and open questions. The general paper still lists systematic, automated mutation testing as future work. A specific manual trial and a project-wide gate are different achievements. [AP 200 review](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/reviews/2026-12-11-ap200.md)

Two details deserve special attention in Chile. First, the phase function receives grace dates separately while the legal function reads events. A Chilean exporter should derive both from one validated event history or prove the two representations consistent. Second, the Austrian evaluator operates on a specified history. An uploaded PDF provides **partial evidence** about that history. Treating a missing OCR line as proof of non-performance would silently add a legal premise.

### Which Chilean law corresponds to the image?

For a comparative contract-law study, start with Chilean Civil Code **arts. 1489, 1551 and 1552**. Separate the remedy sought, terms of reciprocal performance, demand or expiry conditions, and whether the counterparty performed or stood ready. The code does not supply the Austrian example's particular grace-period sequence as a universal Chilean condition. Any additional cure requirement needs its own contractual or legal source. The Labor Code example below transfers the modelling method to the application already built in this repository. [Civil Code](https://www.bcn.cl/leychile/navegar?idNorma=172986)

For example, assume a bilateral agreement with a specified performance date. Compare two otherwise identical cases in which the claimant either tendered the reciprocal performance in the agreed manner or did not perform and was not ready to do so. Make the art. 1552 issue explicit before drawing conclusions about default. Keep the art. 1489 remedy question separate. A missed date is insufficient to infer that a contract has already been resolved. Test the additional case in which no date was set and the need for demand must be assessed. These are proposed legal research questions, outside the two runnable Chilean models.

### What the two Austrian applications add

**Residential leases.** The checker accepts a structured contract. It reuses clause and rent checks and maps 23 defect kinds into a finding with clause, statutory version, case-law support, consequence and time limits. Changing the signing date in a worked example from March 2026 to 31 December 2025 changes 14 findings to 13, as well as the rent calculation and cited version. The proofs cover preservation of earlier checks under stated conditions, a date threshold, and the effect of defined repairs on defect kinds. A total mapping guarantees that a citation is supplied. Its numeric-range proof cannot establish that the RIS number names the right provision. One example has zero detected defects **and** an open assessment. This last combination belongs in the Chilean interface. [Lease checker](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Pruefungen/Mietvertragscheck.lean)

**Household levies.** Of 273 catalogue rows, 259 link to modules. The household aggregator reuses them and carries reasons for amounts it cannot compute. Its complete-total theorem requires every constituent amount to be computable. A known subtotal can be a lower bound for nonnegative charges. Chilean net settlements include deductions, so either sign can be missing. A $100,000 known credit plus an unknown deduction allows a lower net, while a missing bonus allows a higher one. Publish the known net and separate unresolved additions and deductions. A numeric interval requires justified bounds on both sides. [Aggregator](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/Abgaben/Lebenslage.lean) · [Levy catalogue](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/site/steuern.json)

## 4. Chilean findings, ranked by publication impact

**P0** blocks the affected public claim. A narrow release can explicitly exclude a defective domain if the distributed entry points and documentation enforce that exclusion. **P1** is required before expanding the relevant scope.

### P0 · A proved legal conclusion conflicts with its own source

[CPR.lean, lines 105–130](../../LeyChilena/Constitucion/CPR.lean#L105) maps `leyOrganicaConst` to four sevenths. The theorem `loc_superior_a_ley_ordinaria` proves that result alongside a rank comparison. The local [article 66 extract](../../data/bcn_hashes.json#L6796) already assigns the absolute majority of sitting deputies and senators to organic constitutional and qualified-quorum laws. Four sevenths applies to constitutional interpretation statutes under the first paragraph. [Constitution, art. 66](https://www.bcn.cl/leychile/navegar?idNorma=242302) · [Law 21.535, published 27 January 2023](https://www.bcn.cl/leychile/Navegar?idNorma=1188344)

The audit passes because its fifteen semantic spot checks omit art. 66 and the theorem follows its own definition. Searching the entire article for four sevenths would also succeed. **Repair** by distinguishing the categories, binding each to its paragraph, versioning the pre-reform rule and separating voting threshold from the distinct argument about hierarchy. A 100-member chamber with 51 votes provides a separating witness for the two thresholds. Test the minimum and one vote below it in each chamber, both sides of the reform and the unaffected category. Validate the actual source date and denominator. Require the old mapping to fail this test.

### P0 · Omitted judicial facts change a financial answer

In the [Lean subtotal](../../LeyChilena/Codigos/CodigoTrabajoFiniquito.lean#L90), dismissal scenarios incorporate a judicial assumption. [The CLI](../../Main.lean#L339) explains it in JSON. The [JS function](../../web/engine/calculadoras.js#L477) defaults the judicial flag to true, while the [browser form](../../web/index.html#L147) starts unchecked and [passes false](../../web/app.js#L133). With art. 161, a 60 UF base, five full years, regular cap and prior notice, the control experiment reproduces 300 UF in service indemnity and a conditional 90 UF surcharge. Omitting the flag at JS function level gives 390, explicitly passing false gives 300, and the CLI gives 390. This reflects different scenario assumptions. [Labor Code arts. 163, 168 and 172](https://www.bcn.cl/leychile/navegar?idNorma=207436) · [Probe](probes.py)

**Repair** by distinguishing asserted ground, ordinary entitlement, hypothetical litigation and actual disposition. Record dates and provenance for the judicial outcome. Show 300 UF under the supplied ordinary assumptions and 90 UF only in the conditional scenario. For other termination grounds, check basic eligibility separately before adding service indemnity. Require consistent behavior across the CLI, web and MCP. Validate fractional months as 0–11 everywhere. Also test exactly six months plus one day, which cannot be distinguished from six months using the current whole-month input. Use actual dates or explicitly leave that boundary unresolved.

### P0 · The test claims exceed what was tested

- **110/110** matched the checked-in expected outputs. Three normative references contain URLs. None of the other **107** `referencia_real` strings contains a URL. For example, `CS-LAB-510-01` gives a generic description in place of a docket and judgment passage. The schema checks the presence of a reference and the list of open preconditions. It does not independently establish a holding, prevent leakage or verify the preconditions against evidence. Auto mode selects one output per scenario, here 107 CLI and three JS authority cases. Publish this as an engineering regression set. Reserve “blind” for a documented holdout procedure. [Fixtures](../../benchmarks/casos_ciegos_v1.json) · [Evaluator](../../scripts/run_blind_benchmark.py#L284)
- **1,000/1,000** compares CLI and JavaScript on 300 tax, 350 time and 350 termination inputs. Tax tolerance is 0.011 UTA for two values. Termination compares computed years and total centi-UF, so compensating component errors can escape. The JS generator embeds calculation code, Catala source fingerprints and optional version information. The test never runs a Catala interpreter. It also omits the unchecked judicial branch. Publish the tested fields, tolerances and seed. Add a real third run only after the Catala sources compile independently. [Comparison](../../scripts/test_differential.py) · [Generator](../../scripts/compile_catala_web.py)
- **Zero prohibited source tokens** is a source check. My [compiled audit](Audit.lean) found 150 imported modules including the root, 87,698 declarations including compiler helpers, and 2,035 theorem declarations including generated theorems. **27** theorem declarations depend on `Lean.ofReduceBool` under Lean 4.14.0, distributed across calendar (15), temporal rules (9) and bill examples (3). Across all declarations **695** fall outside the Austrian three-name list. The remaining 668 are non-theorem declarations and require separate compiler-artifact classification. They are not 668 failed proofs. The two extra source files are shard import wrappers outside the root closure. [Lean trust model](https://lean-lang.org/doc/reference/latest/Axioms) · [Current source checks](../../scripts/audit_drift.py)
- **Mutation result.** I changed `> 6` to `>= 6` in a temporary copy of the art. 163 function. Its eight existing local theorems compiled. Adding the three-year, exactly-six-month witness rejected the mutant. The correct function passed the witness. The broader [regression dataset already has this boundary](../../benchmarks/casos_ciegos_v1.json#L205). This experiment isolates proof strength inside one module. It supplies no project-wide mutation score. [Replay](probes.py)

**Repair** by making the published target and its dependency closure explicit. Prohibit new native proof shortcuts there, inspect compiled dependencies, and migrate the existing examples to ordinary decision procedures, smaller certified facts or ordinary executable regression tests where appropriate. Inspect the older compiler’s auxiliary declarations before applying Austria’s all-declaration policy. Recount after any toolchain change. Require proof obligations for each rule's positive case, exclusion, boundary, exception, missing information and at least one quantified invariant.

### P0 · Source identity and temporal coverage can silently fail

The [hash table](../../data/bcn_hashes.json) has 313 distinct instrument/article keys, including art. 177. The [CI audit](../../scripts/audit_drift.py#L257) selects only 15 rules across those keys. Without the optional corpus it uses stored snippets, and some Lean patterns match an isolated number anywhere in a file. The hash for art. 177 points to [CodigoTrabajo.lean](../../LeyChilena/Codigos/CodigoTrabajo.lean), where I found no art. 177 rule. The [generated text catalogue](../../LeyChilena/Codigos/CodigoTrabajo_Completo.lean#L120) indexes both art. 66 and art. 66 quinquies as `"66"`. Selecting the first match by number can therefore conceal a different provision. Protect suffixes, paragraph identity, transitory provisions and explicit renumberings. Distinguish complete text, truncated summaries, source changes and changes in legal effect.

Seven [historical rule keys](../../data/vigencias_historicas.json) cover 16 version rows. [Vigencia.lean](../../LeyChilena/Kernel/Vigencia.lean#L208) selects the first active match. Check nonoverlap, explicit gaps, publication versus commencement, units, transition conditions and the triggering event. For example, the JSON uses years for the administrative invalidation limit while Lean uses months. Normalize before comparing. The earlier warranty correction already distinguishes purchase date from receipt date.

I also asked for one administrative business day from **31 December 2030**. The CLI returned **1 January 2031** with no skipped holiday. Its calendar ends in 2030, while the law in force at review lists 1 January as a holiday. A supported starting date can yield an unsupported traversal. Require an explicit unavailable-calendar result whenever any visited date falls outside verified coverage, including notice shifts and final extensions. [Administrative Procedure Act, art. 25](https://www.bcn.cl/leychile/navegar?idNorma=210676&idVersion=2026-07-01) · [Law 2.977](https://www.bcn.cl/leychile/Navegar?idNorma=23639) · [Calendar](../../LeyChilena/Kernel/Calendario.lean)

### P0 · The public delivery chain has already failed

On hosted main `f671a1e`, [Lean CI succeeded](https://github.com/elcomparemaquito/ley-chilena-lean/actions/runs/48203901212), while the [Pages workflow](https://github.com/elcomparemaquito/ley-chilena-lean/actions/runs/48203901187) failed at site setup with “Not Found”. Repository metadata reported Pages disabled. Three successive nightly runs failed in incremental synchronization. The [latest examined log](https://github.com/elcomparemaquito/ley-chilena-lean/actions/runs/48868340424/job/150277685060) reported HTTP 429. See also [run 48624717976](https://github.com/elcomparemaquito/ley-chilena-lean/actions/runs/48624717976) and [run 48363267272](https://github.com/elcomparemaquito/ley-chilena-lean/actions/runs/48363267272). These are remote results for the published baseline.

The [radar](../../scripts/radar_diario_oficial.py#L85) reads BCN XML. Per-source errors can be recorded in a successful job. Git ignores the optional corpus, so a fresh runner needs a durable baseline for resume. Implement rate-aware retry, persistent checkpoints, a last-success date per source, and a completeness check over the release slice. Preserve the last reviewed version when fresh retrieval fails. Simulate 429, missing articles and partial responses before trusting automation.

The [release workflow](../../.github/workflows/docs-and-release.yml) assembles a placeholder API page, copies top-level Markdown without its full asset tree, and shares no enforced full-test dependency with the tag release. I counted 21 machine-local file links under top-level docs. Separate packaging from deployment, run the same gates on the exact tag, verify the built site's links and images, and rehearse a clean install of every distributed artifact. Configure Pages for Actions only when ready to deploy. Publish dates and review roles explicitly. The label `abogado-experto` in the [existing review](../validacion-abogado-experto.md) does not document the identity or independence of a qualified human reviewer.

## 5. Three Chilean demonstrations, three different questions

| Evidence | Question we can actually answer | Method | What remains open |
|---|---|---|---|
| Public MMDH documents | Do the listed amounts agree? | Offline browser replay with human choices scripted | Entitlement, complete account and timely availability |
| Synthetic dated history | What follows from this evidence under a narrow reading of art. 177? | Executable Lean definition and quantified theorems | Legal classification of the supplied acts, other routes and calendar coverage |
| Supreme Court, Rol 27.722-2019 | How does the court’s treatment of the ground affect an AFC offset under each reading? | Lean reconstruction of one reason in a known decision | Other conditions, amount and scope of subsequent case law |

These are **separate cases**. The public documents describe expiry of an agreed term. They provide no basis for substituting a dismissal for business needs or importing the court's findings.

### 5.1 The real PDF review

I reran the [browser test](../../scripts/test_importacion_finiquito.py) in Edge with HTTP and HTTPS requests blocked by the harness. The test reads a cropped image from the [April 2025 public MMDH settlement](../../web/ejemplos-pdf/caso-mmdh.md) by local OCR, confirms that a line labelled *Total* should serve as the net amount, and reads the calculation sheet as a second, digital document. The two voluntary-payment rows in the calculation are grouped into one. The vacation amount **CLP 353,257** and three express zeroes agree. The other ten default categories lack an independent amount in that comparison. The separate accounting voucher is available for visual inspection. It was not a third automated extraction in this test.

Given the employer's monthly base of CLP 1,599,655 and 6.625 payable days, multiplying before rounding gives 353,257.1458… pesos. Rounding once to the nearest peso reproduces the figure. A different vacation ledger or monthly base could change both documents in the same direction. To check entitlement, obtain the contract dates, vacation accrual and usage ledger, pay components and applicable calendar. To check availability, obtain evidence of the offer and the actual means to collect. The date of an accounting entry alone answers neither question. [Public file index](https://rendicion.mmdh.cl/2025/05/ADM/05.25n47/05.25n47.2/115/) · [Labor Code, arts. 67–73 and 177](https://www.bcn.cl/leychile/navegar?idNorma=207436)

The [three other inputs](../../web/ejemplos-pdf/formatos.md) are filled examples. The paper DT form yields CLP 220,000 after ignoring a repeated total. Editing its vacation amount from 60,000 to 65,000 creates a 5,000 discrepancy only after applying the draft. The reconstructed Mi DT layout yields 450,000 while excluding section subtotals. COREDUC yields 2,700,000 while excluding the base from amounts paid. Each test challenges a different error mode. These four successful runs establish repeatability on these inputs with the stated interactions. They supply no population estimate for OCR accuracy.

The [extractor](../../web/engine/extraer-finiquito.js) and [reviewer](../../web/engine/revisor-finiquito.js) are JavaScript. The reviewer already distinguishes an empty cell from an explicit zero. With “transcription complete” asserted, a missing proposal row can be treated as zero for comparison. If a reference also reads zero this can yield “matches”. Preserve the distinction in the final finding. A complete transcription means the proposal omitted the line. It does not establish that no benefit was owed. Require each finding to say whether it concerns document content, arithmetic, legal entitlement or an evidenced event.

### 5.2 A Chilean equivalent of the diagram

**Question.** For a separation already determined to fall under the ordinary in-person route, without instalments, what can be established about timely *otorgamiento* and *puesta del pago a disposición*? The worker's signature, ratification, receipt of money and an internal accounting date are distinct events. DT's explanation includes timely communication of the terms and opportunity for payment. Admission of evidence for either act needs review. [Labor Code art. 177, first paragraph](https://www.bcn.cl/leychile/navegar?idNorma=207436) · [DT on the two acts](https://www.dt.gob.cl/portal/1628/w3-article-60613.html) · [DT on communication and counting, p. 2](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2)

**Synthetic facts.** Separation is 30 April 2025. Count from the following day, exclude Sundays and statutory holidays, include ordinary Saturdays. For this finite example assume 1 May is a holiday and no other applicable holidays through 13 May. The ten days are **2, 3, 5, 6, 7, 8, 9, 10, 12 and 13 May**. Assume the first act was established on 9 May. On 14 May evidence of the second is missing. The amber terminal is selected by [the Lean program](Plazo177.lean). [May Day](https://www.dt.gob.cl/portal/1628/w3-article-95017.html)

![The selected outcome on 14 May is insufficient evidence. Timely acts, a running deadline and established omission have separate terminals.](plazo177.png)

| Change in the evidence or observation | Checked consequence |
|---|---|
| Both acts established on the final day | Both timely |
| Last day still running, one act outstanding | The period is still open |
| Next day, with no evidence for either act | Insufficient evidence |
| On 14 May, availability established on 13 May | Both timely given the first act on 9 May |
| On 14 May, reliable evidence establishes no availability through 13 May | An omission within the period is established |
| Only a later occurrence is documented | Earlier availability remains possible. The model abstains unless separately ruled out. |

**Exactly what Lean checks.** `exige_ambos` characterizes a positive conjunction. `estable` preserves a settled conjunction when only open values are refined. `no_anticipar` prevents an adverse finding while the deadline is still running. `futuro` excludes event dates beyond the observation day. `diagrama_coincide` proves the separate branching order shown in the decision tree agrees with the evaluator for all day indices and evidence constructors. `marca_unica` proves the selected phase occurs once in the terminal list. Other proofs check concrete dates, missing evidence, the equality boundary and the existing art. 163 month threshold.

**Exactly what a reviewer supplies.** A prequalified deadline, the route and an admissible account of each act as of the cutoff. `sinActoHasta` requires affirmative evidence of absence through the specified day. The test never creates it from a failed search. The finite calendar is an example. The model does not yet store when evidence was learned separately from when the event occurred. It assumes the caller has already filtered for that. Conflicting evidence must be resolved or flagged before use. The DOT labels and edges are manually authored. Graphviz rendering, actual source truth, legal validity of the finiquito and financial remedies lie outside these proofs.

**Routes to add before widening the claim.** Check the short-contract exception at 30 days, extension beyond the limit and continued work with employer knowledge. A rejected electronic proposal requires an in-person route within the original deadline or, if that deadline expired while electronic signature was pending, within the statutory maximum of three business days from rejection. Model the worker's own electronic-response clock separately. Handle instalment agreements under arts. 63 bis and 169. Track agreed and reserved subjects separately since the release is limited to matters expressly agreed and a reservation preserves payment of undisputed sums. Each branch needs direct source anchors and tests. [DT on short contracts](https://www.dt.gob.cl/portal/1628/w3-article-60618.html) · [DT on the electronic response](https://www.dt.gob.cl/portal/1628/w3-article-118108.html) · [Labor Code art. 177](https://www.bcn.cl/leychile/navegar?idNorma=207436)

### 5.3 A decided case with a dissent

I reconstructed one question from the [Fourth Chamber of Chile's Supreme Court, 9 April 2021, Rol 27.722-2019](https://www.pjud.cl/prensa-y-comunicaciones/docs/download/11264). Read with [Law 19.728 art. 13](https://www.bcn.cl/leychile/navegar?idNorma=184979&idParte=8467789), the issue is whether the judicial characterization of the art. 161(1) dismissal bars crediting the employer-funded unemployment insurance contribution against the indemnity.

- **Facts and input judgment.** Reason 3 records that the employer invoked business needs, deducted the amounts from the settlements and failed to establish the ground. The trial court found the dismissals *improcedentes*. That finding is supplied to the model.
- **Result to check.** Reason 5 reports the competing approach in Rol 23.348-2018. Reasons 6–8 explain why the majority rejected the employer's unification appeal, leaving the order to restore the deductions in place. Justice Chevesich dissented. On her reading the judicial classification affects the surcharge without defeating the offset on that ground.
- **Executable reconstruction.** [ImputacionAFC.lean](ImputacionAFC.lean) takes the reading and the judicial characterization as parameters. It asks only whether that characterization blocks the offset. The majority's conclusion about the offset is the expected result. The model does not receive it as an input.

| Judicial characterization, holding invocation fixed | Majority reading | Dissenting reading | Common conclusion if interpretation unresolved |
|---|---|---|---|
| Improper, as found in the case | Bars offset | No bar on this ground | Open |
| Proper, hypothetical | No bar on this ground | No bar on this ground | No bar on this ground |
| Unknown to the reviewer | Open | No bar on this ground | Open |

The first row replays a known distinction. The other two rows are synthetic. The common-conclusion rule is **our conservative reporting policy**. It does not change what the court decided. Lean proves that every determinate common conclusion holds under both readings. Nothing here quantifies a deduction, checks the AFC certificate, awards restitution automatically or predicts a new judgment. This small example was designed after reading the judgment. Its evidentiary value is transparency and a repeatable regression, with no claim of independent prediction. Before deployment, build a dated chain of the applicable statutory versions and later decisions, and have a Chilean labor lawyer review which reading may be presented for each period.

## 6. How to build the first publishable Chilean version

**Proposed research question.** Can a settlement reviewer retain correct, explainable findings when a record is incomplete, while reducing unsupported conclusions caused by missing facts, uncertain readings and silently chosen defaults?

**First paper.** *From a scanned finiquito to an auditable finding under Chilean labor law.* Lead with the three cases above. Describe the statutory scope and the evidence model. Present the soundness claims and witnesses. Report the evaluation below with errors, abstentions and corrections. Compare with the Austrian obligation and lease checkers. Publish the divergent judicial example and a failed mutation alongside successes. The intellectual contribution is separating what the document says, what the confirmed facts establish and what follows under an identified legal reading.

### 6.1 One release contract per question

Begin with reconciliation of the 14 categories, two art. 177 timing questions under the restricted route and the historical AFC example as a teaching case. Exclude general entitlement, a final net payable amount and live advice on signing. A question enters the public release only when each required cell below has evidence or a reviewed reason it is inapplicable.

| Record | Minimum information |
|---|---|
| Authority | Issuing body, document kind, stable URL, instrument and provision ID including suffix and paragraph, exact version, retrieval time, normalized text hash, promulgation reference, amendments and transition clauses |
| Legal question | Named act or amount, trigger and observation dates, jurisdiction, route, exclusions, assumptions, selected reading, alternative authorities, reviewer and review date |
| Evidence | Local reference to page and bounding region, original text and value, unit, OCR or digital origin, corrected value, confirmation, event date, date learned, disagreement and provenance group |
| Evaluation | Code revision, qualified Lean definition, rule version, theorem statement and dependencies, facts consumed, satisfied and unmet conditions, unanswered questions and smallest useful next piece of evidence |
| Result | Scope status, evidence status, legal consequence if established, comparison status, exact components and rounding, confidence in extraction kept separate, diagram phase and applicable sources |
| Review | Independent legal and technical dispositions, open objections, fixtures, paired mutations, public wording, date last checked and reason for any withdrawal |

For example, a Spanish result for the synthetic case could read **“Otorgamiento acreditado el 9 de mayo. El plazo venció el 13 de mayo. Falta acreditar cuándo estuvo disponible el pago. Revise la comunicación al trabajador y el medio de cobro.”** It would link to art. 177, the DT counting criterion, the reviewed facts and the diagram. A conclusion of *omisión acreditada* would need its own evidence reference. A button to mark a transcription complete must have no authority to set that flag.

**Implementation order.**

1. **Source adapter.** Store immutable snapshots or reproducible retrieval instructions, a digest and a version map. Validate uniqueness of active text in the applicable scope. Require a reviewed mapping when an amendment changes the relevant paragraph. A text change invalidates dependent results for review. A retrieval failure preserves the last checked version and date with a stale-source notice.
2. **Lean domain model.** Keep statutory applicability, established facts, legal judgments, reading and conclusion in distinct types. Represent conflicting evidence and unsupported scope above the three-valued logic. Use validated dates and scoped calendars. Require a positive witness, a negative witness, an unresolved witness where meaningful, paired boundaries and a general theorem. Check that hypotheses have an example. Avoid proving implications that can never be activated.
3. **Document and event layer.** Keep extraction as a proposed transcription. A user confirms the line, sign, unit, date and mapping, with original and corrected values visible. Allow several lines to support one concept. Keep a fact ledger separate from projected events. Recompute dependents when a correction changes a fact. Group documents by origin so an employer's two outputs never count as independent confirmation. Use local processing and avoid retaining private identifiers in public examples, logs or test output.
4. **Execution and presentation.** Prefer one Lean evaluator for confirmed structured inputs, accessible through a local executable. Keep browser-only review available. If the offline UI still computes independently, mark it as a separately tested implementation. Compare every component, reason, exclusion, uncertainty, date and unit in CI against the same confirmed input. Generate graphs from the same trace. Verify IDs, transitions, reachability, selected terminal and serialized output. Test error paths as carefully as the normal path.
5. **Review loop.** A legal reviewer starts from the underlying law and the case facts, prepares a result before seeing code or outputs, and records disagreements. A separate technical reviewer checks the proofs, negative examples, dependencies, units, frontend assumptions and claim wording. Resolve each discrepancy in the source mapping, model, data or prose. Document motivation, counterexample, fix, rerun and reviewer. Escalate unresolved readings into explicit alternatives. Disclose AI contributions and who took responsibility for legal and technical review.

### 6.2 P1 work before further legal coverage

| Extension | Facts and failure modes to address | Required discriminating test |
|---|---|---|
| Service, notice and surcharge | Contract and termination regime, eligibility, actual service dates, notice, collective terms, cap and judicial outcome | One day around each threshold, missing judgment, adjudicated branches and notice with identical pay |
| Remuneration and UF | Qualifying pay components, exclusions, variable remuneration, exact conversion and rounding authority | Same salary with different qualifying composition, either side of the cap, payment crossing a month end |
| Vacation | Accrual, use, region, service history, applicable base and projected calendar | Same employer figure with a changed ledger, weekend, holiday or variable component |
| Deductions and AFC | Statutory basis, worker versus employer amounts, certificate, judicial posture and other limits | Equal net with a wrong individual deduction, certificate missing, historical adverse ruling |
| Electronic route and reservation | Delivery, rejection, signature, expiry while pending, express agreement and reserved matters | Reject before and after the initial period expires, reserve one item and keep undisputed sums separate |
| Rights and other remedies | Protected status, contribution evidence, potential nullity, special routes and procedural deadlines | Trigger a review path even when every amount reconciles |

For example, art. 172 uses a particular UF date for the cap, the last day of the month before payment. It also specifies how to treat variable remuneration and exclusions. Supplying a salary already in centi-UF elides those decisions. In the current Lean calculation `(indem * recargoPct) / 100` on natural numbers truncates fractional centi-UF. At an indemnity of 6,001 centi-UF and a 30% rate, the exact result is 1,800.3 centi-UF and the function returns 1,800. Preserve an exact intermediate amount or justify the point and direction of rounding before claiming a peso value. [Labor Code arts. 162–173](https://www.bcn.cl/leychile/navegar?idNorma=207436) · [Computation](../../LeyChilena/Codigos/CodigoTrabajoFiniquito.lean#L110)

### 6.3 Validation design for the paper

**Freeze before evaluation.** Register the question list, exclusions, law date, code hash, sampling frame, outcomes and error definitions. Use a development set for these worked examples. Have a custodian assemble independent public or consented and de-identified records. Split by case, employer or template family and period, keeping scans and derived versions together. Reserve unseen formats. Select court holdings separately from ordinary settlements to avoid mistaking litigated cases for the population of workers. Record whether a genuine external test exists for each legal proposition. Where no suitable judgment is found, report the search and use labelled synthetic boundaries.

**Compare like with like.** Give the current and proposed evaluators identical confirmed facts on their shared scope. Compare fully specified cases with paired cases that remove a necessary fact, introduce a contradiction, change the legal version or flip a judicial assessment. Score OCR separately on the original documents with and without human correction. A baseline unable to answer a question has zero coverage there. Giving it a fabricated adverse answer would bias the comparison. Two independent legal annotations, with disagreement adjudicated or left open, provide a reference separate from the implementation.

| Outcome to publish | Denominator and safeguards |
|---|---|
| Extraction quality | Precision and recall per concept and exact signed amount, total accuracy, correction count and time by format, before and after confirmation. Include misses, duplicates and scans requiring manual entry. |
| Legal reliability | Unsupported determinate answers divided by all determinate answers, plus absolute count over all in-scope questions. Report false assurances and false accusations separately. |
| Usefulness | Determinate results over eligible questions, open results by cause, fraction of genuinely decidable questions answered correctly, and next evidence requested. Always abstaining must be visible. |
| Source fidelity | Reviewed provision-version-question links over all in scope, including missing or stale sources. Report the independent review sample and every finding by severity. |
| Specification strength | Detected viable, non-equivalent mutants over all such mutants, separated by proofs, cases and interface tests. Report surviving examples and justify excluded mutants. |
| Reproducibility | Build, published artifact and browser results at the same revision, with failures, skipped tests and toolchain versions. |

Choose sample size from an explicit risk tolerance. For illustration, with zero observed errors in **independent representative** Bernoulli trials, the exact one-sided 95% upper bound is `1 − 0.05^(1/n)`. It takes 299 such trials to bring this bound below 1%. The formula follows by solving `(1 − p)^n = 0.05`. Repeated rows from one settlement, handpicked cases and generated vectors do not qualify as independent sampled decisions. With clustered records, report uncertainty at the case or employer level. A small pilot can publish all case-level errors without asserting a national error rate.

### 6.4 Release decisions and sequencing

| Milestone | Accountable role | Evidence required to move forward |
|---|---|---|
| 1. Truthful baseline | Maintainer | Correct or explicitly exclude each P0 domain. Change the [README](../../README.md) and public labels to distinguish source inventories, formal properties, scenarios and comparisons. Reproduce each defect before repair and keep its regression test. |
| 2. Auditable research slice | Legal lead and Lean maintainer | Every published question has the evidence record in §6.1. Each disputed choice has a witness or explicit exclusion. No unresolved high-impact contradiction or unreviewed proof dependency in the released slice. Verify the case replays independently. |
| 3. Reproducible research preview | Release engineer | Clean pinned build, complete offline fixture suite, checked diagram and site links, stable source snapshot, reviewed publication rights and redaction, versioned paper, data notes, AI disclosure, checksums and correction process. A static research archive can be released even if a live update service remains excluded. |
| 4. Evaluated public reviewer | Legal and product leads | Independent evaluation with prespecified acceptance criteria and published results. All known harmful false assurances resolved or their scope disabled. Verified escalation and correction paths, calendar and source freshness checks, browser parity, user comprehension of open results and monitoring tested end to end. |

**Suggested release language after milestone 3.** “This research prototype compares confirmed settlement entries and explores selected consequences under stated Chilean labor-law assumptions. Its Lean proofs cover the identified definitions and inputs. The accompanying materials show which facts were supplied, where a different interpretation changes the answer and which items still require review.”

The present branch contains useful examples for milestone 1 and two small experiments toward milestone 2. A preprint describing the audit can report negative findings today. A release claiming that the reviewer has been legally validated would be premature.

## Appendix · Reproduce the observations

Use the Chilean product files at `51a2981457a3e29d950780c21f3d2f5db941cc8b` with this `docs/austria` directory present. Run from the repository root. The measured environment was Windows with Lean 4.14.0, Python 3.11.4 and Node 22.14.0. The Austrian source targets Lean 4.37.0-rc1. Its build evidence comes from the pinned workflow linked above. Scripts in this folder are separate from the product build.

```sh
lake build
lake build leychilena
python -X utf8 scripts/audit_drift.py --ci
python -X utf8 scripts/run_blind_benchmark.py
python -X utf8 scripts/test_differential.py
python -X utf8 scripts/test_cli_plazos.py
python -X utf8 -m unittest discover -s mcp/tests
node --test web/tests/test_web_engine.mjs web/tests/test_revisor_finiquito.mjs web/tests/test_extraer_finiquito.mjs
python -X utf8 scripts/test_importacion_finiquito.py --channel msedge
```

| Local check | Observed |
|---|---|
| Library, CLI | Both built |
| Source audit | 15/15 checks, 6,623 known IDs. See §4 for the limits. |
| Existing regression set | 110/110 expected outputs, 29/29 listed precondition checks |
| CLI versus JS | 1,000/1,000 at the tested tolerances and fields, seed 20260918 |
| Deadline CLI | 57/57 |
| Web unit tests | 28 passed |
| MCP | 17 passed, one skipped with optional corpus unavailable |
| Offline Edge via Playwright | Three filled examples, the edit control and the real cropped scan with digital comparison passed |

The browser command needs Python Playwright and Edge. With Playwright Chromium installed, omit `--channel msedge`. The test intercepts network requests in the page. It does not constitute a general privacy or security audit.

```sh
python -X utf8 docs/austria/inventory.py
lake env lean docs/austria/Audit.lean
python -X utf8 docs/austria/probes.py
lake env lean docs/austria/ImputacionAFC.lean
lake env lean --run docs/austria/Plazo177.lean
```

Supply the extracted [Austrian source tree at 01b55a1](https://github.com/haraldschilly/austrian-law-lean/tree/01b55a126981116341587efce60e694d9adef009) as the optional first argument to [inventory.py](inventory.py) to repeat the cross-project counts. [Audit.lean](Audit.lean) lists dependencies and prints the quorum witness. [probes.py](probes.py) prints the calendar horizon and the three judicial flag outcomes. It invokes Lean on a temporary file. The final inner invocation **should** fail on the deliberately incorrect mutation. The outer script succeeds after recognizing the expected failure. The AFC command prints the three conclusions from the actual fact pattern. The last command writes DOT to standard output.

To recreate the diagram in a UTF-8 shell with Graphviz installed, run these commands from the root. The distributed image used the Graphviz WebAssembly renderer and SVG rasterization. Fonts and spacing can vary by platform.

```sh
lake env lean --run docs/austria/Plazo177.lean > plazo177.dot
dot -Tpng -Gdpi=144 plazo177.dot -o plazo177.png
```

**Authorship and limitations.** This assessment and its experimental Lean and Python files were prepared with an AI coding assistant. It draws on the cited paper, source snapshots, official legal materials, compiled observations and the existing document fixtures. No independent Chilean legal sign-off, external peer review, new representative dataset or production deployment is represented here.

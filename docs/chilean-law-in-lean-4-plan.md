# Chilean Law in Lean 4

**Proposed research and release plan**

12 December 2026. Planning baseline `fc3dbd9`. First implementation cycle of 12 working weeks, followed by three months of expansion subject to the results.

**Implementation update, 12 December 2026.** See the [0.3 delivery and release register](investigacion/v3/README.md) for results. The baseline below records the pre-execution state. The three Catala drafts have since run. The 297 UF comparison now separates the amounts from judicial evidence. Use 0.3 for timing work because 0.2 missed conflicts involving partial certificates. Technical replay by an independent person and legal assessment remain open.

**Supplement 0.3.1.** The [administrative transition experiment](investigacion/v3_1/README.md) separately records the procedure start, evidence of effective notification and the review cutoff. The [execution register](investigacion/v3_1/ejecucion.md) distinguishes local replay from independent review. The reference study and paper 0.3 retain their historical scope.

**Open research edition 0.4.** The [technical report](investigacion/v4/informe.md) and [reproduction guide](investigacion/v4/README.md) describe a single-act correspondence theorem, a finite reference model for two questions, targeted mutations, synthetic PDF tests and an offline workshop. The source package can be reproduced without Git history or private files. The prior studies retain their original scope. Independent technical replay and legal assessment are still pending. This track supports education and research with synthetic data.

## 1. The vision

**Combine mathematical proof, executable legislation and reasoning from incomplete evidence.** A lawyer should be able to trace a calculation to a statutory paragraph, a researcher should be able to check the properties of the rule, and a person reading a case report should know which conclusions their documents support.

| Approach | Question it answers | Role in Chilean Law in Lean 4 |
| --- | --- | --- |
| **Lean 4** | What follows for every input satisfying the stated assumptions? | Keep the legal kernel and reference rules in Lean. Prove properties, expose competing interpretations and preserve counterexamples. |
| **Catala** | How does each paragraph, including its exceptions, contribute to the calculation? | Write selected rules alongside the Spanish legal text so lawyers can inspect them. Execute those specifications independently and compare them with Lean. |
| **Our evidence model** | Which assumptions does this file support at the review date? | Use the evidence logic developed in Lean to distinguish supported facts, missing records and contradictions. Show what additional evidence could change the finding. |

Consider a worker asking whether a dismissal surcharge belongs in a settlement. Catala can show where the surcharge enters the calculation. Lean can prove that the base scenario excludes it. The evidence model can identify whether the file establishes the qualifying judicial decision. If that fact remains open, the report can still show the financial effect of the hypothetical scenario and explain what is missing.

### What we will build first

Build an open library that answers specific questions about Chilean law from dated rules and stated facts. Give every conclusion a source, an explanation of the evidence, a precise scope and a way to reproduce it. Keep the finiquito reviewer as the first application people can try.

The first public demonstration should take five minutes. A visitor sees a settlement that balances, learns why the payment date is still open, supplies the missing evidence and sees the answer change. Then the visitor opens an administrative filing with a dated receipt. The same evidence logic works with a different actor, calendar and legal consequence. A researcher can follow both answers to the source versions, assumptions, Lean definitions, tests and objections.

**Success at week 12** means a maintainer can reproduce two distinct applications of one shared evidence model, a Chilean lawyer can challenge a particular premise, and a reader can see which conclusions remain unreviewed. A public release depends on the checks in section 8. Calendar dates alone never confer review status.

### What we should publish under the name

| Audience | First useful deliverable | How to judge it |
| --- | --- | --- |
| Workers and advisers | Spanish-language settlement comparison and an explanation of the timing evidence | A user can distinguish matching amounts from proof of payment and name the next useful document. |
| Chilean lawyers | A case report with sources, event dates, disputed facts and alternative readings | A reviewer can isolate a disagreement without reading Lean. |
| Researchers | English paper, Spanish abstract, pinned proofs, examples, counterexamples and build instructions | An independent reader can regenerate the principal tables and identify the assumptions of each theorem. |
| Developers | Importable Lean modules, a versioned JSON format and a small example client | A second application can use the shared model without importing employment law. |

Use **Ley Chilena en Lean 4** in Spanish and **Chilean Law in Lean 4** in English. Keep the existing repository, package paths and CLI commands stable. The first paragraph should explain the library. Put the finiquito demo directly below it. Publish the current scope and limitations beside the examples.

## 2. Evidence we have today

| Asset | Current boundary | Decision |
| --- | --- | --- |
| [General Lean modules](../LeyChilena.lean) and [CLI](../Main.lean) | Calendars, historical applicability, rules, tax calculations, limitation scenarios and other models have different depths. | Inventory the questions that run. Report text, code, proofs and independent review separately. |
| [Catala drafts](../catala/) for tax, compensation and deadlines | The [browser generator](../scripts/compile_catala_web.py) records source fingerprints and emits JavaScript from a template. The existing 1,000 comparisons exercise Lean and JavaScript only. | Record compilation, execution and comparison separately for each Catala specification. |
| [Offline finiquito pilot](piloto-finiquito.md) | Human-confirmed PDF entries and separate timing inputs. Browser code and OCR are outside the Lean proof. The public scan is a development example. | Preserve it as a regression fixture. Keep accounting, evidence and entitlement separate. |
| [Labour timing model](../LeyChilena/Codigos/Plazo177.lean) and [administrative experiment](investigacion/v1/Transferencia.lean) | The experiment imports labour code. Conflicting and missing evidence can both become open. | Extract only shared operations. Preserve a distinct explanation of conflict without changing the meaning of the original result. |
| [Completion theorem](investigacion/v1/Completaciones.lean) | Six determinate and three open patterns in a model with two binary acts and accurate observed facts. | Carry the theorem forward through the refactor. Publish its assumptions beside the result. |
| [Study register](investigacion/v1/registro.json) and [paper draft](investigacion/v1/paper.md) | Twenty synthetic tasks with no independent opinions yet. Four tasks use a manual filter before computation. | Preserve the exact study and the private inputs. Record the manual decisions as human work. |
| [Source inventory](../data/bcn_hashes.json) | The baseline has 313 article hashes and 6,623 identifiers. An XML refresh returned HTTP 401. | Verify the small set of released provisions first. Keep a record of any historical version that could not be established. |

The paper measures product commit `4a9736a` and the study materials were committed in `fc3dbd9`. Keep those two references separate. The older [product roadmap](roadmap-producto-final.md) describes a stage before the current CLI and reviewer. Treat its counts as historical. Preserve the original study files under `docs/investigacion/v1`. Put subsequent studies in a new directory.

## 3. What to learn from Austria

The [Austrian paper](https://aixiv.online/abs/2612.02726) connects versioned law, executable models, interpretation, diagrams and applications. The [AP 200 review](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/reviews/2026-12-11-ap200.md) also records how an invalid chronology can survive a model. Our [comparative audit](austria/README.md) explains the source snapshots and the original Chilean findings.

| Practice | Chilean implementation | Failure it must expose |
| --- | --- | --- |
| Identify the operative law | Record provision, paragraph, consolidated version, amending act, transition, official locator and normalized text hash. | A current text is silently applied to an older event. |
| Model the actor and act | Define trigger, required act, beneficiary, calendar, exceptions and consequence per question. | A receipt date is mistaken for a filing date or a payment order for available funds. |
| Expose interpretation | Record a chosen reading, alternatives, deciding authority and a witness on which readings diverge. | A disputed interpretation is hidden in a default Boolean. |
| Connect explanation to computation | Generate the report and highlighted diagram state from the same evaluated case. Check every state and link. | A correct calculation is paired with an inconsistent graph or misleading label. |
| Challenge the specification | Write a disconfirming case, deliberately change the rule and retain the failure or surviving change. | Tests only repeat the implementation's assumptions. |
| Separate review roles | Preserve independent legal readings, technical checks and the maintainer's release decision. | A successful build is presented as a legal opinion. |

Our research contribution is to formalize what can be concluded from a partial record at a specified date. The manuscript should also explain the limit of that idea. A conflict between two legal interpretations may survive a complete record. The [historical AFC reconstruction](austria/ImputacionAFC.lean) is the first example.

## 4. Choose questions that test different capabilities

The identifiers below are proposed planning labels. Keep any existing identifiers as aliases when moving code. Each row has its own status, scope, tests and reviewer.

| Order | Question | New capability required | First exclusion or challenge |
| --- | --- | --- | --- |
| 1. LAB-AMT | Which confirmed settlement entries differ from their supporting amounts? | Exact signed money, missing versus zero, totals and shared document origins | No conclusion about entitlement or advice on signing. Two discrepancies can cancel in the total. |
| 2. LAB-177 | Were the instrument and payment availability established within the ordinary period? | Two required acts, evidence at a cutoff and a working-day calendar | Route out short contracts, electronic rejection and instalments. Test communication and access separately from a payroll instruction. |
| 3. ADM-59 | Is timely receipt of an ordinary reconsideration request established? | A different actor, one act, effective notification and a different calendar | Unknown notification or potentially special procedure prevents a categorical answer. No adjudication of the merits. |
| 4. CON-21 | Which warranty period could apply, and is the claim within that period under the stated assumptions? | Separate purchase and receipt dates, transition rules and calendar months | Begin with ordinary durable goods. Escalate disputed deterioration, repairs, suspension, perishable goods and competing warranties until reviewed. |
| 5. TAX-123 | Does a tax-specific reconsideration route displace the ordinary route for this act? | General and special law, eligibility and priority | If the act is unclassified, report the missing classification. Do not calculate a judicial deadline from this result. |
| 6. TAX-52 | What amount follows from a specified income tax scale and a confirmed taxable base for a named year? | Numerical result, units, versioned brackets, rounding and traceable arithmetic | Exclude determination of taxable income, credits, special regimes and final tax liability. |

### Sources to verify for each release

- **Labour.** [Labour Code, Article 177](https://www.bcn.cl/leychile/navegar?idNorma=207436) and [Dirección del Trabajo, Ord. 596, p. 2](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2). Keep the administrative interpretation and statutory text separately identified.
- **Administrative.** [Law 19,880, Articles 1, 25, 45–47 and 59](https://www.bcn.cl/leychile/navegar?idNorma=210676). Establish which regime and notification rules apply before counting.
- **Consumer.** [Consolidated Law 19,496, Articles 20–21](https://www.bcn.cl/leychile/navegar?idNorma=1160403) and [Law 21,398, fifth transitional article](https://www.bcn.cl/leychile/navegar?idNorma=1170464). The transition and the start of the period are separate questions.
- **Tax.** [Tax Code, Articles 123 bis and 124](https://www.bcn.cl/leychile/navegar?idNorma=6374) and [Income Tax Law, Article 52](https://www.bcn.cl/leychile/navegar?idNorma=6368). Obtain the relevant year's official SII material before testing monetary examples.

These are research starting points. Each operational interpretation needs a case-date version check. The first paper can proceed with labour and administrative law. The consumer and tax work should test its generality in a follow-up study.

## 5. Implementation sequence

### A shared case record

Start with one actionable finding per question. Store the following information in the smallest record that both applications can use.

| Record | Required content |
| --- | --- |
| Question and authority | Stable question ID, domain, rule version, legal effective dates, territorial scope, source identifiers, amendments, interpretation and exclusions |
| Evidence | Opaque local source ID, page or paragraph, origin group, asserted fact, event date, date learned, raw and corrected values, unit, confirmation and conflict |
| Applicability | Applicable, excluded or unresolved, with the condition that controls the decision. A missing trigger is different from an expired period. |
| Finding | Typed value such as a date, amount or answer about an act. Preserve pending, insufficient evidence, conflict, unsupported version and out-of-scope reasons. |
| Explanation | Facts used and ignored, alternative readings, calculation steps, the next piece of evidence that could change the answer and the limits of the result |
| Reproduction | Source and calendar hashes, code revision, Lean definition and theorem, implementation that actually ran, tests, reviewers, objections and last check |

Keep raw records local. The reproducible public examples use synthetic or authorized redacted evidence. Provide a human-readable Spanish report and a versioned JSON export. The export should omit document contents and personal identifiers by default.

### Six engineering decisions

1. **Extract, then prove equivalence.** Move the general evidence operations into a proposed `LeyChilena/Kernel/Evidencia.lean`. Keep wrappers for the old labour interface. Prove equality on its supported single-record inputs and check the existing outcomes. Prove that an additional conflict explanation maps back to the old open value.
2. **Separate the clocks.** Track the date selecting the law, the triggering event, the date of performance, the date a record became known and the review cutoff. Use validated dates at the boundary. A future record cannot change an earlier result or cause an earlier rejection.
3. **Make exceptions auditable.** The existing [rule evaluator](../LeyChilena/Kernel/Reglas.lean) can return the same empty result when a rule is inapplicable or defeated. Add an explanation for the selected questions. Preserve unknown facts as unknown. Extend [version selection](../LeyChilena/Kernel/Vigencia.lean) to flag missing or overlapping applicable intervals before issuing a finding.
4. **Keep domain dependencies one-way.** Labour and administrative modules import the kernel. The kernel imports neither. Promote the March experiment into a new administrative module. Put evidence extraction and user confirmation outside the formal evaluator. Keep the original research path reproducible on its frozen commit.
5. **Name the executing engine.** Lean is the reference implementation for specified legal rules. The browser currently runs JavaScript. Compare the full findings on shared cases, including reasons and excluded inputs. A mismatch blocks that interface for the question. The document comparison stays labelled as a JavaScript calculation until separately formalized.
6. **Use Catala selectively.** Start with calculations where a second, paragraph-by-paragraph reading could expose a hidden assumption. Share the operative text, input definitions, units and test cases. Derive each implementation separately. Keep the shared evidence model in Lean and pass confirmed facts or explicitly labelled scenarios to the calculators. When outputs differ, preserve the smallest example and review the legal premise before changing either program.

### First comparison of legal assumptions

The [Catala employment draft](../catala/codigo_trabajo_finiquito.catala_en) expects a subtotal of **1,377 UF** for a salary of 120 UF, fourteen years of service, no prior notice and an Article 161 dismissal. It selects the surcharge from the dismissal category alone. The [Lean calculation](../LeyChilena/Codigos/CodigoTrabajoFiniquito.lean) returned **1,080 UF** in the base scenario and **1,377 UF** in the explicit Article 168 simulation. The Catala figure is a written test expectation. Execution remains pending.

Keep the 297 UF difference as a regression case. Test the base calculation, an explicitly requested simulation and a file missing the judicial decision. A reviewer should be able to tell why the amounts differ and whether the file supports the premise. Agreement on the arithmetic alone cannot settle that question.

### A worked acceptance test

Use the March 2026 research example. With effective notification on 6 March and a receipt dated 13 March that enters the file on 16 March, the review on 14 March remains open. The review on 16 March can recognize timely filing under the specified general procedure. Now change one input at a time.

| Change | Required behavior |
| --- | --- |
| Remove the receipt | Keep the act unresolved and request evidence of receipt. |
| Add a contradictory certificate | Mark a conflict and preserve both references. |
| Supply a future record describing a date before notification | The earlier assessment stays unchanged, including its scope status. |
| Replace the notification date with the date printed on an unserved act | Do not silently start the clock. |
| Identify the act as potentially subject to a tax-specific procedure | Stop the ordinary calculation until classification is resolved. |
| Keep the duration at five days but substitute the labour calendar | The control changes from 13 to 12 March. Label this a calendar experiment, never a five-day labour entitlement. |

## 6. The first 12 working weeks

The plan assumes one full-time technical maintainer, part-time research and interface support, and independent reviewers recruited separately. Workweeks begin when capacity is available. The schedule is a proposal. Legal review depends on reviewer availability.

| Week | Owner | Deliverable | Check before moving on |
| --- | --- | --- | --- |
| 1 | Maintainer and study coordinator | Protect the frozen study, reproduce the paper, inventory actual user entry points and draft the three initial question records. | Original reviewer packets match the registered hashes. No private answer or identifier appears in a public bundle. |
| 2 | Research lead and legal lead | Prepare a source dossier for each timing question. Start separate legal readings once participation and distribution are authorized. | Each reading has an official locator, version status, unresolved issues and a contrasting case. |
| 3 | Lean maintainer | Extract evidence types and the single-record evaluator. | Old labour inputs replay unchanged. No domain import from the kernel. |
| 4 | Lean maintainer and technical reviewer | Prove completion behavior, cutoff isolation and negative-evidence requirements. Add conflict handling. | Existing nine patterns pass. Chronology, missing-evidence and boundary mutations are detected. |
| 5 | Maintainer and interface engineer | Migrate the labour timing result and add an evidence trace for each act. | Existing 83 accepted and six rejected timing scenarios pass. The real scan and three development templates still work offline. |
| 6 | Administrative specialist and maintainer | Implement the general reconsideration application with manual structured inputs and a JSON report. | The same kernel runs without labour imports. Missing notification, special routes and calendar boundaries have explicit outcomes. |
| 7 | Interface engineer | Add a Spanish case view for both domains, source links and state diagrams driven by findings. | Users can see why an answer is open and which evidence would change it. All illustrated states have replay fixtures. |
| 8 | Technical reviewer | Compare reference and browser outputs, add paired tests and audit compiled dependencies. | No unexplained mismatch on the release suite. Publish any surviving mutation and affected question. |
| 9 | Study coordinator | Close paired responses if available, adjudicate disagreements, then reveal the frozen predictions. | No later code changes are scored as original predictions. Missing assessments stay pending. |
| 10 | Research lead | Draft paper 0.2 in a new directory. Separate formal results, software tests, expert judgments and unresolved questions. | Each table regenerates or identifies its human source. All known failures and manual filters are reported. |
| 11 | Independent technical reviewer | Rebuild from a clean checkout, test offline artifacts, examine licensing, redaction, stale links and change detection. | Record the environment and hashes. Demonstrate withdrawal of one affected question while the other remains usable. |
| 12 | Maintainer and legal lead | Decide separately on the research archive, paper and each user-facing question. | Apply section 8. Publish only approved material after authorization. If review is delayed, prepare a methods-only candidate. |

### Parallel Catala research track

Start the comparison alongside the first paper. The research lead owns the experiment with part-time support. If capacity is limited, defer the comparison and protect the first paper's schedule. The early tax experiment tests feasibility. The broader TAX-52 evaluation remains scheduled for month 6.

Use the [Catala paper](https://arxiv.org/abs/2103.03198) and the [language guide to definitions and exceptions](https://book.catala-lang.org/en/5-4-definitions-exceptions.html) to design the comparison. Record separately what the compiler guarantees, what we prove about a particular rule and what a lawyer confirms about the interpretation.

| Period | Work | Evidence to retain |
| --- | --- | --- |
| Weeks 1–2 | Pin the official toolchain and try to compile and run all three drafts in a clean environment. | Versions, commands, diagnostics and a verified status for each file. |
| Weeks 3–6 | Implement one year's ordinary [Article 52 income tax scale](../catala/dl824_art52_igc.catala_en) independently in Catala. | A lawyer-readable specification, bracket boundaries, units, rounding choices and independently calculated examples. |
| Weeks 7–8 | Run the same inputs through Catala, Lean and the browser implementation. | Per-bracket and total differences, rejected inputs and the smallest case reproducing each discrepancy. |
| Weeks 9–12 | Review the surcharge example and design a separate study of how lawyers inspect both representations. | A record of disputed premises and a review protocol kept separate from the frozen 20-case pilot. |
| Months 4–6 | Measure exception handling, errors found during review and effort to update an amended rule. | A decision on which calculations justify maintaining a second implementation and which properties merit an equivalence proof. |

### First five workdays

| Day | Work item | Output |
| --- | --- | --- |
| 1 | Rebuild `fc3dbd9`, verify the private replay, back up the protected study material and record the toolchain. | Signed-off baseline checklist, with unresolved items visible. |
| 2 | Map CLI, browser and MCP entry points to which code actually runs. Identify obsolete descriptions in earlier roadmaps. | A capability table and proposed bilingual landing page. |
| 3 | Draft LAB-AMT, LAB-177 and ADM-59 in a proposed `docs/preguntas/` directory. | Three reviewable records, each with one positive, one adverse and one incomplete example. |
| 4 | Resolve version provenance through official alternatives where available, recording uncertainty. Confirm reviewer roles and prepare individual invitations. | Source dossiers and a private assignment log. |
| 5 | Agree on the shared case format using one labour and one administrative example. List the properties that must survive migration. | Two JSON fixtures, expected explanations and a refactor checklist. |

### Dependencies and checkpoints

Three pieces of work can start together. Reproduction protects the existing results, legal research determines which dates and routes can be supported, and the technical work identifies what both applications share. Keep the study coordinator independent of engineering decisions about expected answers.

| Checkpoint | Evidence needed | Decision if it fails |
| --- | --- | --- |
| End of week 2 | The study replays, three question records exist, all missing version checks have owners. | Repair the baseline first. Continue source work without promoting an unverified rule. |
| End of week 4 | The new module has no domain imports. The old supported inputs agree. The cutoff and completion properties compile. | Retain the existing evaluator and document a counterexample before trying another abstraction. |
| End of week 6 | Both domains run through one shared implementation. Each can reject its own unsupported inputs. | Narrow the second question or split out domain-specific logic. Do not start a third domain. |
| End of week 8 | Shared examples agree across every advertised interface. Every open result explains what is missing or disputed. | Withhold the failing interface and keep the tested version available for research. |
| End of week 12 | Each proposed public claim has a named technical owner, review status, reproducible artifact and withdrawal path. | Release only the parts that satisfy the corresponding conditions in section 8, subject to authorization. |

## 7. Validation while engineering proceeds

Use the existing [coordination protocol](investigacion/v1/protocolo.md). Two independent readers per specialty are proposed. A third person adjudicates material disagreements when needed. Keep the paper, software predictions and other reviewers' responses out of the reading packets until the human reference is fixed.

1. **Preserve the original experiment.** The labour packet contains 12 timing cases and four amount tasks. The administrative packet contains four timing cases. The forms collect 71 and 16 structured fields respectively. These fields are correlated. Report paired variants together.
2. **Evaluate interpretation separately from execution.** Review the selection of the regime, facts, dates and sources before comparing computed outputs. Give the four manual filters their own results. Do not award the software credit for a human exclusion.
3. **Report both risk and usefulness.** Count unsupported favorable and adverse answers separately, incorrect dates, missed exceptions, decided questions left open, and reviewer disagreement. Report numerators and denominators per task. Keep unresolved human disagreement distinct from a supported finding that facts are unknown.
4. **Prepare a second study on unseen files.** A custodian independent of development should reserve authorized, anonymized files by employer, case and document family. Exclude all development examples and their derivatives. Prespecify sample size from acceptable risk and clustering. Report raw extraction, corrections, sign and amount errors, timing and legal findings separately.
5. **Test comprehension.** Ask participants what the result establishes, what it leaves open, which source supports it and what to obtain next. If users read an amount match as a recommendation to sign, revise the report and test again before public use.

### Capacity and contingencies

The engineering budget is approximately 60 maintainer-days. Reserve 12 for integration, unexpected failures and release work. A first estimate for each labour reviewer is 4–8 hours and for each administrative reviewer 1–3 hours, plus adjudication. These are planning estimates to refine in recruitment. Separate case custody and technical review from rule authorship.

If staffing is limited, defer the new browser view and ship the second example to researchers through the CLI. If reviewers are unavailable, keep the validation section pending. If official version evidence is incomplete, omit the legal determination for affected dates and publish the research limitation. A new domain never takes priority over correcting a harmful result.

## 8. Release decisions and safeguards

| Deliverable | Minimum evidence | What prevents release |
| --- | --- | --- |
| Research library and examples | Clean pinned build, source and proof inventory, tested examples, reproducible artifact and licenses, disclosed assumptions and AI contributions | Unreproducible result, private material, unresolved distribution rights or advertised proofs without support |
| Methods paper | Independent technical replay, traceable tables, negative results, scope and source limitations, authorship and approval | Unsupported legal or empirical claim. Publish pending review as pending if no external results exist. |
| Catala comparison | Reproducible runs of every named implementation, common inputs, recorded differences and explicit limits | Missing execution evidence or claims of general equivalence based only on matching examples |
| Reviewed question | Exact operative authority, checked interpretation, documented alternatives, human and technical dispositions, boundary tests and a correction path | Unresolved material disagreement, wrong regime, harmful unsupported determination or decision-changing deadline error |
| Public document workflow | Reviewed questions plus unseen-file assessment, usable abstention messages, data handling review, tested updates and safe withdrawal | Only development fixtures, unverified document handling or a known misleading result. Keep unsupported features disabled. |

Maintain a public status table with separate columns for source version, execution, proved property, interface tests, independent legal assessment and release decision. Show the date checked and known limits. A count of theorems, stored articles or matched scenarios is never a percentage of Chilean law verified.

When a source or calendar changes, identify dependent questions, suspend affected current claims, preserve historical reproductions and open a review. After an incident, retain the failing case in anonymized form when permitted, correct the rule, rerun paired tests, record the reviewer decision and publish a changelog. An offline copy must show its snapshot date and where to check for corrections.

### Publication strategy

**Paper 1 — Chilean Law in Lean 4.** Publish the evidence model, its formal properties and the labour and administrative applications when their research checks pass. Catala can remain related work while its independent implementation is under evaluation.

**Paper 2 — Executable and Provable Legislation.** Compare Lean and Catala on selected Chilean tax and employment rules. Test whether lawyers can locate missing conditions, how each implementation responds to deliberate errors and how much work an amendment requires. Review prior work on Catala verification and translation before claiming novelty. Distinguish agreement on tested cases from a proof covering a specified input domain.

## 9. Months four through six

| Period | Experiment | Exit test |
| --- | --- | --- |
| Month 4 | Consumer guarantee timing using [Law 19,496](../LeyChilena/Leyes/Ley19496.lean) and the existing version selector. | Different purchase and delivery dates, historical transition, month-end, leap day, missing receipt and unknown exceptions. Replace elapsed whole-month inputs with tested date calculations before presenting a deadline. |
| Month 5 | Tax reconsideration using [the Tax Code module](../LeyChilena/Codigos/CodigoTributario.lean). Compare ordinary and special routes on the same dates. | Independently justify the classification and trigger. Changing the type of act must change the route when appropriate. A constant for the number of days is insufficient. |
| Month 6 | Income tax scale using [DL 824](../LeyChilena/Leyes/DL824_LIR.lean). | Verify a selected year's table, units, every threshold on both sides, monotonicity and rounding against independent examples. Show the calculation separately from any final liability. |

**Decision at six months.** Retain shared abstractions that worked in multiple domains. Keep special rules in their own modules. If the common model handles timing well but numerical reasoning needs a different representation, maintain two small libraries connected by provenance and reporting. The project earns its broader name when new applications can reuse the checked parts and expose the legal choices that remain their own.

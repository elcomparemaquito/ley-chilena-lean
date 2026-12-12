# What can a legal file establish?

**Evidence, deadlines and partial information in Chilean law with Lean 4**

*Research draft 0.1, 12 December 2026. Ley Chilena en Lean 4 project. Author list and affiliations pending confirmation.*

## Abstract

A settlement and an employer’s worksheet can agree to the peso while leaving the date of payment unresolved. We study how a legal program should answer a narrower question. Given a stated interpretation, a cutoff date and a partial record, which findings survive every admissible way of completing the missing facts?

We model the timing of two acts under Article 177 of the Chilean Labour Code. For a conjunction of two binary facts, Lean proves that the evaluator returns exactly the outcomes compatible with the visible evidence. Across nine evidence patterns, it settles six and leaves three open. Treating every unknown as a failure produces three adverse answers that a compatible history would reverse. Requiring all facts before answering settles only four patterns.

We then use the same evidence evaluator for a filing under Chilean administrative procedure. This comparison distinguishes the computation of a deadline from proof of a timely act. A separate Lean experiment records when each item entered the file. The experiments assess specified models. Independent legal assessment and tests on unseen documents remain pending.

## Resumen

Un finiquito puede cuadrar con la planilla del empleador y dejar abierta la fecha en que el dinero estuvo disponible. Estudiamos qué conclusiones se sostienen al completar de todas las formas compatibles los hechos faltantes. En nueve combinaciones, seis admiten una respuesta definida y tres requieren más información. Una segunda aplicación examina la oportunidad de una reposición administrativa. La prueba formal depende de la interpretación elegida y de la clasificación de cada antecedente.

**Keywords**  Computational law, Lean 4, Chile, evidence, partial information, statutory time limits.

---

# 1. From a provision to a question

A reviewer has a scanned settlement, a calculation and a payment voucher. Four amounts match. Can the reviewer tell a worker that the employer made the funds available on time? The documents could be genuine and the arithmetic exact in two histories with opposite answers. In one, the worker could collect on the due date. In the other, an internal instruction was recorded but funds remained inaccessible.

The primary unit of this study is a question tied to a provision, a version, an interpretation and a file at a date. Our first question concerns two employer acts. Our second concerns a filing by a person challenging an administrative act. We ask which operations can be reused and where a new legal judgment is indispensable.

## 1.1 Methodological starting point

Schilly and collaborators describe a Lean library that records Austrian statutory versions, distinguishes interpretive choices, tests obligations with event histories and links formal results to human-readable reports [1]. In their § 918 ABGB example, a date, a performance history, a grace period and evaluative conditions jointly determine what a diagram may show. Their review exposes a chronology problem. A grace period ending before the original due date can still yield a positive result in the model [2]. We take that failure seriously. A correct computation on an inadmissible history can still mislead the reader.

L4 makes the timing of contractual events operational [3]. Catala makes statutory computations executable and gives lawyers and programmers a common representation of rules [4]. Our narrower question starts one step earlier. Which claims about those events may a program safely consume from an incomplete file? We use Lean for the consequences of explicit premises. We retain the text, the legal reading and the classification of the evidence as separate objects of review.

## 1.2 Three claims to test

First, every definite answer must survive every compatible completion in the specified model. Second, evidence received later must leave the earlier assessment unchanged. Third, a rule for evaluating evidence should transfer to another domain even when its calendar, actor and legal consequence change. The first two are formal claims. The third is a design claim tested by a second construction.

---

# 2. Evidence and the cutoff date

Let D be the last eligible day and C the observation date. Each item has a source, an asserted date t and a date k on which it became available to the reviewer. Dates are ordered civil dates. Comparing their integer keys preserves order for valid inputs. Subtracting those keys would not measure elapsed days.

## 2.1 From an item to an answer

For each act we ask whether it occurred by D. The answer Y records support for timely performance. N requires evidence excluding performance throughout the window. The symbol ? preserves both possibilities. We treat the due date itself as still open for a negative finding. A later positive record alone cannot exclude an earlier occurrence. This is a conservative review convention for a date-only model.

| Evidence supplied | Conditions for a definite answer | Value |
| --- | --- | --- |
| Occurrence on t | t ≤ D and t ≤ k ≤ C | Y |
| Absence through the end of t | D < C and D ≤ t ≤ k ≤ C | N |
| All other cases | Neither condition is established | ? |

For a single eligible record the prototype uses the act date and assumes a human selected evidence already known at C. The research extension adds k and a list of records. If timely performance and its exclusion are both supported, the extension returns ? and the reviewer records the conflict separately. This discards information about why the result is open. An explicit conflict status in the interface is a priority for further work.

## 2.2 A claim the machine can check

The extension proves that inserting a record with k after C cannot alter the answer at C. It also proves that every N has a supporting item asserting absence, with the required date order. These theorems quantify over normalized inputs. They cannot establish that the item is genuine, complete or legally sufficient.

The input boundary matters. A payment order created on Monday could be received by a bank on Tuesday and become collectible on Wednesday. Only a justified mapping to the event under review can determine which date to use. If no such mapping is defensible, the record stays open.

## 2.3 A failed first implementation

Our initial administrative adapter checked every date before considering when the record arrived. With a 6 March notification, a 14 March review and an empty file, the answer was open. Adding a record dated 5 March but received on 16 March invalidated the earlier review. We now restrict the chronology check to evidence visible at the cutoff. The theorem sin_filtracion covers the adapter, including its rejection path.

---

# 3. What missing evidence changes

Assume the period has expired. Each of two required acts was either timely or not. A visible fact is accurate and no further relation between the facts is assumed. For an observation v, let S(Y) = {1}, S(N) = {0} and S(?) = {0, 1}. The target is the conjunction of the two facts. Its set of possible values is obtained by taking all pairs in S(a) × S(b).

**Proposition 1.** For all observations a, b and every Boolean z, z belongs to the interpretation of the program’s answer if and only if some compatible pair of facts has conjunction z. The proof considers the three observations for each input and both values of z. The machine-checked statement imports the same function used by the labour evaluator.

## 3.1 Comparison with two decision rules

The first alternative treats every unobserved act as a failure. The second requires both observations before answering. In the table, each cell lists the study rule, the first alternative and the second alternative, in that order.

| First act / second act | Y | N | ? |
| --- | --- | --- | --- |
| Y | Y Y Y | N N N | ? N ? |
| N | N N N | N N N | N N ? |
| ? | ? N ? | N N ? | ? N ? |

| Rule | Definite | Open | Unsupported definite |
| --- | --- | --- | --- |
| Compatible completions | 6 | 3 | 0 |
| Unknown becomes failure | 9 | 0 | 3 |
| Require both observations | 4 | 5 | 0 |

A single established failure settles the conjunction even when the other act is unknown. In contrast, one confirmed act and one unknown admit opposite outcomes. The three unsupported findings are possible false accusations. Frequencies here count logical patterns exactly once each. They estimate neither the prevalence of incomplete files nor a real-world error rate. Dependencies between acts, unreliable testimony or competing legal readings require a richer model.

**Corollary.** If the evaluator leaves a case open, both a timely and an untimely joint history exist. Under these assumptions, a rule that resolves more patterns must exclude at least one compatible history. This is an upper bound on definite answers in the model. A reviewer can move beyond it by supplying new evidence or defending a narrower set of possible histories.

---

# 4. A settlement can balance and still be open

Article 177 frames the ordinary timing question around the employer granting the settlement and making payment available within ten working days after separation [5]. We restrict the example to an ordinary in-person route, a contract longer than thirty days and no instalments. We follow the Dirección del Trabajo on the start date and Saturdays [6]. Timely communication and practical access matter when classifying an item as evidence of availability.

## 4.1 Observed document comparison

A public April 2025 settlement from the Museo de la Memoria y los Derechos Humanos supplies a cropped scan. An employer simulation supplies the comparison. The extract retains the amount lines while removing identifying fields [7]. The reviewer proposes values, accepts corrections and compares confirmed entries. Voluntary indemnity combines two zero rows on the calculation side.

| Confirmed item | Settlement (CLP) | Calculation (CLP) |
| --- | --- | --- |
| Years of service | 0 | 0 |
| Pay in lieu of notice | 0 | 0 |
| Outstanding vacation | 353,257 | 353,257 |
| Voluntary indemnity | 0 | 0 |

Both documents originate with the employer. A matching amount does not independently establish the vacation balance, pay base or payment date. A debit voucher also requires a factual link to the worker’s ability to collect. This example was used in development and is excluded from independent evaluation.

## 4.2 Separate hypothetical reconstruction

Suppose separation occurred on 30 April 2025, the instrument was granted on 9 May, and only national holidays apply. The counted May dates are 2, 3, 5, 6, 7, 8, 9, 10, 12 and 13. At a 14 May review, the evidence about availability alone distinguishes the three outcomes below. These dates do not reconstruct the worker’s actual history.

| Evidence available on 14 May | Finding on the two acts |
| --- | --- |
| Funds collectible on 13 May | Both timely |
| No adequate record of availability | Unresolved |
| No availability by any means through 13 May | Timely performance excluded |

---

# 5. What transfers to administrative law?

Consider an ordinary request for reconsideration under Law 19,880, Article 59. Assume the general regime applies, effective personal notification is established, and the claimant files with the issuing body. We exclude special regimes, extensions and disputed electronic filing times. Article 25 supplies the counting rule. Saturdays, Sundays and holidays are excluded [8]. The relevant act is now effective filing. Failure to establish a timely filing says nothing by itself about the merits of the challenge.

## 5.1 A calendar control

Use Friday 6 March 2026 as the trigger. The first two rows hold the duration at five days to isolate Saturday. The first is a counterfactual control. Only the last row uses the labour rule’s actual ten-day duration.

| Regime | Eligible dates in March | Last day |
| --- | --- | --- |
| Labour calendar, five-day control | 7, 9, 10, 11, 12 | 12 March |
| Administrative reconsideration | 9, 10, 11, 12, 13 | 13 March |
| Ordinary settlement | 7, 9, 10, 11, 12, 13, 14, 16, 17, 18 | 18 March |

Suppose a receipt establishing filing on 13 March enters the file on 16 March. The figure shows the same facts at two observation dates. The filing date stays fixed. The reviewer’s evidence changes.

![Figure 1. One filing and two observation dates](timeline.svg)

An independent record excluding any filing through 13 March would instead support N on 16 March. If both records appear and neither can be preferred, the result returns to ?. Earlier definite conclusions remain stable only under consistent refinements. Adding a contradiction falls outside that assumption.

## 5.2 Limits of reuse

The extension reuses a single evidence function from the labour module. It changes the trigger, calendar, number of required events and meaning of the result. This is a research adapter. The public-facing document reader has no administrative intake or independent verification of notice. The existing CLI can compute a period from a supplied date.

---

# 6. Testing the limits of the claim

## 6.1 An interpretive counterexample

In a decision of 9 April 2021, the Chilean Supreme Court considered an employer’s unemployment insurance offset when the asserted dismissal ground was held improper [9]. Our reconstruction holds that finding fixed. The majority treats it as a bar to the offset. The dissent would not let that reason alone bar it. A result common to both readings remains open. Other prerequisites and the amount are outside this reconstruction.

Here more documents cannot by themselves resolve which reading to adopt. An open answer can reflect a disputed legal premise even when the record is complete. The court example tests one historical distinction. It provides no estimate of predictive accuracy or statement of current uniform doctrine.

## 6.2 Technical checks at the frozen baseline

| Local check | Observation | What the check establishes |
| --- | --- | --- |
| Lean dependencies | 2,097 declarations | No theorem outside the stated axiom policy |
| Known scenarios | 110 of 110 | Agreement with stored expectations |
| Lean and JavaScript | 1,000 of 1,000 | Agreement on tested fields within tolerance |
| Article 177 interfaces | 83 accepted, 6 rejected | Matching outcomes on selected inputs |
| Deliberate mutations | 4 of 4 rejected | A witness detects each specified change |

The dependency count includes compiler-generated theorems. The audit permits propositional extensionality, classical choice and quotient soundness. Another 621 declarations outside that policy were not theorem declarations. We make no claim that the full executable, optical reader, browser or source pipeline has been formally verified.

The mutations changed a seniority threshold, a constitutional quorum, the inclusion of the last day and the treatment of unknown evidence. In the last mutation, a missing record could trigger an adverse answer. The rejection of four selected changes leaves many possible errors untested, including unreliable source classifications and omitted exceptions.

## 6.3 External validity

A single cropped scan and three filled templates offer little evidence about handwritten or degraded files. The browser implements its own calculations. Agreement between programs can preserve a shared error. Neither those comparisons nor the formal proof validates the legal interpretation.

---

# 7. A protocol for independent assessment

We prepared 20 synthetic tasks in two Spanish-language packets. Twelve concern settlement timing, four reconcile amounts and four test administrative filing. Two reviewers per specialty should work separately and record the source, version, decisive item, date of knowledge and grounds for uncertainty. They can challenge the scope or categories. The forms provide no model answers. The team that designed the tasks has seen them. A blinded reader does not turn these materials into an unseen population sample.

## 7.1 Outcomes and stopping conditions

Before revealing machine predictions, retain original answers and adjudicate disagreements or mark them unresolved. Record unsupported favorable and adverse determinations separately, both as counts and relative to determinate answers. Also report the share of eligible questions answered and the number of decidable questions left open. Count coupled variants by family when summarizing independence. Report monetary signs and sums separately from legal conclusions.

Treat any unsupported harmful conclusion as a reason to correct or disable the affected route before wider use. A later study should reserve authorized new document families, conceal predictions from annotators and score raw extraction separately from corrected inputs. No independent opinions or performance estimates from such a sample are reported here.

## 7.2 Reproduction and disclosure

The frozen Chilean product is commit 4a9736a28f1a52f07a67e3a20e4d10deebd6b382, built with Lean 4.14.0. The accompanying research directory adds the completion theorem and the dated-evidence adapter. The differential suite uses seed 20260918 with 300 tax, 350 time and 350 settlement inputs. Two tax fields allow 0.011 annual tax units. The scripts compare Lean and JavaScript. They do not run an independent Catala implementation.

An AI coding assistant helped draft this paper, construct examples, implement proofs and run checks. Human authorship, independent legal review, permissions for redistributing source material and a final check of statutory versions remain to be confirmed. This draft contains no personal details from the settlement.

## 7.3 Conclusion

The reusable unit is a dated question about a specific act. A document can support that question, contradict another source or leave a gap. The next empirical test is whether independent reviewers agree on those classifications and can identify the same missing evidence without seeing the program’s answer.

---

# Sources and reproducibility

The links identify the readings used in the study. Chilean consolidated texts are live sources. Reviewers must confirm the operative version for each event. Last technical review on 12 December 2026.

[1] Harald Schilly and collaborators. [Austrian Law in Lean 4](https://aixiv.online/abs/2612.02726), aiXiv 2612.02726, v5, 11 December 2026. See the sections on obligations, statutory sources and review.

[2] Austrian Law Lean. [Model of delay under § 918 ABGB](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/AustrianLawLean/ABGB/Verzug.lean) and [semantic review AP 200](https://github.com/haraldschilly/austrian-law-lean/blob/01b55a126981116341587efce60e694d9adef009/reviews/2026-12-11-ap200.md), finding 2. Snapshot 01b55a1. See also [RIS, ABGB § 918](https://www.ris.bka.gv.at/NormDokument.wxe?Abfrage=Bundesnormen&FassungVom=2026-11-10&Gesetzesnummer=10001622&Paragraf=918).

[3] Seng Joe Watt, Oliver Goodenough and Meng Weng Wong. [Deontics and Time in Contracts](https://ink.library.smu.edu.sg/sol_research/4367/), JURIX 2023, pp. 119-124.

[4] Denis Merigoux, Nicolas Chataing and Jonathan Protzenko. [Catala, A Programming Language for the Law](https://arxiv.org/abs/2103.03198), 2021, arXiv 2103.03198.

[5] Chile, Biblioteca del Congreso Nacional. [Código del Trabajo, DFL 1](https://www.bcn.cl/leychile/navegar?idNorma=207436), Article 177, first paragraph and provisions on electronic rejection and short contracts.

[6] Dirección del Trabajo. [Ord. 596](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2), 21 April 2023, p. 2, and [timing guidance](https://www.dt.gob.cl/portal/1628/w3-article-60613.html). For local and national holidays see [Law 20,768](https://www.bcn.cl/leychile/Navegar?idNorma=1065534) and [Law 20,148](https://www.bcn.cl/leychile/Navegar?idNorma=257080).

[7] Fundación Museo de la Memoria y los Derechos Humanos. [May 2025 public account, file 115](https://rendicion.mmdh.cl/2025/05/ADM/05.25n47/05.25n47.2/115/). Local redacted scan, clause 2, employer simulation pp. 1-2 and voucher 261. See the project’s case notes for transformations.

[8] Chile, Biblioteca del Congreso Nacional. [Law 19,880](https://www.bcn.cl/leychile/navegar?idNorma=210676), Articles 1, 25 and 59, first paragraph. Review notification separately under Articles 45-47.

[9] Corte Suprema de Chile, Fourth Chamber. [Rol 27.722-2019](https://www.pjud.cl/prensa-y-comunicaciones/docs/download/11264), 9 April 2021, reasons 3 and 5-8, dissent 4. See [Law 19,728, Article 13](https://www.bcn.cl/leychile/navegar?idNorma=184979&idParte=8467789).

## Research files

Completaciones.lean contains the propositions and table counts. Transferencia.lean contains the date filters and filing example. The accompanying README lists build commands and the distinction between the original reviewer and these experiments. The Spanish protocol and the checksum register identify the material prepared for independent assessment.

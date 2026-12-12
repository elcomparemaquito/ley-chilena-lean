# What can a legal file establish?

## Evidence and deadlines in Chilean law with Lean 4

Research manuscript 0.3 | 12 December 2026 | Authors and affiliations pending

### Abstract

A receipt can establish a timely filing even when the reviewer first sees it after the deadline. A missing receipt, in contrast, cannot establish that nobody filed. We formalize this distinction in Lean 4 and use it to compare an employment settlement requiring two acts with an administrative petition requiring one. The model separates the date of an act, the date its record becomes known and the review cutoff. It preserves conflicting evidence as a separate explanation for an open conclusion.

For two partially observed acts, we prove that the three-valued conjunction admits precisely the Boolean results obtainable by completing the observations. We also prove a cutoff property for the record evaluator and test the calendar and reporting implementations on 461 paired examples. A second suite exercises conflicts over dates. A comparison with Catala and JavaScript isolates a missing premise worth 297 UF in an employment scenario. We connect both conditional amounts to a separate assessment of the judicial evidence. All experimental inputs are development examples. Legal validation, independent technical reproduction and prospective assessment remain open.

### 1. A decision with two dates

Assume effective notification of an administrative act on Friday 6 March 2026. The act is subject to ordinary reconsideration under Chilean Law 19,880. The model counts five administrative working days starting the next day. The fifth is Friday 13 March. A receipt dated 13 March enters the file on 16 March. What could the file establish on 14 March?

| Review cutoff | Records available | Finding under the model |
| --- | --- | --- |
| 13 March | No receipt | The last day is still open |
| 14 March | No receipt | Evidence is insufficient |
| 16 March | Receipt dated 13 March | Timely receipt established |
| 16 March | Receipt and contrary certificate | Conflict requires review |

Table 1. The final row adds an independent certificate of absence through the deadline. The earlier rows hold the history fixed. The calendar and the legal assumptions come from the stated scenario. The receipt does not establish the petition's merits.

---

# From legal sources to observations

### 2. Comparative method

Schilly and collaborators [1] connect Austrian statutory sources, event histories, interpretive choices and proofs. In their example under section 918(1) ABGB, a performance deadline and an additional period divide the history into branches. Whether an evaluative condition such as the appropriateness of that period holds requires further judgment. We adopt the separation of events from legal assessments. The Chilean experiments use their own predicates and sources.

The additional distinction here concerns what a file makes observable. A complete history and a reviewer's information need not change together. A late receipt can change the latter while leaving the event and its deadline fixed. For each question we specify the route, trigger, relevant observations, calendar and exclusions before interpreting the output. No claim of priority over other formalizations is made.

### 2.1 Employment settlement

Article 177 of the Labour Code [2] supplies two separate objects of inquiry. We require evidence of the instrument and evidence that payment was made available. The ordinary in-person scenario counts ten working days after separation. The Saturday convention follows the Dirección del Trabajo [3]. It is an administrative reading. A payroll instruction alone does not resolve whether the recipient had access. Short contracts, electronic procedures and instalments leave this model.

### 2.2 Administrative reconsideration

Articles 1, 25 and 59 of Law 19,880 [4] motivate a second route. The effective date of notification is supplied after review of the applicable service rules. The receiving authority and the general procedure are assumptions. A possible special route blocks automatic reliance on the ordinary five days. For the same 6 March trigger, substituting a calendar that counts Saturday yields 12 March. This is a controlled calendar contrast only.

| Dimension | Employment | Administration |
| --- | --- | --- |
| Trigger | Separation | Effective notification |
| Relevant acts | Instrument and access | Receipt of petition |
| Saturday | Counts unless a holiday | Excluded |

### 2.3 Provenance and version limits

The record format CL-1 identifies a source, page and origin group with local integers. A reviewer confirms the assertion. A group shared by two records warns against treating copies as independent corroboration. The edition distinguishes local article digests from hashes of normalized text visible on the official site. Exact historical versions and changes to applicable procedures require human checks. The snapshot date bounds the supported examples.

---

# What Lean proves

### 3. Semantics of incomplete files

Let v be the inclusive deadline, c the review date, t the date asserted by a record and k the date it became known. For a well-formed observation, t is at most k. At a given cutoff, the record contributes only when k is at most c. An observed act contributes Y if it occurred by v. A certificate that the act was absent through t contributes N only if t reaches v and c is strictly later than v. Other records contribute U. A record of a late act alone leaves an earlier act possible.

Per act, positive evidence alone gives Y and negative evidence alone gives N. With neither, the value is U. With both, the value is also U and the report preserves the conflict and both references. A separate check also flags a dated act contradicted by a certificate of absence through that date, even when the certificate falls short of the deadline. This presumes the same act and observation period.

### 3.1 Completions and conjunction

The admissible completions of Y, N and U are respectively true alone, false alone and both truth values. For each pair of observations and each Boolean result z, exacto proves an equivalence. The result z is compatible with the conjunction precisely when one can independently complete both observations so their ordinary conjunction equals z. Indeterminado characterizes the case where both results remain possible.

| First act | Second Y | Second N | Second U |
| --- | --- | --- | --- |
| Y | Y | N | U |
| N | N | N | N |
| U | U | N | U |

Table 2. Nine patterns by exhaustive case analysis. Independence of the possible assignments matters. Shared legal or factual constraints on the two completions would require a stronger model.

Consider an unobserved instrument and an observed timely payment. There is a completion in which the instrument was granted in time and one in which it was not. If instead a source establishes the absence of timely payment, neither completion establishes both acts. A negative conclusion about the conjunction can therefore be warranted without evidence about the instrument.

### 3.2 Boundaries of the claim

The theorem sin_filtracion preserves the result under a future insertion. Conserva_observacion covers a legacy singleton. Contradiccion_amerita_revision forces a conflict for a visible contrary pair. The report gives conflicts review priority even if another required act has a negative vote. The conjunction theorem concerns logical values. It does not prove the reporting policy, calendar completeness, legal classification or the reliability of the record.

---

# Adversarial checks and transfers

### 4. Experiments in the development environment

We ran Lean 4.14.0, Node 22 and Catala 1.3.2. The browser runs JavaScript. A command-line harness compares the full structured findings of both deadline implementations, including the selected route, dates, acts, retained records and rejection reasons. The suite repeats each input with a future record asserting an event before the trigger. Such a record must have no effect even on earlier input rejection.

| Check | Observed result | Reproduction source |
| --- | --- | --- |
| CL-1 deadlines | 461 pairs matched | test_expediente.py |
| Previous labour interface | 83 cases and 6 rejections | test_plazo177.py |
| Signed line differences | 100 combinations matched | test_cotejo.py |
| Conflicts, privacy and cutoff | 790 pairs matched | test_evidencia.py |
| Judicial premise and amounts | 335 case files matched | test_premisa168.py |
| Deliberate rule changes | 6 detected out of 6 | probes.py |
| Compiled theorem declarations | 0 outside policy in 2,221 | Audit.lean |

Table 3. The deadline suite has 41 explicit controls and 420 calendar variations before pairing. It supplies software regression evidence. A shared error in the calendar can escape detection. Mutation checks target the six-month employment boundary, a legislative quorum, deadline inclusion, missing evidence, the date learned and a contradiction on the same day.

A counterexample in version 0.2 motivated the second suite. A filing on 10 March appeared timely despite a record denying any filing through 11 March. Neither a partial absence nor a still-open deadline excuses that conflict. We now compare observed histories before using the votes. Future rows with a valid later knowledge date are projected out before decoding other fields.

### 4.1 Trust boundary

The compiled audit allows propext, Classical.choice and Quot.sound for theorem dependencies. Of 88,924 declarations, 740 outside the theorem set fall outside that policy. Generated helpers are included in these counts. Neither the parser nor the deployed browser obtains a general correctness guarantee from the theorem audit. The release checks the individual dependencies and runs executable comparisons separately.

### 4.2 Further applications

For durable goods we model purchase as selecting the version and receipt as starting a calendar-month interval [5]. Holding delivery fixed on 1 April 2022, purchases on 23 and 24 March select three and six months respectively. Month-end tests include leap years. This transition reading awaits review. In a separate tax route, an act already qualified under Article 124 selects a thirty-day administrative model [6]. The example computes no judicial deadline. These probes test transfer beyond employment.

---

# A missing premise worth 297 UF

### 5. Executable comparison

Catala expresses defaults and exceptions alongside legal prose [7]. We ran the interpreter on three specifications after correcting syntax rejected by version 1.3.2. With only the syntax repaired, the employment draft applied a surcharge on the basis of a dismissal category. This exposed a modeling choice hidden by the original written expectation. In the revised experiment the judicial scenario requires explicit selection.

Assume a monthly salary of 120 UF, fourteen complete years, the ordinary caps, no advance notice and an Article 161 dismissal [2]. The capped monthly amount is 90 UF. Eleven months yield 990 UF and the notice component contributes 90 UF. A simulated 30 percent increment on 990 UF adds 297 UF. The existence and content of any judicial decision must be independently established.

| Scenario | Increment | Subtotal |
| --- | --- | --- |
| Ordinary base calculation | 0 UF | 1,080 UF |
| Explicit Article 168 simulation | 297 UF | 1,377 UF |

Table 4. The comparison file records six employment vectors in ten-thousandths of UF. The displayed pair changes one premise. The subtotal excludes other settlement entries. A missing judgment cannot be inferred from the category or from agreement among programs.

### 5.1 From judgments to evidence

We vary the date a ruling enters the file, confirmation of the reading and the reported outcome. Without a ruling, support remains open. Opposite readings trigger review. The theorem exige_fallo requires a confirmed affirmative reading available by the cutoff to support the premise. The six monetary cases are checked against the executable comparison. Both conditional amounts remain visible regardless of the evidence.

### 5.2 Scale arithmetic

The ordinary Article 52 scale for tax year 2026 [8] supplies a second comparison. The implementations agreed on each of eight bracket contributions, the rate and total for 30 inputs. The sample includes one thousandth of a UTA on both sides of each threshold and each threshold itself. A separate check uses the SII peso table with factors and rebates, with a UTA of 834,504 CLP and exact fractions before peso rounding. The Lean scale is monotone for natural inputs in thousandths of a UTA. This is a property of the scale, before credits or final assessment.

For instance, an income of 13.501 UTA exceeds the initial threshold by 0.001 UTA. Multiplication by 4 percent yields 0.00004 UTA. An interface rounding to two decimals before comparison would conceal the difference from zero. We compare the integer 400 in units of one ten-millionth of a UTA and the rational output 1/25000 directly.

All thirteen embedded Catala examples ran. The calendar draft classifies individual days only. The compared programs share sources and design discussions. Agreement on the samples cannot establish independent legal correctness or equivalence on all inputs.

---

# Validation and reproducibility

### 6. What remains unknown

The frozen study has 12 employment timing files, four amount tasks and four administrative timing files. Four manual scope decisions must be reported separately. The 71 employment and 16 administrative response fields are correlated. No external judgments have been received. Consequently there is no estimate of legal accuracy, user comprehension or performance on unseen files.

A local development exercise read four entries in a redacted public settlement and a related employer calculation [9]. Their net amount was 353,257 CLP. A common employer origin limits corroboration. The demonstration and three filled templates were used during development. Export tests cover page references, human corrections and exclusion of file names, free text and original readings by default. They cannot serve as a held-out evaluation. The distribution omits these files.

Two independent readers per specialty should classify the route, timing and evidence before software predictions are opened. Report unsupported favorable and adverse findings separately, alongside incorrect dates, missed exceptions and avoidable abstentions. An independent custodian should reserve new anonymized cases by employer and document family. The study protocol must address source authorization, clustering, corrections and withdrawal. The 27 new examples in the methods archive are public development fixtures and must stay out of future blind evaluation. The paper awaits an independent technical replay and approval of authorship.

### Reproduction and disclosures

The methods archive includes Lean sources, scripts and comparison data. Run scripts/verificar_producto.py from the extracted root. The technical baseline is 3aead2c. The original validation design remains at fc3dbd9. Gemini and Codex assisted with implementation. Codex assisted with these experiments and this manuscript. Human responsibility for final claims, authorship and approval remains pending.

### References and linked authorities

[1] Schilly and collaborators. [Austrian Law in Lean 4](https://aixiv.online/abs/2612.02726). See the model of delay under section 918 ABGB.

[2] Chile. [Labour Code](https://www.bcn.cl/leychile/navegar?idNorma=207436), arts. 162, 163, 168, 172 and 177.

[3] Dirección del Trabajo. [Ord. 596](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2), 21 April 2023, p. 2.

[4] Chile. [Law 19,880](https://www.bcn.cl/leychile/navegar?idNorma=210676), arts. 1, 25, 45 to 47 and 59.

[5] Chile. [Law 19,496](https://www.bcn.cl/leychile/navegar?idNorma=1160403), arts. 20 and 21. [Law 21,398](https://www.bcn.cl/leychile/navegar?idNorma=1170464), transitional art. 5. [Civil Code](https://www.bcn.cl/leychile/navegar?idNorma=172986), art. 48.

[6] Chile. [Tax Code](https://www.bcn.cl/leychile/navegar?idNorma=6374), arts. 10, 123 bis and 124. [SII filing guidance](https://www.sii.cl/servicios_online/docs/informacionRAV.pdf).

[7] Merigoux, Chataing and Protzenko. [Catala, A Programming Language for the Law](https://arxiv.org/abs/2103.03198), 2021.

[8] Chile. [DL 824](https://www.bcn.cl/leychile/navegar?idNorma=6368), art. 52. SII. [Ordinary scale for 2026](https://www.sii.cl/valores_y_fechas/renta/2026/personas_naturales.html).

[9] Fundación Museo de la Memoria y los Derechos Humanos. May 2025 public account, file 115. Settlement clause 2 and employer calculation, pp. 1-2. Development notes in web/ejemplos-pdf/caso-mmdh.md.

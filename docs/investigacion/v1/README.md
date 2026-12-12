# What can a legal file establish?

[Editable manuscript](paper.md) and [independent review protocol in Spanish](protocolo.md), draft 0.1 of 12 December 2026. This directory accompanies the [Austrian comparison](../../austria/README.md). The Chilean product being measured is pinned at `4a9736a28f1a52f07a67e3a20e4d10deebd6b382`. Neither research experiment changes the deployed behavior of the PDF reader.

## The general question

What follows from a versioned rule and the evidence actually available on a particular day? This question occurs in multiple domains. A labour settlement provides a useful first application because three sources of failure can be distinguished in one file. Extraction may misread a figure, a comparison may miss offsetting errors and a legal inference may use documentary agreement to stand in for timely performance.

| Layer | Settlement | Administrative reconsideration |
| --- | --- | --- |
| Source | Labour Code, Art. 177, ordinary first paragraph | Law 19,880, Arts. 1, 25, 59, general procedure only |
| Trigger to establish | Effective separation | Effective notification |
| Legal actor and facts | Employer grants the instrument and makes payment available | Applicant files with issuing body |
| Calendar | Ten eligible days, including non-holiday Saturdays | Five eligible days, excluding Saturdays |
| Evidence operation | One evaluation per act, then conjunction | One evaluation for receipt, recorded by date of knowledge |
| What stays outside | Entitlement, release, electronic rejection, instalments and short contracts | Proof of valid notice, special regimes, extensions, electronic time and merits |
| Implementation | Offline PDF assistant, separate JavaScript and Lean checks of confirmed inputs | Calendar CLI plus research-only Lean experiment |

The [CLI](../../../Main.lean) also exposes income tax calculations, limitation scenarios, historical applicability and administrative silence. The [library root](../../../LeyChilena.lean) imports additional fields with varying depth. A statutory inventory, a runnable calculator and a verified property are three different claims. A useful next transfer test would deliberately change the unit from days to months and challenge version selection in consumer law. No consumer document review is claimed here.

## What Lean checks

- [Completaciones.lean](Completaciones.lean) imports the existing `Plazo177.ambos` and proves that its denotation is the exact set of possible conjunction outcomes. The controlled comparison covers all nine patterns of partial binary observation. The alternative policies are defined in the file. They are synthetic comparators.
- [Transferencia.lean](Transferencia.lean) imports the same `Plazo177.evaluar`. It introduces the date evidence became known and records a conflict as open. Its `sin_filtracion` theorem includes early rejection of inadmissible dates. The chronology mutation is reproduced by [verificar.py](verificar.py). The new adapter assumes well-formed civil date keys, effective notice and appropriate attribution of evidence. The human rationale, document reference and source quality are outside the formal value.
- [Plazo177.lean](../../../LeyChilena/Codigos/Plazo177.lean) remains the product model. Its tests for the May example, phase explanation and historical offset example are in [the audit directory](../../austria/README.md). The figure in the paper is a schematic rendering of the March example. The renderer checks the nine individual table entries against Lean. It does not prove that the diagram or legal prose is accurate.

## Source record

The electronic [Labour Code](https://www.bcn.cl/leychile/navegar?idNorma=207436) and [Law 19,880](https://www.bcn.cl/leychile/navegar?idNorma=210676) were consulted on 12 December 2026. The identifiers below refer to normalized article hashes already stored in [the local inventory](../../../data/bcn_hashes.json). They are not new hashes of the live HTML or certified historical texts. The XML export returned HTTP 401 on review. Check the precise historical version, provision identifier, amendments, transitions and exceptions against the effective date of every case before reporting independent legal validity.

| Source identifier | Locator | SHA-256 recorded for this study |
| --- | --- | --- |
| BCN 207436 | Article 177 | b0e49f0163c27cae7adb49ff184cfeb7045e318f1d3e0b3a5dd1c22db00e715f |
| BCN 210676 | Article 25 | bc72f2556890ec59e2994f86550fd8d8ba2e2b0a646fe844667ebc2c6f05176e |
| BCN 210676 | Article 59 | 724ef592596b6e3b87062e21ed324fa9d989dc5d7002a8b0eba87c2f544b76df |
| [DT Ord. 596](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2) | PDF bytes, 21 April 2023, p. 2 | a43fd2271e6397bfa672d48bae9beb345dd5f616592cc84c80a7b70182abffe2 |

Article 177 contains separate paths and exceptions. The labour study does not decide their consequences. Review the administrative law's subsidiarity provision before applying its calendar. Calendar tests use the local data in [feriados_chile.json](../../../data/feriados_chile.json). The [case notes](../../../web/ejemplos-pdf/caso-mmdh.md) document the development scan and linked source file. The [judicial model](../../austria/ImputacionAFC.lean) is a limited reconstruction using an already known judgment.

## Reproduction from the repository root

Use the pinned Lean toolchain, Python 3.11 and Node.js. ReportLab 4.4.9 was used to build the PDFs. The independent browser check uses Playwright and locally installed Edge. The first block reproduces the research experiments. The second reproduces the product observations.

```sh
lake build leychilena
lake env lean docs/investigacion/v1/Completaciones.lean
lake env lean docs/investigacion/v1/Transferencia.lean
python -X utf8 docs/investigacion/v1/publicar.py --paper
python -X utf8 docs/investigacion/v1/verificar.py
python -X utf8 docs/investigacion/v1/prueba_formularios.py --channel msedge
```

```sh
lake env lean docs/austria/Audit.lean
lake env lean docs/austria/ImputacionAFC.lean
lake env lean --run docs/austria/Plazo177.lean
python -X utf8 docs/austria/probes.py
python -X utf8 scripts/test_differential.py
python -X utf8 scripts/run_blind_benchmark.py
python -X utf8 scripts/test_plazo177.py
python -X utf8 scripts/preview.py
python -X utf8 scripts/test_importacion_finiquito.py --channel msedge --paquete
```

The PDF is written to `output/pdf/Chilean-law-in-Lean.pdf`. The shareable packets are `output/revisores/laboral.zip` and `output/revisores/administrativo.zip`. The builder works locally and transmits nothing. Each packet has only a booklet and a standalone response form. Distribute the appropriate packet in isolation. The paper and the research source tree would reveal assumptions to reviewers.

The [register](registro.json) pins the UTF-8 sources with LF line endings and exact ZIP bytes for this round. Check the original packet hashes before distributing a rebuilt copy. Font, compression or renderer versions can affect byte-level reproducibility. Avoid editing an issued study in place. Version the next round separately and preserve objections and corrections.

## Private material and disclosure

The local coordinator keeps the manual input classification and machine hypotheses outside Git, with their hashes in the register. The optional command `python -X utf8 docs/investigacion/v1/verificar.py --privado` replays them locally. It compares the original CLI on nine labour files, the research adapter on three administrative files, and JavaScript on four amount tasks. Four other files have an explicit human scope or trigger decision before computation. The classifications are contestable. No scores against external labels exist.

The case data, examples, draft and code were prepared with AI assistance. The Spanish protocol distinguishes these materials from a later, separately held sample of real documents. The source record and checksum register are a local freeze, with no independent time attestation.

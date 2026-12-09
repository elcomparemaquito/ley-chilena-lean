## Descripción del Cambio

- **Norma(s) / Módulo(s) afectado(s):** <!-- Ej. Ley N° 19.880 Art. 53 (`idNorma: 210676`) -->
- **Tipo de cambio:**
  - [ ] Nueva formalización / ampliación Nivel B (estrictamente aditiva)
  - [ ] Actualización por reforma legal o cambio de vigencia (*point-in-time*)
  - [ ] Corrección de discordancia jurídica o caso de benchmark
  - [ ] Mejora técnica (CLI / MCP / Web / CI / Scripts)

## Trazabilidad BCN y Supuestos Jurídicos

- **URL(s) BCN verificada(s):** `https://www.bcn.cl/leychile/navegar?idNorma=...`
- **Revisión *lex specialis* y precondiciones abiertas:** <!-- Ej. NGA CT, Art. 14 A N° 9 LIR, error manifiesto, mínimo 1 año Art. 163 CT -->

## Checklist Obligatorio Pre-Merge

- [ ] `lake build` y `lake build leychilena` exitosos (**0** `sorry`, **0** `axiom`)
- [ ] `lake exe leychilena auditar-boletin --demo --json` y `python scripts/audit_drift.py --ci` (`EXIT=0`)
- [ ] `python -m unittest discover -s mcp/tests -v` (todos en verde)
- [ ] `node web/tests/test_web_engine.mjs` y `python scripts/test_differential.py` (`0` discrepancias)
- [ ] `python scripts/run_blind_benchmark.py` (precisión ≥ 95% y 100% explicitud en precondiciones abiertas)
- [ ] Revisión dual (*técnica + jurídica*) solicitada según `.github/CODEOWNERS`

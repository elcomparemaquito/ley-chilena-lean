# Ley Chilena en Lean 4 (`ley-chilena-lean` — v1.0.0)

Proyecto de código abierto para la **formalización, verificación y auditoría de la legislación chilena en Lean 4**, inspirado en [Lexifina](https://github.com/lexifina) y [Catala](https://catala-lang.org). Combina ingesta oficial de BCN / Ley Chile y [`lexifina/chile-law`](https://github.com/lexifina/chile-law) con demostraciones formales en Lean 4, especificaciones en Catala, calculadoras web 100% client-side, un servidor MCP para agentes de IA y un benchmark jurisprudencial ciego.

## Estado Actual (v1.0.0)

- **151 módulos `.lean`** bajo `LeyChilena/` (más `LeyChilena.lean` y `Main.lean` = **153 archivos `.lean`**) compilando sin errores ni `sorry`/`axiom` (`lake build` + `lake build leychilena`).
- **Cobertura Nivel A + Nivel B:** Constitución Política (`CPR_Completa`), **14 Códigos** (`CodigoCivil`, `CodigoPenal`, `CodigoTrabajo`, `CodigoTributario`, `CPC`, `CPP`, `CodigoComercio`, `COT`, `CodigoAguas`, `CodigoSanitario`, `CodigoMineria`, `CodigoAeronautico`, `CodigoJusticiaMilitar`, `CodigoProcedimientoPenal`), leyes clave (`Ley19880`, `Ley18575`, `Ley19496`, `Ley18092`, `DL824_LIR`, `DL825_IVA`, `Ley20720_Insolvencia`, `Ley19886_ComprasPublicas`, `Ley20285_Transparencia`, `Ley19628_21719_Datos`, `Ley21325_Migracion`), **90 leyes citadas** (`LeyesCitadas/`) y manifiesto Nivel A de **22.811** normas legislativas en shards Lake (`lakefile.sharded.toml`).
- **Sellado anti-deriva y Radar Diario Oficial:** `data/bcn_hashes.json` (**313 artículos Nivel B** sellados con SHA-256 y **6.623 `idNormas`** versionados en Git), `scripts/audit_drift.py --ci` (**15 reglas** BCN vs. Lean, cero `SKIP`) y `scripts/radar_diario_oficial.py` (ejecución nocturna en `.github/workflows/sync-bcn-nightly.yml`).
- **Motor de Calendario Real y Temporalidad *Point-in-Time*:** `215` feriados oficiales de Chile 2020–2030 (`data/feriados_chile.json`, incluyendo Art. 35 ter CT, Ley 20.983, regionales Arica/Ñuble y bancario 31-Dic) y evolución histórica (`--fecha-hecho`, `data/vigencias_historicas.json`).
- **Catala + Verificación Diferencial + Web Client-Side:** 3 especificaciones en `catala/*.catala_en`, calculadoras estáticas sin backend en `web/` (`node web/tests/test_web_engine.mjs`, `8/8` PASS) y verificación diferencial `scripts/test_differential.py` (**1.000/1.000** vectores Lean 4 ↔ JS/Catala con `0` discrepancias).
- **Linter de Boletines del Congreso (`LintBoletines/`):** detección formal de `referenciaColgante`, `designacionDuplicada`, `saltoNumeracion`, `contradiccion` y `condicionVacua` sobre indicaciones parlamentarias.
- **Servidor MCP (`mcp/`):** paquete `ley-chilena-mcp` (`v1.0.0`) por `stdio` JSON-RPC 2.0 (`17/17` tests) con citas canónicas a BCN.
- **Benchmark Ciego Jurisprudencial (`benchmarks/casos_ciegos_v1.json`):** **110 casos reales** documentados de CS (`35`), TC (`20`), CGR (`25`) y SII (`30`), con **100%** de precisión (`110/110`) y **100%** de explicitud en precondiciones abiertas (`29/29`).

## Estructura del Proyecto

- `lean-toolchain` y `lakefile.toml` — Lean 4 (`v4.14.0`), biblioteca `LeyChilena` y ejecutable `leychilena` (`Main.lean`, `v1.0.0`).
- `LeyChilena/Kernel/` — `TiposBasicos.lean` (`DiasCorridos`, `DiasHabilesJudiciales`, `DiasHabilesAdmin`), `FeriadosChileData.lean`, `Calendario.lean`, `Vigencia.lean`, `Jerarquia.lean`, `Reglas.lean`, `NormaCompleta.lean` y `Lint.lean`.
- `LeyChilena/Constitucion/`, `LeyChilena/Codigos/`, `LeyChilena/Leyes/`, `LeyChilena/LeyesCitadas/` — Formalizaciones Nivel A y Nivel B.
- `LeyChilena/Analisis/` — `Discordancias.lean`, `AuditoriaCompleta.lean`, `CasosPracticos.lean`, `PruebasCiegas.lean`, `PruebasCalendario.lean`, `Temporalidad.lean` y `NuevasDiscordancias.lean`.
- `LeyChilena/LintBoletines/` — `AstIndicacion.lean`, `SimuladorBoletin.lean` y `CasosBoletines.lean`.
- `catala/`, `web/`, `mcp/`, `benchmarks/`, `scripts/`, `docs/` — Especificaciones Catala, UI web estática, servidor MCP, benchmark ciego, scripts de ingesta/auditoría y documentación ([Guía para Juristas](docs/guia-juristas.md), [Filosofía y Utilidad Práctica — CBO Lógico + Alexy/Müller/Walton](docs/filosofia-y-utilidad-practica.md), [Explicación Jurídica de Casos](docs/explicacion-casos-abogado.md)).

## CLI Ejecutable (`lake exe leychilena`)

```bash
lake build leychilena
lake exe leychilena igc --uta 120 --socios 4 --json
lake exe leychilena prescripcion --materia cambiaria --meses 18 --json
lake exe leychilena plazo --regimen admin --dias 15 --desde 2026-09-14 --json
lake exe leychilena silencio-admin --patrimonio-fiscal --json
lake exe leychilena vigencia --regla ley19880-art53 --fecha-hecho 2026-11-01 --json
lake exe leychilena finiquito --causal art161 --sueldo-uf 120 --anios 14 --sin-aviso --json
lake exe leychilena auditar-boletin --demo --json
lake exe leychilena auditar --json
```

## Requisitos, Compilación y Verificación

1. Instalar [`elan`](https://github.com/leanprover/elan) (Lean `v4.14.0`).
2. Compilar y ejecutar la suite completa:
   ```bash
   lake build
   lake build leychilena
   python scripts/audit_drift.py --ci
   python scripts/test_cli_plazos.py
   python -m unittest discover -s mcp/tests
   node web/tests/test_web_engine.mjs
   python scripts/test_differential.py
   python scripts/run_blind_benchmark.py
   ```

## Contribuir (Incluye Ruta Zero-Lean para Juristas)

¡Las contribuciones de juristas, programadores y entusiastas de los métodos formales son bienvenidas! Si eres abogado/a y no programas en Lean 4, revisa la **[Guía para Juristas (`docs/guia-juristas.md`)](docs/guia-juristas.md)** y nuestros formularios estructurados de GitHub Issues; si envías código o PRs, consulta [CONTRIBUTING.md](CONTRIBUTING.md).

## Licencia

Este proyecto se distribuye bajo la licencia [MIT](LICENSE). Los textos legales citados pertenecen al dominio público conforme a la legislación chilena vigente.

# Integración `lexifina/chile-law` y Cierre de Hitos P0 (`v0.5`)

Este documento resume la ejecución de los **Pasos 1, 2 y 3** de la fase P0 (`v0.5`), consolidando la migración a `lexifina/chile-law` como fuente limpia primaria, el blindaje anti-deriva en CI sin omisiones y la entrega del primer motor *lint* y CLI ejecutable en Lean 4.

---

## Paso 1: Ingesta Limpia desde `lexifina/chile-law` y Hashes BCN (`#145`)

- **Repositorio fuente:** `https://github.com/lexifina/chile-law` (382 actos, 33.448 archivos).
- **Ingesta (`scripts/ingest_chile_law.py`):** Parseó los 382 actos en `data/corpus_chile_law/*.json` (**31.376 artículos limpios**, con **cero** `<Anotaciones>` marginales mezcladas en el texto):
  - **Constitución limpia:** `data/corpus_chile_law/constitucion.json` (`idNorma=242302`, 225 artículos: 168 vigentes, 1 derogado, 56 transitorios).
  - **6 nuevos Códigos completos** compilados en Nivel A (`#147`, **2.525 artículos totales** con `--chunk-size 40` y `lake env lean` en 0):
    1. `CodigoAguas_Completo.lean` (`idNorma=5605`, 389 arts.)
    2. `CodigoSanitario_Completo.lean` (`idNorma=5595`, 222 arts.)
    3. `CodigoMineria_Completo.lean` (`idNorma=29668`, 256 arts.)
    4. `CodigoAeronautico_Completo.lean` (`idNorma=30287`, 218 arts.)
    5. `CodigoJusticiaMilitar_Completo.lean` (`idNorma=18914`, 460 arts.)
    6. `CodigoProcedimientoPenal_Completo.lean` (`idNorma=22960`, 755 arts.)
- **Hallazgo de vigencia:** En `lexifina/chile-law`, `codigo-trabajo/art-022.md` mantenía la redacción anterior de `45 horas` semanales frente al texto vivo de BCN (`40 horas`, Ley N° 21.561). Por ello, la generación de hashes prioriza BCN XML en vivo cuando está disponible y usa `chile-law` como respaldo limpio.

---

## Paso 2: `data/bcn_hashes.json` y `audit_drift.py --ci` sin `SKIP` (`#145`)

- **Archivo versionado en Git:** `.gitignore` actualizado (`data/*` + `!data/bcn_hashes.json`), permitiendo versionar `data/bcn_hashes.json` con **59 artículos Nivel B** y **6.623 `idNormas`**.
- **Auditoría cero-omisiones (`scripts/audit_drift.py`):** Ejecuta los 3 controles (`[1/3]` `sorry`/`axiom`, `[2/3]` `idNorma`, `[3/3]` contraste SHA-256/texto contra `data/bcn_hashes.json`) incluso con `--ci`, logrando **`LOCAL_EXIT=0` y `CI_EXIT=0` sin ningún `SKIP`**.
- Se limpiaron archivos `*.pyc` sueltos en `scripts/` y se aseguró `__pycache__/` en `.gitignore`.

---

## Paso 3: Motor *Lint*, Unificación LIR y CLI `leychilena` (`#148`)

1. **Taxonomía formal de fallas (`LeyChilena/Kernel/Lint.lean`):** Define `TipoFalla` (`.referenciaColgante`, `.designacionDuplicada`, `.saltoNumeracion`, `.contradiccion`, `.definicionCircular`, `.condicionVacua`), `HallazgoLint` y `auditarCuerpoLint` sobre `CuerpoNormativoCompleto`.
2. **Unificación de Art. 52 LIR:** `CasosPracticos.lean` reutiliza directamente `DL824_LIR.calcularIGCArt52Escala` y `DL824_LIR.tasaMarginalArt52`, eliminando la escala duplicada.
3. **CLI ejecutable (`Main.lean` + `[[lean_exe]] name = "leychilena"`):** 5 subcomandos con salida `--json`:
   - `igc --uta <N> [--socios <K>] [--json]`
   - `prescripcion --materia <civil|comercial|laboral|tributario|penal|cambiaria> --meses <M> [--json]`
   - `plazo --regimen <corridos|judicial|admin> --dias <D> [--json]`
   - `silencio-admin [--patrimonio-fiscal] [--json]`
   - `auditar [--json]`
4. **CI (`.github/workflows/lean.yml`) y Verificación Final:**
   - `lake build` (`136/137`), `lake build leychilena` (`274/274`).
   - `lake exe leychilena auditar --json`: **8.768 artículos**, **901 hallazgos *lint*** (`887` designaciones duplicadas, `0` vacíos, `14` saltos de numeración).
   - `python scripts/audit_drift.py` y `--ci`: **136 archivos `.lean`**, **6.623 IDs**, **0 deriva**, **0 `sorry`/`axiom`** (`EXIT=0`).

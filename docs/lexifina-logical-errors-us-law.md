# Análisis Detallado: *Formally detecting logical errors in US law* (Lexifina)

Análisis completo de la entrada de blog de Alan Yahya publicada el **5 de diciembre de 2026** en [lexifina.com/blog/logical-errors-in-us-law](https://lexifina.com/blog/logical-errors-in-us-law), su metodología de verificación formal en Lean 4, todos los ejemplos documentados y las técnicas concretas que debemos incorporar en `ley-chilena-lean` (P0/P1).

---

## 1. Metodología Exacta de Lexifina

### A. Conversión de XML Oficial a Valores y Reglas Tipadas en Lean 4
- **Corpus base:** Constitución de EE. UU. + XML oficial del **US Code** y del **Code of Federal Regulations (CFR)**.
- **Modelo estructural:** **302.443 secciones** y **2,6 millones de subdivisiones** convertidas en valores de Lean 4, junto con sus listas de referencias cruzadas.
- **Pruebas de existencia de referencias:** Cada lista de referencias lleva un teorema que demuestra que toda norma citada existe y está vigente (**1.214.903 referencias pasan**); cuando falla, el propio fallo queda demostrado (ej. sección citada ausente del índice de su título).
- **Reglas tipadas con cita textual:** Como las pruebas estructurales no detectan incoherencias de contenido (ej. decir *"ocho mapas"* antes de listar nueve), las palabras de cada sección se transformaron en **2.175.207 reglas tipadas** (*duties*, *permissions*, *definitions*, *penalties*), la mayoría citando sus palabras exactas.

### B. Cuatro Métodos Complementarios de Detección
Lexifina combina cuatro técnicas porque cada una ve lo que las demás no pueden:
1. **Probado en Lean (`26.186` fallas):** Teoremas construidos sobre la estructura oficial y verificados por el núcleo de Lean (ej. dos subdivisiones de una misma sección con el mismo número, o referencia que apunta al vacío).
2. **Chequeo mecánico (`scripts`) + Notas oficiales (`7.750` fallas combinadas):**
   - *Scripts:* Buscan patrones propensos a error (citas a partes del CFR marcadas *reserved*, una cifra junto a su conversión de unidades, un conteo antes de una lista). Como un patrón no siempre es error, lo hallado pasa a lectura.
   - *Registros oficiales:* Notas *"So in original"* del US Code, tablas de secciones movidas/omitidas y tabla de leyes declaradas inconstitucionales de la Biblioteca del Congreso.
3. **Lectura confirmada por segunda lectura independiente (`33.486` fallas):** Halladas leyendo el texto y retenidas **solo** si una segunda lectura separada contra el texto oficial coincide (imprescindible para detectar choques semánticos entre reglas).
4. **Comparación de definiciones en alcance:** Para definiciones conflictivas, cada definición de un término se compara contra todas las demás en el mismo ámbito y se confirma mediante lectura.

### C. Taxonomía de los `2.365` Errores Lógicos Confirmados en Segunda Lectura
- **Semánticos (`2.290`):** *Conflicting figures* (`992`), *Conflicting rules* (`722`), *Circular definition* (`346`), *Vacuous condition* (`167`), *Conflicting definitions* (`63`).
- **De referencia (`55`):** *Self-reference* (`35`), *No antecedent* (`11`), *Mis-aimed* (`9`).
- **Textuales (`13`):** *Substitution* (`10`), *Missing word* (`2`), *Extra or repeated words* (`1`).
- **Temporales (`6`):** *Past at enactment* (`5`), *Spent* (`1`).
- **De designación (`1`):** *Duplicate* (`1`).

Además, distinguen entre **deslices (*slips*)** (texto erróneo pero sentido claro) y **errores fuertes (*strong*)** (alteran obligaciones o vuelven inaplicable la regla), y trazan el origen histórico: **5.934 errores se rompieron *después*** cuando otra ley movió o eliminó lo que citaban.

---

## 2. Todos los Ejemplos Documentados en el Artículo

### Ejemplos del Corpus Vigente (US Code / CFR)
1. **Conteo vs. lista (límite de la prueba puramente estructural):** Una disposición que indica *"ocho mapas"* seguida de una lista de nueve elementos; solo detectable mediante reglas tipadas y lectura, no por existencia de referencias.
2. **Desliz de conversión de unidades (*Conflicting figures*):** Regulación de prueba de choque donde el desplazamiento del tórax del maniquí debe ser **`38.0 mm`**, pero el texto lo expresa simultáneamente como **`1.50` pulgadas** y **`1.46` pulgadas**.
3. **Error fuerte de obligaciones incompatibles (*Conflicting rules*):** Regulación de un antibiótico porcino de una empresa que fija **dos períodos de resguardo distintos antes del faenamiento**: **`5 días`** y **`24 horas`**.
4. **Ruptura histórica por renumeración (*Title 16 → Title 54*):** Una ley de **2014** trasladó las leyes de parques nacionales desde el **Título 16** del US Code al nuevo **Título 54** con nueva numeración, dejando **`286` referencias obsoletas** que aún citan los números antiguos del Título 16.
5. **Leyes de "correcciones técnicas" que introducen errores:** Incluso **`44` leyes** tituladas como correcciones técnicas terminaron introduciendo **`170` nuevos errores**.

### Caso Práctico Completo: *Linting* de un Proyecto de Ley (`H.R. 930`, *Stop the Wait Act of 2025*)
Lexifina aplica en Lean las instrucciones modificatorias de `H.R. 930` sobre el texto oficial de la **Social Security Act (`§223`)** y del **US Code** antes de su promulgación (`lake env lean BillLint/HR930Original.lean`), obteniendo **9 hallazgos (`UsLaw.FaultKind`) derivados de 7 errores**:

| # | Sitio en `H.R. 930` | Tipo (`UsLaw.FaultKind`) | Error Exacto Detectado | Corrección Propuesta |
| :---: | :--- | :--- | :--- | :--- |
| **1** | `§2(a)(1)(B)` | `danglingRef` | Elimina los subpárrafos `(A)` y `(B)` de **`§223(a)(2)`**, cuya última oración sigue citando *"subparagraph (A) or (B) of such sentence"*. | Nombrar el mes directamente en esa oración. |
| **2** | `§2(a)(2)(F)` | `danglingRef` *(el más costoso)* | Edita *"the matter following subparagraph (C)"*, que su propia renumeración deja vacío: la exención del requisito de trabajo reciente para **solicitantes ciegos** (15 de los últimos 40 trimestres) queda sin objeto. | Referir a *"following paragraph (2)"* y *"paragraph (2)"*. |
| **3** | `§2(b)(3)`, `§2(c)` | `contradiction` *(doble lectura)* | Una solicitud presentada en **2029** recibe simultáneamente espera de un mes y ninguna espera. | Iniciar la derogación el 1-ene-2030 o terminar el *phase-out* un año antes. |
| **4** | `§2(d)` | `wrongReference` | La **Railroad Retirement Act (`45 U.S.C. 231b(f)(2)`, RRA `§3(f)(2)`)** cita `section 223(c)(2)` para el período de espera, pero el proyecto reasigna ese número al *recent-work test*. | Citar `223(c)(2)` *"as in effect before January 1, 2030"* o eliminar la remisión. |
| **5** | `§3(a)(1)` | `missingWord` | Dice *"Section 226 the Social Security Act"* (falta *"of"*). | Agregar *"of"*. |
| **6** | `§3(a)(2)` (`A`, `C`) | `wrongLevelWord` / `designationGap` | Agrega un párrafo `(4)` a **`section 1811`**, que es una sola oración sin párrafos. | Ajustar redacción para agregar `"(4) eligible individuals"`. |
| **7** | `§3(b)` | `duplicateDesignation` | Agrega una subsección `(o)` a **`section 1837`**, que ya tiene una `(o)`. | Usar `(p)`. |

Tras aplicar las 7 correcciones, `lake env lean BillLint/HR930Revised.lean` retorna `[]` (cero hallazgos). Además, Lexifina subraya la necesidad de **explicabilidad en lenguaje claro** junto al resultado formal (*"Computer says no" really shouldn't be the end of the conversation*).

---

## 3. Comparación Directa con `ley-chilena-lean` y Plan de Adopción (P0 / P1)

| Dimensión | Lexifina (`logical-errors-in-us-law`) | Estado Actual en `ley-chilena-lean` | Qué Incorporar en P0 / P1 |
| :--- | :--- | :--- | :--- |
| **Pruebas de referencias en Lean** | Teoremas por lista de citas (`1.214.903` pasan) + `FaultKind` tipado (`danglingRef`, `wrongReference`, etc.). | `citasNormas : List Nat` existe en `ArticuloFormal`, pero se audita en Python (`sync_bcn_completo.py`), no como teoremas Lean por cuerpo. | **P0:** Crear `LeyChilena/Kernel/Lint.lean` con `TipoFalla` (`referenciaColgante`, `designacionDuplicada`, `saltoNumeracion`, `contradiccion`, `definicionCircular`, `condicionVacua`) y teoremas de existencia sobre `Catalogo`. |
| **Reglas tipadas con cita textual** | `2.175.207` reglas tipadas (*duty/permission/definition/penalty*) citando texto exacto. | `ArticuloFormal.resumen` truncado a 160 chars; ~48–63 artículos con reglas semánticas. | **P0:** Preservar texto íntegro/cita exacta por inciso en Nivel B y tipificar deberes, permisos, definiciones y sanciones. |
| **Cuatro métodos de detección** | Lean proofs + chequeos mecánicos + notas oficiales + **doble lectura ciega**. | Lean (`Discordancias`, `CasosPracticos`, `PruebasCiegas`) + `audit_drift.py` + revisión `abogado-experto`. | **P0:** Ampliar `audit_drift.py` con detector mecánico de conversiones inconsistentes (UTM/UF/CLP, meses vs días) y lectura de `<Anotaciones>` oficiales de BCN. |
| ***Linting* de Proyectos de Ley** | Simulación de `H.R. 930` sobre texto oficial (`BillLint/*.lean`) antes de ser ley. | Solo analiza legislación ya promulgada. | **P1:** Crear módulo `LeyChilena/LintBoletines/` que aplique indicaciones de boletines del Congreso sobre BCN XML en Lean antes de su aprobación (detectando renumeraciones rotas y referencias cruzadas huérfanas). |
| **Explicabilidad ciudadana** | Enfatiza acompañar cada fallo con regla aplicable, qué cambió y cómo impugnar. | `docs/discrepancias-practicas.md` lo explica en Markdown, aún sin CLI/API interactiva. | **P1:** Todo CLI/API/Catala-JS debe emitir certificado legible con `idNorma`, artículo/inciso exacto, cambio normativo y vía de reclamo (ej. RAV Art. 123 bis / TTA Art. 124). |

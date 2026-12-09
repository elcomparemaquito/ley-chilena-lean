# Auditoría Jurídica Sprint 4: Linter de Boletines del Congreso Nacional (`LintBoletines/`)

**Auditor:** Abogado Chileno Experto / Auditor Jurídico (`abogado-experto`)  
**Alcance:** Validación jurídica de [`AstIndicacion.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/LintBoletines/AstIndicacion.lean), [`SimuladorBoletin.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/LintBoletines/SimuladorBoletin.lean), [`CasosBoletines.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/LintBoletines/CasosBoletines.lean), [`scripts/parse_boletin.py`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/scripts/parse_boletin.py) y [`data/ejemplos_boletines/boletin_prueba.json`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/data/ejemplos_boletines/boletin_prueba.json), en su correspondencia con la técnica legislativa chilena (Manuales SEGPRES / Comisiones del Congreso Nacional / Ley N° 18.918 LOC del Congreso Nacional).

---

## Veredicto General: **VÁLIDO CON MATICES** *(con corrección en curso en `SimuladorBoletin.lean` y `parse_boletin.py`)*

El diseño del *Bill Linter* chileno —análogo al análisis de *H.R. 930* de Lexifina— formaliza correctamente los errores estructurales más frecuentes que ocurren durante la tramitación de indicaciones en las Comisiones de Constitución, Legislación, Justicia y Reglamento del Senado y de la Cámara de Diputados.

---

## 1. Correspondencia con la Técnica Legislativa Chilena (SEGPRES / Congreso Nacional)

| Operación / Falla (`AstIndicacion.lean` / `Kernel/Lint.lean`) | Equivalente en Técnica Legislativa Chilena | Riesgo Jurídico Real en Chile |
|---|---|---|
| `.derogarInciso` + `.citarNorma` → **`.referenciaColgante`** | **Remisiones internas rotas tras supresión de incisos:** al suprimir un inciso intermedio (v. gr. *“Suprímese el inciso segundo del artículo 25”*) sin ajustar las remisiones de artículos vecinos, la norma publicada remite a un texto inexistente o al inciso equivocado (corrimiento de incisos). | Inaplicabilidad práctica de la norma, laguna procedimental o necesidad de dictar una *ley corta* interpretativa/rectificatoria. |
| `.citarNorma` con `idNorma` ausente → **`.referenciaColgante`** | **Cita a leyes derogadas o inexistentes** (p. ej. confundir un número de ley o DL con un DFL homónimo, o citar un texto ya refundido/derogado). | Error de reenvío normativo; vulneración del principio de certeza jurídica (Art. 19 N° 26 / Art. 7° CPR). |
| `.modificarPlazo` incompatible → **`.contradiccion`** | **Antinomia interna de cómputo de plazos:** introducir en un mismo artículo o procedimiento plazos en *días hábiles administrativos* (Art. 25 Ley 19.880, sábados inhábiles) junto a plazos en *días corridos* (Art. 50 CC) o *días hábiles judiciales* (Art. 66 CPC) sin regla expresa de prevalencia. | Litigiosidad por extemporaneidad (como el fenómeno del *"Sábado Mágico"* en TTA/Ley 21.325). |
| `.agregarNumeral` / `.renumerarSubdivision` → **`.designacionDuplicada`** | **Colisión de numerales o literales** al aprobar indicaciones paralelas de distintos autores (Ejecutivo vs. moción parlamentaria) que agregan un mismo numeral (`1°`, `a)`) o renumeran sin correr los restantes. | Ambigüedad en la identificación del precepto aplicable y vicios formales en el texto refundido/coordinado. |
| `.agregarNumeral` vacío / plazo `0` → **`.condicionVacua`** | **Disposición carente de mandato normativo** o plazo imposible (`0 días`), incompatible con las reglas de validez de la ley (Art. 1° CC). | Norma ineficaz o inejecutable administrativamente. |

---

## 2. Evaluación de `CasosBoletines.lean` y `boletin_prueba.json`

1. **`boletinDefectuoso` (`Boletín 16999-07`, sobre Ley N° 19.880 `idNorma: 210676`):**
   - `Ind-1` deroga el `inciso 2°` del Art. 25 y `Ind-2` cita el mismo `inciso 2°` dentro de la propia Ley 19.880 (`210676`) → detecta `.referenciaColgante`.
   - `Ind-3` cita `idNorma = 9999999` inexistente → detecta `.referenciaColgante`.
   - `Ind-4` (Ejecutivo) fija plazo en `.diasHabilesAdmin` y `Ind-5` (Moción) fija plazo en `.diasCorridos` en el mismo Art. 25 → detecta `.contradiccion`.
   - `Ind-6` e `Ind-7` agregan ambos el numeral `"1°"` al Art. 53 → detecta `.designacionDuplicada`.
   - El teorema `boletin_defectuoso_detecta_4_fallas` prueba formalmente las 4 fallas (`native_decide`, 0 `sorry`/`axiom`).
2. **`boletinCorregido`:** Corrige la remisión a `"inciso 1°"`, reemplaza `9999999` por el Código Tributario (`6374`), mantiene régimen único `.diasHabilesAdmin` y renumera `"2°"`, probando `boletin_corregido_cero_hallazgos` (`[]`).

---

## 3. Hallazgos de Auditoría y Límites del Modelo Formal

1. **Corrección de alcance inter-norma (`SimuladorBoletin.lean:122` y `parse_boletin.py`):**
   - En la versión inicial de `SimuladorBoletin.lean`, la verificación de `subdivisionesDerogadas` comprobaba únicamente si el nombre de la subdivisión (`"inciso 2°"`) había sido derogado, sin filtrar por el `idNorma` de la norma modificada (`st.cuerpo.ref.idNorma == some idCit`). Jurídicamente, derogar el inciso 2° del Art. 25 de la Ley N° 19.880 **no** inhabilita citar el inciso 2° de una norma externa distinta (como el Art. 10 del Código Tributario, `idNorma: 6374`). Esta corrección queda incorporada en Sprint 4 junto con el soporte completo de `renumerarSubdivision` y fallo cerrado en `scripts/parse_boletin.py`.
2. **Límites estructurales del linter formal:**
   - **Corrimiento tácito de incisos:** En la práctica parlamentaria chilena, suprimir un inciso intermedio (p. ej. el inciso 2° de un artículo de 4 incisos) provoca que los antiguos incisos 3° y 4° *pasen a ser* 2° y 3° en el texto refundido; el AST actual modela la derogación nominal (`"inciso 2°"`), por lo que en futuras versiones conviene modelar índices posicionales de incisos para detectar desplazamientos implícitos.
   - **Control de constitucionalidad y reserva legal:** El linter verifica consistencia sintáctica, referencial y de cómputo de plazos, pero no sustituye el control sustantivo de admisibilidad parlamentaria (iniciativa exclusiva del Presidente de la República bajo el Art. 65 CPR, ni ideas matrices del Art. 69 CPR / Art. 24 Ley N° 18.918).

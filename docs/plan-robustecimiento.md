# Plan de Robustecimiento de la Metodología de Detección y Formalización (`ley-chilena-lean`)

A partir de la auditoría jurídica adversarial documentada en [`docs/validacion-abogado-experto.md`](./validacion-abogado-experto.md), este plan diagnostica las causas raíz de las fallas iniciales y consolida **5 pilares de robustecimiento técnico y jurídico** ya implementados en el repositorio.

---

## 1. Análisis de Causa Raíz de las Fallas Iniciales

1. **Deriva por doctrina desactualizada (*LLM-prior / Stale-doctrine drift*):**
   - *Síntoma:* Se codificó inicialmente un plazo de `2 años` para la invalidación administrativa del Art. 53 de la Ley N° 19.880 en `Ley19880.lean` y `Discordancias.lean`, y se citó el interés penal derogado de `1,5% mensual` en el Caso 1.
   - *Causa raíz:* Confiar en conocimiento previo en lugar de contrastar sistemáticamente cada constante temporal o numérica contra el texto BCN vigente (`data/corpus/210676.json` ya reflejaba `1 año` por Art. 4 de la **Ley N° 21.850**; el Art. 53 inc. 3° CT ya había sido reformado por la **Ley N° 21.713**).
2. **Confusión de unidades y duplicación de constantes (*Unit-confusion & Duplication*):**
   - *Síntoma:* En la primera versión de `CasosPracticos.lean` se restaron y dividieron días hábiles judiciales (`90`) contra días corridos (`1095`/`2190`) como `Nat` sin tipo, y se duplicó la regla del Art. 124 CT omitiendo el inciso 3° (`plazoReclamoAmpliadoDias = 365`) ya formalizado en `CodigoTributario.lean`.
   - *Causa raíz:* Ausencia de tipos fuertes para distinguir regímenes de días y falta de reutilización directa de los módulos nucleares.
3. **Punto ciego de especialidad (*Lex-specialis blind spot*):**
   - *Síntoma:* En el Caso 5 se ejemplificó la prescripción general de 4 años del Art. 822 CCom usando un **pagaré**, omitiendo que la **Ley N° 18.092** (Arts. 98 y 107) fija un plazo especial de **1 año**.
   - *Causa raíz:* Evaluar reglas generales de un código sin verificar leyes especiales derogatorias o prevalentes (*lex specialis*).
4. **Supuesto de mundo cerrado y ausencia de resguardos antielusión (*Closed-world / Missing anti-abuse guards*):**
   - *Síntoma:* El Caso 2 demostraba el ahorro aritmético del *income splitting* (Art. 52 LIR) de forma incondicional, sin exigir cumplimiento de la Norma General Antielusión (NGA, Arts. 4 bis–quinquies CT) ni ausencia de retiros desproporcionados (Art. 14 A N° 9 / Art. 21 LIR); y el Caso 4 no explicitaba la distinción jurisprudencial de la Corte Suprema en el Art. 510 CT.
   - *Causa raíz:* Modelar únicamente la fórmula numérica de la norma primaria sin explicitar sus hipótesis de licitud o condiciones cualitativas de aplicación.

---

## 2. Plan de Robustecimiento (5 Pilares)

### Pilar 1: Tipado Fuerte de Unidades Jurídicas y Reutilización del Núcleo
- **Implementación:** En [`LeyChilena/Kernel/TiposBasicos.lean`](../LeyChilena/Kernel/TiposBasicos.lean) se incorporaron los tipos diferenciados `DiasCorridos`, `DiasHabilesJudiciales` y `DiasHabilesAdmin` para impedir aritmética o comparaciones directas entre regímenes incompatibles sin conversión explícita.
- **Reutilización obligatoria:** [`LeyChilena/Analisis/CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean) consume directamente estos tipos y reutiliza las constantes de `CodigoTributario.lean` (`plazoReclamoOrdinarioDias`, `plazoReclamoAmpliadoDias`), evitando definiciones paralelas divergentes.

### Pilar 2: Auditoría Automática de Deriva BCN-vs-Lean (`scripts/audit_drift.py`)
- **Implementación:** [`scripts/audit_drift.py`](../scripts/audit_drift.py) (cero dependencias externas) ejecuta 3 verificaciones automáticas:
  1. Ausencia total de `sorry` o `axiom` fuera de comentarios en los 33 archivos `.lean` bajo `LeyChilena/`.
  2. Existencia de todo `idNorma := some N` en `data/corpus/*.json` o `data/catalogo_bcn.json` (6.407 identificadores, incluyendo alias histórico `61438 → 1160403` para Ley 19.496).
  3. Contraste textual de 9 reglas temporales/numéricas críticas (`Ley19880.lean` Art. 53 `1 año`, `CodigoTrabajo.lean` Arts. 22/168/510, `Ley19496.lean` Art. 21, `CodigoTributario.lean` Arts. 124/200, `CodigoComercio.lean` Art. 822, `CPR.lean` Art. 13) contra el JSON vivo de BCN en `data/corpus/*.json`.
- **Soporte CI:** Incluye modo `--ci` para entornos donde `data/` está excluido por `.gitignore`.

### Pilar 3: Precondiciones Jurídicas Explícitas (Antielusión y Especialidad)
- **Implementación:** En [`LeyChilena/Analisis/CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean), el Caso 2 incorpora `EstructuraSocietariaSplit` (`cumpleSustanciaEconomicaNGA : Bool`, `sinRetiroDesproporcionadoArt14A : Bool`), `splittingPermitido` y `ahorroSplitting120UtaValido`, de modo que el teorema `arbitraje_global_complementario_120_uta` exige explícitamente cumplimiento de la NGA y del Art. 14 A N° 9 LIR en lugar de probar un arbitraje tributario incondicional.
- **Regla de diseño:** Toda cláusula abierta o jurisprudencial (NGA, error manifiesto, buena fe, fuente legal vs. contractual) debe quedar representada como hipótesis booleana o campo explícito en el supuesto de hecho.

### Pilar 4: Suite de Pruebas Ciegas y Regresión de Reformas (`PruebasCiegas.lean`)
- **Implementación:** [`LeyChilena/Analisis/PruebasCiegas.lean`](../LeyChilena/Analisis/PruebasCiegas.lean) (conectado en `LeyChilena.lean`) fija pruebas de regresión y *lex specialis* contra los puntos ciegos detectados:
  - `prueba_ciega_ley21850_art53_un_ano` (caducidad a los 2 años bajo reforma Ley N° 21.850).
  - `prueba_ciega_art124_inc3_ampliacion_1_ano` (cierre de Art. 126 N° 2 y ampliación judicial a 365 días).
  - `prueba_ciega_ley18092_override_ccom822` (primacía de 1 año en pagaré sobre los 4 años del Art. 822 CCom).
  - `prueba_ciega_nga_bloquea_splitting_abusivo` (bloqueo del *splitting* sin sustancia económica o con retiros desproporcionados).
  - `prueba_ciega_borde_sabado_y_feriado` (casos borde de calendario en sábados y feriados).

### Pilar 5: Compuerta Obligatoria en CI y Flujo de Contribución
- **CI (`.github/workflows/lean.yml`):** Ejecuta `lake build`, verifica cero `sorry`/`axiom` en `LeyChilena/` y corre `python scripts/audit_drift.py` (o `--ci` si no existe `data/corpus`).
- **Pre-PR Checklist (`CONTRIBUTING.md`):** Todo aporte nuevo o modificación normativa debe superar la lista de verificación jurídica y técnica obligatoria antes de abrir *Pull Request*.

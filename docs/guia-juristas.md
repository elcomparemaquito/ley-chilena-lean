# Guía para Juristas (*Zero-Lean*) — `ley-chilena-lean`

Esta guía está diseñada para **abogados/as, jueces/as, fiscales, contralores, académicos y estudiantes de Derecho** que desean auditar, corregir o enriquecer la formalización del Derecho Chileno **sin necesidad de programar en Lean 4**.

---

## 1. ¿Cómo puedes contribuir sin saber Lean 4?

El repositorio cuenta con **tres formularios guiados** en GitHub Issues que transforman tu conocimiento jurídico en tickets accionables para los mantenedores:

1. **Reportar una Reforma Legal o Deriva BCN** (`Reforma o Deriva`):
   - Cuando se publica una nueva ley en el Diario Oficial (o entra en vigencia una norma tras su *vacancia legal*, como la Ley N° 21.719 / Ley N° 21.855 o la gradualidad de la Ley N° 21.561).
   - Solo necesitas indicar el `idNorma` de [BCN LeyChile](https://www.bcn.cl/leychile), la fecha de vigencia y el cambio exacto.
2. **Reportar una Discordancia, Laguna o Conflicto *Lex Specialis*** (`Discordancia Jurídica`):
   - Cuando detectas una antinomia entre dos cuerpos legales (ej. plazo general del Art. 822 CCom vs. regla especial del Art. 98 Ley N° 18.092), una omisión reglamentaria o un error en nuestras reglas formalizadas.
3. **Aportar un Caso Real al Benchmark Ciego** (`Caso Benchmark`):
   - Puedes enviar fallos de la **Corte Suprema**, sentencias del **Tribunal Constitucional**, dictámenes de la **Contraloría General de la República (CGR)** u oficios/circulares del **SII** para evaluar la precisión del motor formal (`benchmarks/casos_ciegos_v1.json`).

---

## 2. ¿Cómo leer las reglas sin saber Lean 4?

### A. Calculadoras Web (`web/index.html`)
Puedes abrir la interfaz estática de calculadoras jurídicas en tu navegador para probar en tiempo real:
- **Plazos Chilenos**: cómputo con feriados oficiales 2020–2030, notificación por carta certificada (Art. 46 Ley N° 19.880 / Art. 11 CT) y regímenes diferenciados (admin, judicial, tributario, corridos, CPP, migración).
- **IGC (DL 824)**: escala progresiva Art. 52, escala especial de autoridades Art. 52 bis letra b) y alertas NGA (Arts. 4 bis–quinquies CT).
- **Finiquito Laboral**: Arts. 162, 163 (mínimo 1 año, fracción > 6 meses, tope 11 años), 168 (recargos 30%–100%) y 172 (tope 90 UF).

Cada cálculo genera un **Certificado de Explicabilidad** paso a paso con enlaces directos a `bcn.cl/leychile/navegar?idNorma=...`.

### B. Especificaciones Literarias en Catala (`catala/`)
Los archivos en `catala/` (`dl824_art52_igc.catala_en`, `codigo_trabajo_finiquito.catala_en`, `plazos_chilenos.catala_en`) están escritos en formato *literate programming*: intercalan el texto literal de la ley chilena con reglas lógicas legibles en español y casos de prueba (`#[test]`).

### C. Linter de Boletines del Congreso (`auditar-boletin`)
El módulo `LeyChilena/LintBoletines/` detecta fallas de técnica legislativa en indicaciones parlamentarias (referencias colgantes a incisos derogados, colisión de numeración y mezcla de regímenes de días hábiles/corridos).

---

## 3. Uso del Servidor MCP (`ley-chilena-mcp`) desde tu Asistente IA

Si utilizas Claude Desktop, Cursor o Antigravity, puedes conectar el servidor MCP local (`mcp/`) para que tu asistente realice cálculos deterministas sin alucinaciones usando las 5 herramientas verificadas:
- `calcular_plazo`
- `simular_igc`
- `auditar_prescripcion`
- `verificar_vigencia` (consulta *point-in-time* por `--fecha-hecho`)
- `consultar_norma_bcn` (texto exacto, URL BCN y hash SHA-256)

Consulta `mcp/README.md` para la configuración en un paso.

---

## 4. Política de Revisión Dual

Todo cambio normativo en el repositorio exige la validación conjunta de:
1. **Un revisor técnico** (compilación formal Lean 4 sin `sorry`/`axiom`, paridad diferencial).
2. **Un revisor jurídico** (fidelidad textual a BCN y doctrina/jurisprudencia aplicable).

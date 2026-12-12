# Guía de Contribución (`ley-chilena-lean`)

## Prueba el taller sin programar

Abre [el taller 0.4](web/abierto/index.html) desde la carpeta descomprimida. Si encuentras una diferencia, envía un [contraejemplo ficticio](.github/ISSUE_TEMPLATE/contraejemplo-sintetico.yml) desde **Issues → New issue**. Indica los pasos, el resultado que viste y el que esperabas. Las fechas y los montos deben ser inventados. Omite nombres, RUT, folios, PDF, capturas e informes privados.

Si cuestionas una premisa, ayuda indicar el artículo, la fecha, la fuente pública y dos casos que la distingan de tu interpretación. La prueba breve es `python -X utf8 scripts/v04/verificar.py`. La [guía](docs/investigacion/v4/README.md) explica cómo reproducir el experimento completo. Una corrección debe conservar la evidencia histórica, incluir una regresión y documentar los resultados nuevos por separado.

> **¿Eres abogado/a, juez/a, académico/a o estudiante de Derecho y no programas en Lean 4?**
> Puedes contribuir directamente sin escribir una sola línea de Lean usando nuestros formularios de *Issues* y la [Guía para Juristas (`docs/guia-juristas.md`)](docs/guia-juristas.md).

## Principios Generales

1. **Trazabilidad normativa**: Toda definición, teorema o estructura formalizada debe citar explícitamente la norma, artículo, inciso y versión vigente (con identificador `idNorma` de Ley Chile / BCN) en su comentario de documentación (`/-- ... -/`).
2. **Fidelidad al texto legal**: Formaliza lo que la norma *dice*, no lo que *debería decir*. Si detectas una ambigüedad, laguna o contradicción (*discordancia*), modélala explícitamente o documenta las interpretaciones posibles como teoremas separados en el módulo de análisis.
3. **Verificación limpia**: Todo módulo nuevo o modificado debe compilar sin errores ni `sorry` o `axiom` injustificados mediante `lake build`.

## Dos Rutas de Contribución

### Ruta A: Contribución Jurídica (*Zero-Lean*)
1. **Reportar una reforma legal o deriva BCN**: Usa el formulario *Reforma Legal o Deriva BCN* (`.github/ISSUE_TEMPLATE/reforma-o-deriva.yml`) indicando la ley modificatoria, fecha de Diario Oficial y `idNorma`.
2. **Reportar una discordancia o conflicto *lex specialis***: Usa el formulario *Discordancia Jurídica* (`.github/ISSUE_TEMPLATE/discordancia-juridica.yml`).
3. **Aportar un caso real al benchmark ciego**: Usa el formulario *Caso de Benchmark Jurídico* (`.github/ISSUE_TEMPLATE/caso-benchmark.yml`) con sentencia CS/TC o dictamen CGR/Oficio SII.
4. **Revisar especificaciones literarias en Catala**: Los archivos `catala/*.catala_en` intercalan texto legal en español con reglas ejecutables legibles sin conocimientos de Lean 4.

### Ruta B: Contribución Técnica (Lean 4 / Python / MCP / Web)
1. Haz un *fork* del repositorio y crea una rama descriptiva (`feat/codigo-civil-art-14`, `fix/discordancia-plazos`, etc.).
2. Ubica tu formalización en el módulo correspondiente (`Constitucion/`, `Codigos/`, `Leyes/`, `LintBoletines/`).
3. Si agregas un análisis de laguna o discordancia, incluye un contraejemplo constructivo y un teorema que demuestre la propiedad o incompatibilidad.
4. Ejecuta todas las compuertas locales de verificación antes de abrir el PR.

## Revisión Dual (*Dual Sign-off* en `.github/CODEOWNERS`)

Toda modificación a módulos normativos (`LeyChilena/`, `catala/`, `data/vigencias_historicas.json`, `benchmarks/`) requiere **aprobación dual**:
- **Revisión técnica**: verificación de compilación Lean 4 (`0 sorry`, `0 axiom`), tipado y pruebas diferenciales.
- **Revisión jurídica**: verificación de fidelidad al texto BCN vigente, *lex specialis* y precondiciones abiertas (ej. NGA, error manifiesto).

## Convenciones de Estilo en Lean 4

- Nombres de módulos en `PascalCase` sin tildes ni caracteres especiales (ej. `CodigoCivil.lean`, `Ley19628_21719_Datos.lean`).
- Identificadores en `camelCase` o `PascalCase` siguiendo las convenciones estándar de Lean 4, preferentemente en español claro y sin tildes en los símbolos de código (ej. `PersonaNatural`, `plazoDias`, `esValido`).
- Comentarios y docstrings en español, con tildes y ortografía cuidada.

## Checklist Obligatorio Pre-PR (Jurídico y Técnico)

Antes de abrir un *Pull Request*, todo contribuyente debe verificar los siguientes puntos:

1. **Verificación contra texto oficial vigente (cero deriva doctrinal):** Contrastar cada plazo, monto, porcentaje o umbral directamente contra BCN XML (`scripts/fetch_bcn.py`) o `data/corpus/*.json`, sin asumir reglas recordadas de memoria.
2. **Tipado estricto de unidades y reutilización del núcleo:** Usar los tipos diferenciados de `LeyChilena/Kernel/TiposBasicos.lean` (`DiasCorridos`, `DiasHabilesJudiciales`, `DiasHabilesAdmin`) y `LeyChilena/Kernel/Vigencia.lean` / `Calendario.lean`, sin mezclar regímenes como `Nat` crudos.
3. **Revisión de *lex specialis* y precondiciones antielusión:** Verificar que no exista una ley especial prevalente sobre la regla general citada (ej. Ley N° 18.092 sobre Art. 822 CCom) y explicitar como hipótesis las cláusulas abiertas (NGA Arts. 4 bis–quinquies CT, Art. 14 A N° 9 LIR, error manifiesto Art. 53 Ley 19.880).
4. **Compilación y auditoría automática limpias:**
   - `lake build` y `lake build leychilena` exitosos con **cero** `sorry` o `axiom`.
   - `lake exe leychilena auditar-boletin --demo --json` y `python scripts/audit_drift.py --ci` con código de salida `0`.
   - `python -m unittest discover -s mcp/tests -v` con todos los tests en verde.
   - `node web/tests/test_web_engine.mjs` y `python scripts/test_differential.py` con `0` discrepancias.
   - `python scripts/run_blind_benchmark.py` (precisión ≥ 95% y 100% explicitud en precondiciones abiertas).

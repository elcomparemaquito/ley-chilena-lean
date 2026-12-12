# Evaluación Técnica de Catala (`catala-lang.org`) para `ley-chilena-lean`

> Actualización del 12 de diciembre de 2026. La [edición 0.2](investigacion/v2/README.md) ejecuta los tres archivos con Catala 1.3.2. La comparación cubre 30 bases de la escala ordinaria y seis escenarios laborales. Las propuestas de integración que siguen son históricas. La vista web ejecuta su propio JavaScript.

## Resumen Ejecutivo

**Catala** (`catala-lang.org` / `CatalaLang/catala`, desarrollado por Inria / Denis Merigoux et al.) es un lenguaje de programación específico de dominio (DSL) diseñado para traducir legislación socio-fiscal en código ejecutable auditable mediante *literate programming* y *lógica por defecto (default logic)* con excepciones priorizadas.

Tras evaluar su arquitectura, casos de uso reales, ecosistema de verificación (Z3 SMT + F\*) y compararlo con **Lean 4**, la conclusión principal es que **Catala y Lean 4 son complementarios, no excluyentes**:
- **Catala** sobresale como **capa ejecutable / calculadora ciudadana** para normas con reglas generales y excepciones (impuestos, beneficios sociales, subsidios, plazos administrativos), compilando directamente a **OCaml, Python, JavaScript, C, Rust y Java**.
- **Lean 4** sobresale como **capa de teoremas, jerarquía normativa y consistencia sistémica**, permitiendo demostrar propiedades universales ($\forall x$, no solo casos concretos), contradicciones entre cuerpos legales y jerarquía constitucional.

Se incluye un **PoC completo** del Impuesto Global Complementario (DL 824 Art. 52 y Art. 52 bis) en [catala/dl824_art52_igc.catala_en](../catala/dl824_art52_igc.catala_en).

---

## 1. Arquitectura y Fundamentos de Catala

### 1.1 *Literate Programming* Legislativo
Catala utiliza archivos Markdown extendidos (`.catala_en`, `.catala_fr`, `.catala_pl`) donde el texto oficial de la ley se intercala directamente con bloques ` ```catala ... ``` `.
- El compilador `catala` puede tejer (*weave*) el código y la prosa legal en documentos HTML/PDF auditables por abogados y funcionarios públicos sin leer código aislado.
- Cada bloque de código vive inmediatamente debajo del inciso o artículo que implementa, reduciendo la divergencia entre texto legal y software cuando la ley cambia.

### 1.2 *Default Logic* y Árboles de Excepciones
A diferencia de lenguajes imperativos o funcionales puros donde las excepciones legales obligan a reescribir cadenas `if/else` monolíticas, Catala implementa formalmente el **cálculo por defecto (*default calculus*)** basado en la teoría legal de Sarah Lawsky (*A Logic for Statutes*):
- Una regla base se define con `label <nombre> definition <var> equals ...`.
- Las excepciones se declaran de forma modular y desacoplada con `exception <nombre> definition <var> under condition <cond> consequence equals <val>`.
- El *runtime* evalúa el árbol de prioridades y distingue explícitamente estados propios del razonamiento jurídico:
  - **`Conflict`**: dos excepciones del mismo nivel se activan simultáneamente con valores distintos (ambigüedad o contradicción normativa).
  - **`Undefined`**: ninguna condición aplica (laguna legal).

### 1.3 Compilación Multi-Backend
El compilador de Catala (escrito en OCaml) compila la representación intermedia (`Dcalc` $\rightarrow$ `Lcalc`) hacia múltiples lenguajes de producción:
- **OCaml** (nativo de referencia)
- **Python** (`--backend=python`, ideal para APIs/backends y análisis de datos)
- **JavaScript** (`--backend=js`, ideal para simuladores ciudadanos 100% client-side en navegador)
- **C** (`--backend=c`, alto rendimiento/embebido)
- **Rust** y **Java**

### 1.4 Ecosistema de Pruebas y Verificación Formal
1. **Pruebas y trazabilidad (`clerk`)**: `clerk test` ejecuta bloques `#[test]` con `assertion`, y `clerk run --trace` emite trazas de ejecución en JSON para auditar exactamente qué regla y qué excepción se dispararon en cada cálculo.
2. **Verificación automática con Z3 (SMT)**: El compilador incluye una traducción de su representación intermedia (`Dcalc`) hacia consultas **Z3** (`Verification.Conditions` / `Verification.Solver`) para verificar automáticamente la ausencia de errores de conflicto (`Conflict`) o ausencia de definición (`Empty`/`Undefined`) bajo las hipótesis declaradas.
3. **Compilador verificado en F\***: La semántica de transformación central del compilador (`Dcalc` $\rightarrow$ `Lcalc`) está mecanizada en el asistente de pruebas **F\*** para garantizar preservación semántica y seguridad de tipos.

---

## 2. Casos Reales de Uso

1. **Francia — *Code général des impôts* y *Aides au logement* / *Allocations familiales***:
   - La formalización de beneficios familiares y de vivienda franceses en Catala permitió detectar un **bug real en el sistema heredado** del gobierno francés (implementado originalmente en lenguajes legacy como M/C), demostrando el valor de la auditoría *literate* artículo por artículo.
2. **Estados Unidos — *US Internal Revenue Code***:
   - Modelamiento de secciones complejas del código tributario estadounidense (como la Sección 121 sobre exclusión de ganancias de capital en venta de viviendas), validando la fidelidad de `default logic` frente a excepciones anidadas.

---

## 3. Disponibilidad Local y Soporte de Idioma Español (`.catala_es` vs `.catala_en`)

### 3.1 Estado del entorno local
- Se verificó mediante PowerShell (`Get-Command catala, opam`) que **ni `catala` ni `opam` están instalados localmente** en este equipo Windows.
- Para ejecución local futura existen tres vías oficiales:
  1. **Instalador `.msi` oficial para Windows** (desde GitHub Releases de `CatalaLang/catala`, incluye extensión VS Code).
  2. **`opam` nativo en Windows** (con `Ninja` y `opam install catala catala-lsp`).
  3. **WSL2 (Ubuntu)** con `opam install catala` (opción recomendada por la comunidad para compilar todos los backends, especialmente C/Python/JS).

### 3.2 Hallazgo crítico sobre `.catala_es`
- En el código fuente oficial de `CatalaLang/catala` (`compiler/surface/`), existen los lexers `lexer_en.cppo.ml` (`.catala_en`), `lexer_fr.cppo.ml` (`.catala_fr`) y `lexer_pl.cppo.ml` (`.catala_pl`).
- **Actualmente NO existe `lexer_es.cppo.ml` en *upstream***. Por ello, el PoC se escribió como `dl824_art52_igc.catala_en` usando palabras clave oficiales en inglés (`declaration scope`, `under condition`, `consequence equals`, `exception`, `#[test]`) intercaladas con el texto legal chileno en español. Contribuir un `lexer_es.cppo.ml` al repositorio *upstream* es técnicamente viable siguiendo la guía de localización de Catala.

---

## 4. Comparativa: Catala vs. Lean 4 para `ley-chilena-lean`

| Dimensión | Catala (`catala-lang.org`) | Lean 4 (`ley-chilena-lean`) |
| :--- | :--- | :--- |
| **Propósito principal** | Especificación ejecutable de leyes socio-fiscales y calculadoras de producción. | Asistente de pruebas y verificación matemática universal sobre todo el ordenamiento. |
| **Manejo de excepciones** | **Nativo** (*default logic* con `label` y `exception`), detecta `Conflict` y `Undefined`. | Manual (mediante `if/else`, `match`, o relaciones inductivas en `Kernel/Reglas.lean`). |
| **Proposición de teoremas ($\forall$)** | Limitado a chequeo SMT de ausencia de conflictos/vacíos y `assertion` en casos concretos. | **Total**: demuestra teoremas universales (ej. `renta_hasta_13_5_uta_exenta`, `splitting_120_uta_vs_4_de_30_uta` en `DL824_LIR.lean`). |
| **Jerarquía normativa y contradicciones cross-norma** | No está pensado para modelar jerarquía constitucional (`CPR > LOC > Ley`) entre 6.400+ normas. | **Ideal**: `Kernel/Jerarquia.lean` y `Analisis/Discordancias.lean` razonan sobre conflictos entre cuerpos legales. |
| **Salida a producción (Web / API)** | **Directa**: compila a JS (calculadora web), Python (API), C, Rust, OCaml. | Requiere extracción/FFI o reescritura manual; el ejecutable Lean no es ideal para frontend web directo. |
| **Auditabilidad por abogados** | **Muy alta**: *literate programming* con texto BCN arriba y regla abajo, más trazas JSON (`--trace`). | Media-baja: requiere leer sintaxis funcional/dependiente de Lean 4. |

---

## 5. Recomendación: Arquitectura Híbrida y Transpilador

Se recomienda adoptar una **arquitectura híbrida de dos capas** para `ley-chilena-lean`:

1. **Capa de Consistencia Sistémica y Teoremas (Lean 4 — actual)**:
   - Mantener en Lean 4 el núcleo constitucional (`CPR`), jerarquía normativa (`Kernel/Jerarquia.lean`), análisis de contradicciones entre leyes (`Analisis/Discordancias.lean`) y teoremas universales de propiedades económicas/procesales (como los de `DL824_LIR.lean`).
2. **Capa Ejecutable y Calculadora Ciudadana (Catala $\rightarrow$ JS / Python)**:
   - Utilizar **Catala** para normas algorítmicas de cálculo directo y alta rotación (DL 824 LIR, DL 825 IVA, asignaciones familiares, subsidios, plazos del Código Tributario y Código del Trabajo).
   - Compilar los `.catala_en` a **JavaScript** (simulador web sin servidor) y **Python** (para cruzar contra casos de prueba del corpus o APIs), aprovechando `clerk run --trace` para explicar paso a paso al ciudadano qué artículo y qué excepción determinaron su resultado.
3. **Viabilidad de un transpilador `LeyChilena` $\rightarrow$ Catala**:
   - Un transpilador completo Lean 4 $\rightarrow$ Catala no es deseable (Catala no tiene tipos dependientes ni pruebas).
   - Sí es altamente viable un **generador / transpilador parcial** desde tablas estructuradas (como `tramosArt52` en `DL824_LIR.lean` o los JSON de `data/corpus/*.json`) hacia esqueletos `.catala_en` con el texto oficial de BCN pre-incrustado en bloques *literate* y los tramos/excepciones generados automáticamente.

---

## 6. PoC Realizado (`DL 824 Art. 52 y Art. 52 bis`)

El PoC completo se encuentra en [catala/dl824_art52_igc.catala_en](../catala/dl824_art52_igc.catala_en) e incluye:
- Texto literal de BCN (`data/corpus/6368.json`) para Art. 52 y Art. 52 bis.
- Escala exacta de los 8 tramos del IGC (hasta 13,5 UTA exento; 4% a 40%).
- Excepción por *default logic* para el tramo exento (`RegimenExentoArt52`) y para altas autoridades del Art. 52 bis (`RegimenAutoridadArt52Bis` > 150 UTA).
- 4 scopes de prueba `#[test]` alineados con `DL824_LIR.lean` (incluyendo la verificación de *splitting* `4 * 30 UTA < 120 UTA`).

Comandos para validar una vez instalado Catala:
```bash
clerk test catala/dl824_art52_igc.catala_en
catala js catala/dl824_art52_igc.catala_en
catala python catala/dl824_art52_igc.catala_en
```

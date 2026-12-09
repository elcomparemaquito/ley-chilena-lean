# Filosofía Jurídica y Utilidad Práctica de `ley-chilena-lean`: Del "CBO Lógico" a la Hermenéutica Explícita

**Autor:** Abogado Chileno Experto (`abogado-explicador`)  
**Marco Teórico:** Michael Bommarito (`compiling-the-law`), Friedrich Müller (*Teoría Estructurante del Derecho*), Robert Alexy (*Teoría de la Argumentación Jurídica*) y Douglas Walton (*Esquemas Argumentativos y Cuestiones Críticas*), a partir del debate contemporáneo sobre formalización jurídica impulsado por Lexifina y la crítica metodológica de Raphael Pizani (`@pizaniadv`).

---

## 1. El Dilema Central del "Derecho como Código" (*Law as Code*)

La irrupción de demostradores interactivos de teoremas como **Lean 4** y lenguajes de programación literaria jurídica como **Catala** ha reabierto una pregunta clásica de la filosofía del derecho con urgencia práctica inmediata: **¿Qué significa exactamente "compilar una ley" y para qué le sirve —sin engañarlo— a un legislador, a un juez, a un abogado litigante o a un ciudadano?**

En la práctica reciente han chocado dos posturas extremas, ambas insatisfactorias cuando se toman de manera aislada:
- **El tecno-deductivismo ingenuo:** Creer que el texto publicado en el Diario Oficial es un programa determinista unívoco y que, si un archivo `.lean` compila sin `sorry`, la máquina ha producido *"la única respuesta jurídicamente verdadera"*, ocultando bajo el prestigio de las matemáticas decisiones interpretativas discutibles.
- **El escepticismo paralizante (o la resignación al LLM probabilístico):** Sostener que, como el derecho requiere interpretación humana y ponderación, toda formalización lógica es inútil, dejando a abogados y ciudadanos a merced de modelos de lenguaje que alucinan feriados, confunden días hábiles judiciales con administrativos, mezclan leyes derogadas con leyes en vacancia legal y fallan en aritmética tributaria o laboral básica.

La arquitectura de **`ley-chilena-lean` (`v1.1`)** resuelve esta tensión integrando **el pragmatismo institucional de Michael Bommarito** con **el rigor epistemológico de Friedrich Müller, Robert Alexy y Douglas Walton** (articulado en la crítica de Raphael Pizani). El resultado no es un "juez robot", sino una infraestructura de **certeza deductiva auditable con hermenéutica explícita**.

---

## 2. Primer Pilar: Michael Bommarito y el *"CBO Score for Logic"* (Higiene Legislativa Pre-Votación)

En su análisis sobre la compilación formal de textos legales (`compiling-the-law`), **Michael Bommarito** propone una analogía institucional luminosa para los parlamentos democráticos: **crear un *"CBO Score for Logic"* (un Informe de Consistencia Lógica equivalente al informe de impacto fiscal de la *Congressional Budget Office*)**.

### ¿Por qué la analogía con la CBO (o con los Informes Financieros DIPRES / BCN en Chile) es decisiva?

Cuando en Estados Unidos la CBO —o en Chile la Dirección de Presupuestos (DIPRES) y las asesorías técnicas de la Biblioteca del Congreso Nacional (BCN)— emite un informe financiero sobre un proyecto de ley:
1. **No reemplaza la soberanía política:** El órgano técnico jamás le dice al Congreso si *debe* o *no debe* aprobar una reforma tributaria, laboral o administrativa, ni decide qué valor constitucional pesa más.
2. **Audita la consistencia mecánica antes de votar:** Verifica que las sumas cuadren, que las partidas presupuestarias citadas existan y que los supuestos aritméticos no se contradigan entre sí.

Trasladado a la técnica legislativa, un **"CBO Lógico"** audita el borrador de un proyecto de ley y sus indicaciones parlamentarias **al menos 72 horas antes de su votación en sala o comisión**, publicando un reporte técnico, neutral y verificable que detecta **errores involuntarios de redacción (*drafting bugs*)** sin inmiscuirse en el mérito político:
- **Referencias colgantes (`referenciaColgante`):** Una indicación deroga el inciso 2° de un artículo mientras otra indicación aprobada en la misma sesión sigue remitiendo a ese inciso 2° recién eliminado, o cita un número de ley inexistente.
- **Colisiones y saltos de numeración (`designacionDuplicada` / `saltoNumeracion`):** Dos indicaciones paralelas (una del Ejecutivo y otra parlamentaria) insertan simultáneamente un nuevo *"numeral 1°"* en el mismo artículo.
- **Contradicciones internas de régimen (`contradiccion`):** Un mismo artículo mezcla *"días hábiles administrativos"* y *"días corridos"* para el mismo trámite sin regla de desambiguación.
- **Condiciones vacuas o bordes huérfanos (`condicionVacua`):** Umbrales que cubren `< 6 meses` y `> 6 meses` olvidando definir qué ocurre exactamente en `= 6 meses`, o plazos modificados a `0` días.

Ningún senador o diputado introduce **a propósito** una referencia a un inciso inexistente ni dos numerales `1°` repetidos: esos defectos no son "textura abierta deliberada", son **errores de compilación legislativa** que luego cuestan años de litigación inútil a los ciudadanos.

---

## 3. Segundo Pilar: La Crítica Metodológica de Raphael Pizani (Müller, Alexy y Walton)

Ahora bien, ¿qué ocurre una vez que la ley ya fue promulgada y un abogado, juez o ciudadano usa un motor formal en Lean 4 para calcular un plazo, un impuesto, una prescripción o un finiquito? Aquí entra con toda su fuerza la advertencia teórico-jurídica formulada por **Raphael Pizani (`@pizaniadv`)** a partir de tres grandes tradiciones de la metodología jurídica contemporánea:

### A. Friedrich Müller (*Teoría Estructurante del Derecho*): *Normtext ≠ Rechtsnorm*

En la metódica estructurante de **Friedrich Müller**, es un error categorial confundir:
- El ***Normtext* (Texto Normativo):** El enunciado lingüístico oficial publicado en el Diario Oficial y almacenado por la BCN bajo un `idNorma` (los signos en el papel o XML).
- La ***Rechtsnorm* (Norma Jurídica):** La regla jurídica concretizada que efectivamente resuelve un caso, construida por el intérprete al articular el *programa normativo* (*Normprogramm*, obtenido mediante cánones gramaticales, sistemáticos, históricos y teleológicos) con el *ámbito normativo* (*Normbereich*, la estructura real del sector social regulado).

**Consecuencia directa para Lean 4:** Ningún programador "compila directamente el Diario Oficial" sin mediación humana. Cada vez que escribimos una función en Lean 4 o Catala, **estamos codificando una *Rechtsnorm* producto de una elección hermenéutica sobre el *Normtext***.

Por ejemplo, el *Normtext* del **Art. 510 del Código del Trabajo** dice en su inciso 1° que *"los derechos regidos por este Código prescribirán en el plazo de dos años"*, y en su inciso 2° que *"en todo caso, las acciones provenientes de los actos y contratos a que se refiere este Código prescribirán en seis meses contados desde la terminación de los servicios"*. Decidir cuándo aplica `24 meses` y cuándo `6 meses` **no es una operación aritmética**: es una **concretización hermenéutica** (resuelta en Chile por la Unificación de Jurisprudencia de la Cuarta Sala de la Corte Suprema a la luz del principio de irrenunciabilidad del Art. 5° inc. 2° CT).

### B. Robert Alexy (*Teoría de la Argumentación Jurídica*): *Justificación Interna* vs. *Justificación Externa*

Siguiendo la distinción clásica de Jerzy Wróblewski desarrollada por **Robert Alexy**:
1. **Justificación Interna (*interne Rechtfertigung*):** Evalúa si una conclusión jurídica se sigue **lógica y deductivamente** de las premisas normativas y fácticas adoptadas. Aquí entran el silogismo práctico, la aritmética exacta de tramos en UTA o centésimos de UF, el recorrido discreto del calendario gregoriano sobre 215 feriados oficiales y la ausencia de contradicción formal. **Esto —y exactamente esto— es lo que Lean 4 certifica con certeza matemática (`0 sorry`, `0 axiom`).**
2. **Justificación Externa (*externe Rechtfertigung*):** Evalúa la **fundamentación racional, dogmática, jurisprudencial, constitucional y empírica de las premisas mismas**: *¿por qué* elegimos aplicar supletoriamente el Art. 66 CPC (sábado hábil) y no el Art. 10 CT (sábado inhábil) a los juicios ante el TTA? *¿Por qué* calificamos un bono como contractual y no como mínimo legal irrenunciable? *¿Existe* o no sustancia económica real bajo el Art. 4 bis CT? **Ningún verificador de tipos demuestra la justificación externa.**

> [!WARNING]
> **El peligro de ocultar la hermenéutica dentro del compilador:** Cuando un sistema de *Law as Code* entierra silenciosamente una elección interpretativa controvertida dentro de una definición de Lean 4 y presenta el resultado simplemente como *"Verificado matemáticamente"*, comete una **falacia epistémica grave**: disfraza una **justificación externa contingente y debatible** con la autoridad de una **justificación interna necesaria**, cerrando artificialmente el debate jurídico.

### C. Douglas Walton (*Teoría de la Argumentación y Derrotabilidad*): *Cuestiones Críticas* (*Critical Questions*)

Finalmente, **Douglas Walton** demuestra que el razonamiento jurídico práctico opera mediante **esquemas argumentativos derrotables (*defeasible argumentation schemes*)**. Incluso cuando la deducción interna es impecable y la premisa hermenéutica estándar es pacífica, la conclusión jurídica es siempre *prima facie* y puede ser **derrotada** en un litigio real si se activa alguna de las **Cuestiones Críticas (*Critical Questions*)** asociadas al esquema:
- **Excepción de especialidad (*lex specialis* no invocada):** *"Calculó 4 años de prescripción mercantil bajo el Art. 822 CCom, pero ¿está el crédito documentado en un pagaré afecto a la prescripción especial de 1 año del Art. 98 de la Ley N° 18.092?"*
- **Cláusula antielusiva o de sustancia fáctica:** *"La división de 120 UTA entre 4 socios ahorra 16,04 UTA en la tabla del Art. 52 LIR, pero ¿existe sustancia económica bajo la NGA (Art. 4 bis CT) o hay un retiro desproporcionado afecto al impuesto multa del 40% (Art. 14 A N° 9 LIR)?"*
- **Control concreto de constitucionalidad:** *"El plazo del Art. 141 de la Ley N° 21.325 venció al día 10 corrido, pero ¿procede acción constitucional de Amparo (Art. 21 CPR) por falta de ponderación de arraigo familiar o inaplicabilidad ante el TC (Art. 93 N° 6 CPR)?"*
- **Hechos extintivos, suspensivos o invalidantes conexos:** *"El finiquito suma 1.377,00 UF bajo los topes legales, pero ¿estaban impagas las cotizaciones previsionales activando la nulidad del despido (Ley Bustos, Art. 162 CT) o firmó el trabajador sin reserva específica de derechos?"*

---

## 4. Nuestro Pivote de Producto (`ley-chilena-lean v1.1`): Dos Vías de Utilidad Real

Lejos de anular el valor de Lean 4, la síntesis entre **Bommarito** y **Müller / Alexy / Walton** define exactamente cómo construir software jurídico **honesto, auditable y extraordinariamente útil** en dos frentes complementarios:

```mermaid
flowchart TD
    subgraph TrackA["Vía A: CBO Lógico Legislativo (Pre-Votación en el Congreso)"]
        B1["Boletín / Comparado de Indicaciones (Normtext en formación)"] --> B2["Simulador Formal Lean 4 (auditar-boletin)"]
        B2 --> B3["Reporte Público 72h antes de votar (cbo_logico)"]
        B3 --> B4["Detecta referencias colgantes, numerales duplicados y contradicción hábiles/corridos SIN invadir mérito político"]
    end

    subgraph TrackB["Vía B: Litigación y Asesoría con Hermenéutica Explícita (Derecho Vigente)"]
        L1["Normtext BCN Sellado con SHA-256 (313 arts. Nivel B + Vigencias Point-in-Time)"] --> L2["Capa 1: Justificación Interna (Lean 4 / Catala: 0 sorry, 0 alucinación aritmética o de calendario)"]
        L2 --> L3["Capa 2: Elección Hermenéutica Explícita (Alexy / Müller: qué tesis construyó la Rechtsnorm)"]
        L3 --> L4["Capa 3: Cuestiones Críticas Derrotantes (Walton: hechos, lex specialis o inaplicabilidad que revierten el cálculo)"]
    end
```

### Vía A — "CBO Lógico Legislativo" (`auditar-boletin --json`)

Diseñado para **asesores parlamentarios, secretarías de comisiones del Senado y la Cámara, BCN, ministerios y centros de estudio**. Opera estrictamente sobre la higiene estructural del *Normtext* antes de que el proyecto se convierta en ley:
- Emite un bloque estructurado `cbo_logico` que certifica si el borrador presenta defectos formales (`estado_aprobacion_borrador`, `requiere_correccion_antes_de_votacion`), bajo el estándar de publicación previa de **72 horas (`publicacion_previa_horas: 72`)** y declarando expresamente su frontera democrática: **`"Audita técnica legislativa (Normtext), no mérito político"`**.
- Permite corregir en minutos —como se demuestra en el `Boletín 16999-07`— las mismas fracturas de plazos y remisiones rotas que hoy generan miles de causas de admisibilidad en Cortes y tribunales chilenos.

### Vía B — "Justificación Interna Explícita + Elección Hermenéutica + Cuestiones Críticas de Walton" (CLI, MCP y Web)

Diseñado para **abogados litigantes, jueces, contadores, defensores laborales/tributarios, asistentes de IA conectados por MCP y ciudadanos**. Cada salida de `leychilena` (`plazo`, `igc`, `prescripcion`, `finiquito`, `vigencia`), del servidor MCP (`ley-chilena-mcp`) y de los **Certificados de Explicabilidad Web (`web/`)** separa de forma transparente las **tres capas epistemológicas**:

| Motor | 1. Justificación Interna (Lean 4 / Catala) | 2. Elección Hermenéutica Explícita (Müller / Alexy) | 3. Cuestiones Críticas que Derrotan el Cálculo (Walton) |
|---|---|---|---|
| **`plazo`** | Cómputo exacto sobre calendario gregoriano + 215 feriados oficiales 2020–2030 + reglas de prórroga y carta certificada (+3 días). | Declara el estatuto procesal elegido: p. ej., en TTA aplica jurisprudencia CS (`Arts. 131 y 148 CT → Art. 66 CPC`, sábado hábil) frente a sede administrativa SII (`Art. 10 CT`, sábado inhábil). | ¿Hubo entorpecimiento electrónico acreditado (`Ley 20.886`)? ¿Aplica feriado territorial (Arica y Parinacota, Chillán o Chillán Viejo) o bancario (`Art. 38 LGB`)? ¿Cuál fue la fecha fehaciente de recepción en Correos en carta certificada? |
| **`igc`** | Aritmética exacta en diezmilésimos de mUTA sobre los 8 tramos del `Art. 52 LIR` (o `Art. 52 bis b)` autoridades) sin error de redondeo. | Tributación individual pura por contribuyente sobre base imponible neta determinada, asumiendo distribución proporcional lícita cuando `socios > 1`. | ¿Supera el test de sustancia económica de la **NGA (`Arts. 4 bis–quinquies CT`)**? ¿Hay **retiro desproporcionado** entre relacionados afecto al **40% (`Art. 14 A N° 9 / Art. 21 LIR`)**? ¿Ejercen todos los socios en soc. de profesionales (`Art. 42 N° 2`)? ¿Aplica declaración conjunta forzada de cónyuges (`Art. 53 LIR`)? |
| **`prescripcion`** | Comparación exacta en meses contra el umbral formal del régimen seleccionado (`12`, `36`, `48`, `60` o `120` meses). | explicita qué tesis interpretativa se activó: en laboral, **6 meses** contractual (`Art. 510 inc. 2°`) vs. **24 meses** derecho mínimo irrenunciable (`--derecho-minimo-legal`, `Art. 510 inc. 1°` / Cuarta Sala CS); en civil/comercial, efecto de `--acreedor-incapaz` (`Art. 2520 CC` vs. `Art. 822 inc. 2° CCom`). | ¿Existe *lex specialis* cambiaria (`1 año` pagaré/letra, `Art. 98 Ley 18.092`) o prescripción civil de corto tiempo sin suspensión (`Art. 2524 CC`)? ¿Hubo interrupción civil por notificación válida (`Art. 2503 CC` / personal en `Art. 100 Ley 18.092`) o suspensión ante la Inspección del Trabajo (`Art. 510 inc. 6° CT`)? |
| **`finiquito`** | Cálculo exacto en `CentUF` aplicando topes (`90 UF` Art. 172; `11 años` Art. 163), fracción `> 6 meses` y recargos (`30%–100%` Art. 168). | Aplica régimen general post-1981 con topes legales (`Art. 163 y 172 CT`) y base de última remuneración mensual devengada, salvo activación explícita de `--sin-tope-11` (`Art. 7° transitorio CT`). | ¿Están pagadas las cotizaciones previsionales o procede **nulidad del despido (*Ley Bustos*, `Art. 162 CT`)**? ¿Firmó el trabajador finiquito con poder liberatorio o estampó **reserva específica de derechos**? ¿Declarará el juez improcedente la causal para activar el recargo y devolución AFC? ¿Existe contrato colectivo sin tope de 90 UF? |
| **`vigencia`** | Resolución determinista de intervalos temporales sobre `fechaHecho` (`vigente`, `enVacanciaLegal`, `derogada`). | Aplica irretroactividad por defecto (`Art. 9° CC`) y fechas oficiales de entrada en vigor / vacancia (`Art. 7° CC`, `Ley 21.850`, `Ley 21.719/21.855`, `Ley 21.561`). | ¿Rige una disposición transitoria especial para procedimientos ya iniciados (*ultractividad*, `Art. 24 LERL`) o fecha de pago efectivo (`Circular SII N° 1/2025` en `Ley 21.713`)? ¿Existe requerimiento de inaplicabilidad pendiente (`Art. 93 N° 6 CPR`)? |

---

## 5. Comparación Práctica: ¿Por Qué Esta Arquitectura Supera a Ambas Alternativas?

| Dimensión | LLM Puro (ChatGPT / Claude sin motor formal) | "Law-as-Code" Ingenuo (Caja negra deductivista) | **`ley-chilena-lean` (Bommarito + Müller/Alexy/Walton)** |
|---|---|---|---|
| **Aritmética de tramos, UF y calendarios con feriados reales** | Frecuentes errores de 1–3 días, invención de feriados y errores en tramos/topes. | Exacta. | **Exacta y demostrada en Lean 4 (`0 sorry`, `1.000/1.000` paridad diferencial, `110/110` benchmark).** |
| **Vigencia temporal (*point-in-time*) y vacancias legales** | Mezcla textos históricos de entrenamiento con leyes aún en vacancia (ej. Ley 21.719). | Suele congelar una sola foto estática sin dimensión temporal. | **Motor explícito por `--fecha-hecho` + sellado SHA-256 contra BCN (`313` arts. Nivel B).** |
| **Distinción *Normtext* vs. *Rechtsnorm* (Müller / Alexy)** | Opaca y probabilística. | **Peligrosa:** oculta la elección interpretativa del programador como si fuera "verdad matemática". | **100% explícita:** declara `eleccion_hermeneutica` junto a la prueba de `justificacion_interna` y expone flags para tesis alternativas (`--derecho-minimo-legal`, `--acreedor-incapaz`). |
| **Derrotabilidad en litigio real (Walton)** | Menciona advertencias genéricas e inconsistentes. | Ignora todo lo que queda fuera de los tipos cerrados. | **Accionable:** entrega `cuestiones_criticas_walton` específicas por materia para orientar la prueba y estrategia procesal del abogado. |
| **Aporte al proceso legislativo democrático (Bommarito)** | Revisión informal propensa a falsos positivos/negativos. | Intenta codificar políticas sustantivas rígidas. | **"CBO Lógico" neutral (`auditar-boletin`, 72h pre-votación):** limpia errores estructurales del *Normtext* respetando íntegramente la decisión política del Congreso. |

---

## 6. Conclusión: El Compilador como Aliado Crítico del Jurista

Cuando **Lean 4** se utiliza con conciencia metodológica, no empobrece la argumentación jurídica: **la libera de errores mecánicos indignos y eleva la calidad del debate hermenéutico**.

- En el **Congreso Nacional**, el *CBO Lógico* evita que los ciudadanos sufran durante décadas por un inciso citado tras haber sido derogado o por dos plazos contradictorios aprobados de madrugada.
- En el **estudio jurídico, el tribunal o la defensoría**, delegar la **justificación interna** (calendarios con feriados, topes en UF, escalas en UTA, fechas de vacancia legal) a un kernel formal verificado elimina el error aritmético y las alucinaciones de la IA, mientras que hacer explícitas la **elección hermenéutica (Alexy/Müller)** y las **cuestiones críticas derrotantes (Walton)** devuelve al abogado humano exactamente aquello en lo que es insustituible: **probar los hechos, argumentar la interpretación más justa y defender los derechos fundamentales en el caso concreto**.

Para revisar el análisis aplicado de cada una de las 11 trampas y asimetrías del derecho chileno bajo este enfoque, véase [`docs/explicacion-casos-abogado.md`](./explicacion-casos-abogado.md).

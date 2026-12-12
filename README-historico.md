> Archivo de la portada previa al lanzamiento de investigación 0.4. Consulta el [README actual](README.md) para abrir el taller, ver los resultados y descargar las ediciones. Las referencias de esta página describen hitos históricos.

# Ley Chilena en Lean 4 (`ley-chilena-lean`)

**Versión de investigación.** Este repositorio combina reglas ejecutables en Lean 4, un catálogo de textos y herramientas de revisión en JavaScript. Cada demostración depende de la regla implementada y sus supuestos. Está pendiente una validación jurídica independiente.

## Empieza aquí · Edición abierta de investigación 0.4

**¿Puede coincidir el líquido de un finiquito aunque haya dos diferencias?** Descarga y descomprime el código. Abre [el taller](web/abierto/index.html) en el navegador, sin instalar programas. Prueba a cambiar el descuento de $10.000 a $30.000. Después pulsa **Leer PDF ficticio**. Verás la lectura original y podrás corregir la cifra que el lector dejó pendiente. El ejemplo se procesa en tu equipo y no pide documentos personales.

[Siete ejercicios de otras preguntas](web/estudio.html) · [Guía de reproducción](docs/investigacion/v4/README.md) · [Informe técnico](docs/investigacion/v4/informe.md) · [Resultados y ejemplos de fallos](docs/investigacion/v4/resultados.json) · [Huellas de los ZIP](docs/investigacion/v4/ejecucion.md) · [Cómo contribuir](CONTRIBUTING.md)

En Lean se [demuestra](docs/investigacion/v4/Historias.lean) qué historias son posibles después del vencimiento para un acto y datos ya clasificados. Los experimentos informan por separado sobre 104.000 expedientes generados, 100 cambios dirigidos y 1.000 PDF sintéticos. El programa retuvo 950 de 5.000 cifras para revisión. Estas mediciones no evalúan la corrección jurídica de las premisas.

Para compartir el taller y el código de investigación, ejecuta desde la raíz con Python 3.11 y Node.js 22. La segunda línea requiere además Lean mediante elan.

```sh
python -X utf8 scripts/v04/empacar.py
python -X utf8 scripts/v04/verificar.py
```

En `output/edicion-0.4/` quedan **laboratorio.zip** para uso educativo y **metodos.zip** para crear una copia de código con licencia MIT, instrucciones, pruebas y avisos de terceros. Usa esos paquetes para compartir. Los ejemplos documentales de desarrollo, el historial y los estudios privados quedan fuera. El [piloto de importación](web/revisor-finiquito.html) se conserva por separado. La copia educativa solo trabaja con un PDF generado y montos ficticios.

**Chilean Law in Lean 4** is a research library for formal legal reasoning, statutory calculations and evidence available by a review date. Its offline demonstrator covers seven questions. The [paper](docs/investigacion/v3/paper.md) and [administrative supplement](docs/investigacion/v3_1/README.md) identify unreviewed legal premises and tested properties. Independent assessment is pending.

## Edición 0.3.1 · laboratorio sin conexión

En **Reposición** pulsa **Cargar ejemplo de julio**. Cambia el inicio del procedimiento del 30 de junio al 1 de julio y vuelve a comprobar la eficacia de la notificación. El anexo distingue las situaciones de la [Ley 21.806, arts. 76 y 77](https://www.bcn.cl/leychile/navegar?idNorma=1221118). Una fecha impresa por sí sola deja abierto el inicio del plazo. La demostración no establece cuándo fue eficaz la notificación.

El [cliente de reproducción](scripts/reproducir_informe.py) contrasta con Lean los resultados descargados de las siete preguntas. Tras compilar con `lake build leychilena`, usa `python -X utf8 scripts/reproducir_informe.py ruta/informe.json` con el archivo del laboratorio empaquetado. Los controles de autenticidad y la interpretación jurídica siguen a cargo de personas. [Pruebas y estado de entrega](docs/investigacion/v3_1/ejecucion.md).

**Actualización de seguridad del resultado.** Sustituye la edición 0.2 para revisar plazos. Podía acreditar un acto pese a otra constancia que negaba su ocurrencia hasta una fecha anterior al vencimiento. La edición 0.3 detecta ese conflicto y descarta filas futuras incompletas antes de validar sus demás campos.

[English research manuscript](docs/investigacion/v3/paper.md) · [Reproduction and limitations](docs/investigacion/v3/README.md) · [Source and proof register](docs/preguntas/registro.json)

Abre [el laboratorio](web/estudio.html) y cambia el corte del 14 al 16 de marzo de 2026. El comprobante del día 13 pasa a estar disponible. Puedes revisar el cómputo, agregar un respaldo contradictorio y guardar un informe JSON. Hay siete preguntas de investigación sobre trabajo, procedimiento administrativo, consumo y tributación.

La [guía de verificación y estado por pregunta](docs/investigacion/v3/README.md) acompaña al [artículo 0.3](docs/investigacion/v3/paper.md) y al [plan](docs/chilean-law-in-lean-4-plan.md). El paquete de demostración usa datos ficticios. El flujo PDF de desarrollo se conserva aparte. La revisión independiente y el permiso de publicación continúan pendientes.

El [registro de la ejecución local](docs/investigacion/v3/ejecucion.md) indica las huellas de los paquetes, las pruebas realizadas y los controles pendientes. La [ficha de reproducción](docs/investigacion/v3/acta-tecnica.md) permite registrar una evaluación técnica independiente.

En **Recargo judicial**, prueba el caso de 120 UF, catorce años y falta de aviso previo. La diferencia de 297 UF es una simulación. Agregar una lectura de sentencia cambia el apoyo documental. El programa mantiene los dos cálculos a la vista.

Para construir los archivos usa `python -X utf8 scripts/edicion.py` desde el repositorio. Abre `output/edicion-0.3.1/laboratorio/index.html` tras extraer `laboratorio.zip` en esa carpeta. No se distribuyen los documentos de prueba del revisor PDF.

## Investigación sobre evidencia y plazos

El [primer borrador del artículo](docs/investigacion/v1/paper.md) estudia qué puede concluirse con expedientes incompletos. Incluye un experimento de reposición administrativa en Lean, además del piloto laboral. La [guía de reproducción](docs/investigacion/v1/README.md) y el [protocolo para coordinar la revisión](docs/investigacion/v1/protocolo.md) distinguen los resultados técnicos de los 20 casos ficticios pendientes de dictamen.

## Probar el revisor de finiquito

Abre [el revisor local](web/revisor-finiquito.html) desde tu equipo. Puedes comparar dos PDF, corregir el borrador y revisar el plazo del art. 177 por separado. El botón **Probar finiquito real** carga un extracto anonimizado de un expediente público. **Ver ejemplo en otra pestaña** muestra un caso de fechas ficticio que no corresponde a ese expediente.

[Guía del piloto](docs/piloto-finiquito.md) · [Protocolo de revisión independiente](docs/revision-independiente.md) · [Captura de la revisión del plazo](docs/plazo177-revisor.png) · [Caso real y fuentes](web/ejemplos-pdf/caso-mmdh.md) · [Auditoría metodológica frente a Austria](docs/austria/README.md)

Para crear una copia local de desarrollo que incluye el caso documental y debe mantenerse fuera de la distribución pública, ejecuta **`python scripts/preview.py`**. El ZIP queda en `.lake/preview/finiquito-investigacion.zip`. Descomprime todos sus archivos antes de abrir el HTML. La generación usa una lista cerrada de ejemplos.

## Qué comprueban las pruebas

| Evidencia | Alcance | Comando |
|---|---|---|
| Biblioteca y CLI | 159 archivos bajo LeyChilena. Compilación y comprobación de las dependencias de los teoremas importados por la raíz. El control de auxiliares del compilador es informativo. | `lake build`, `lake build leychilena`, `lake env lean docs/austria/Audit.lean` |
| Evidencia | 461 pares de plazos, 790 pares adicionales de evidencia y 335 expedientes judiciales y 349 casos adicionales del anexo de inicio. | `python scripts/test_expediente.py`, `python scripts/test_evidencia.py`, `python scripts/test_premisa168.py`, `python scripts/test_inicio.py` |
| Métodos | Siete fichas y 27 ejemplos. Contraste de las cuatro tablas numeradas del artículo con el resultado técnico de los programas. | `python -X utf8 scripts/verificar_producto.py` con Catala 1.3.2 |
| Fuentes | Inventario de 313 huellas y 6.623 identificadores. Se contrastan patrones de 17 reglas. Sin corpus local se usan extractos guardados. | `python scripts/audit_drift.py --ci`, `python scripts/test_fuentes.py` |
| Escenarios | 110 resultados de regresión con 29 listas de precondiciones abiertas. Sin estimación de precisión jurídica. | `python scripts/run_blind_benchmark.py` |
| Implementaciones | 1.000 entradas Lean y JavaScript. El IGC tiene tolerancia de 0,011 UTA en dos campos. Se comparan fechas y los componentes del subtotal laboral. | `python scripts/test_differential.py` |
| Plazo del finiquito | 83 escenarios y 6 rechazos en Lean y JS. El usuario confirma la vía, los hechos y sus respaldos. | `python scripts/test_plazo177.py` |
| Calendario | 57 escenarios de CLI y controles adicionales del límite 2020–2030. | `python scripts/test_cli_plazos.py` |
| Navegador | Tres modelos con importes ficticios, extracto real, control de edición y cuatro estados del art. 177. Requiere Playwright y Chromium. | `python scripts/test_importacion_finiquito.py --paquete` |
| MCP y JS | La prueba de corpus de MCP requiere datos opcionales. | `python -m unittest discover -s mcp/tests`, `node --test web/tests/test_web_engine.mjs web/tests/test_revisor_finiquito.mjs web/tests/test_extraer_finiquito.mjs` |

El control compilado permite `propext`, `Classical.choice` y `Quot.sound` en dependencias de teoremas. Once ejemplos antes comprobados por evaluación nativa se demuestran con `decide`. Otros 16 se ejecutan como pruebas de regresión `#guard`. Los motores del navegador, el OCR y los archivos Catala quedan fuera de esa garantía.

## Inventario histórico del proyecto

Las secciones siguientes describen el trabajo previo, incluidas hipótesis normativas, ejemplos y cifras históricas de cobertura. No utilizar sus afirmaciones de vigencia como dictamen actual. La edición de investigación se limita a las siete preguntas de su registro y a las propiedades comprobadas allí.

## Fundamentos Intelectuales, Jurídicos y Técnicos

El diseño de `ley-chilena-lean` articula cinco tradiciones complementarias de ingeniería formal, técnica legislativa y metodología del derecho (desarrolladas en profundidad en **[`docs/filosofia-y-utilidad-practica.md`](docs/filosofia-y-utilidad-practica.md)**):

### 1. Alan Yahya y Lexifina: Las Leyes como Sistemas Formales Auditables
Inspirado directamente en la investigación de **Alan Yahya y [Lexifina](https://lexifina.com/blog/logical-errors-in-us-law)** sobre detección formal de errores lógicos en legislación real (como el análisis de referencias rotas y colisiones estructurales en proyectos del Congreso de EE. UU.) y en el corpus histórico **[`lexifina/chile-law`](https://github.com/lexifina/chile-law)** (que modela `382` cuerpos legales chilenos y `4.622` versiones históricas como una historia verificable en Git). Aplicar verificación formal al derecho positivo chileno expone asimetrías matemáticas, *cliff effects* (efectos acantilado) y fracturas de plazos invisibles a la lectura manual aislada.

### 2. Michael Bommarito: Un *"CBO Score for Logic"* (CBO Lógico Legislativo)
Siguiendo la propuesta institucional de **Michael Bommarito** en [*"Compiling the Law"* (`michaelbommarito.com/blog/compiling-the-law/`)](https://michaelbommarito.com/blog/compiling-the-law/): así como la *Congressional Budget Office* (o en Chile los informes financieros de DIPRES y asesorías de la BCN) evalúa la consistencia presupuestaria de un proyecto de ley antes de votarlo **sin reemplazar la decisión política del Parlamento**, el Congreso necesita un **"CBO Lógico"**. Publicado **72 horas antes de la votación**, nuestro linter formal (`auditar-boletin`) detecta referencias colgantes a incisos derogados, numerales duplicados, condiciones vacuas y mezclas accidentales de días hábiles con días corridos en indicaciones parlamentarias, saneando el texto legal sin invadir jamás el mérito político.

### 3. Raphael Pizani (`@pizaniadv`), Friedrich Müller, Robert Alexy y Douglas Walton: Hermenéutica Explícita y Derrotabilidad
Un sistema serio de *Law as Code* no puede caer en el deductivismo ingenuo de fingir que "el Diario Oficial se compila solo" hacia una única verdad matemática oculta. Recogiendo la crítica metodológica de **Raphael Pizani (`@pizaniadv`)** fundada en tres pilares de la teoría del derecho:
- **Friedrich Müller (*Teoría Estructurante del Derecho — Normtext ≠ Rechtsnorm*):** Lo que publica el Diario Oficial o almacena la BCN es solo el ***Normtext*** (texto normativo). La ***Rechtsnorm*** (norma jurídica aplicable al caso) es siempre el resultado de un proceso estructurado de concretización interpretativa. Todo archivo `.lean` codifica una elección hermenéutica que debe declararse a plena luz.
- **Robert Alexy y la justificación interna y externa.** Lean comprueba las propiedades demostradas a partir de los supuestos formalizados. Seleccionar y justificar una interpretación aplicable al caso exige revisión jurídica.
- **Douglas Walton (*Esquemas Argumentativos y Cuestiones Críticas*):** El razonamiento jurídico es estructuralmente **derrotable (*defeasible*)**. Toda conclusión deductiva *prima facie* puede revertirse en litigio si concurre una excepción de *lex specialis*, una cláusula antielusiva (como la NGA tributaria), una causal fáctica de suspensión/interrupción o una inaplicabilidad constitucional (**Cuestiones Críticas de Walton**).

Por ello, **cada salida de `ley-chilena-lean` en la CLI, en el servidor MCP y en los Certificados Web separa explícitamente tres capas**:
1. **`justificacion_interna`** describe las operaciones efectuadas por el motor seleccionado.
2. **`eleccion_hermeneutica`:** Qué premisa interpretativa construyó la regla aplicada (p. ej., tesis de Unificación de la Cuarta Sala de la Corte Suprema en el Art. 510 inc. 1° CT vs. regla contractual de 6 meses del inc. 2°).
3. **`cuestiones_criticas_walton`:** Lista accionable de preguntas fácticas, probatorias, constitucionales o de especialidad capaces de derrotar el cálculo en un juicio real.

### 4. Catala / Inria (Denis Merigoux et al. y Sarah Lawsky): *Literate Programming* y *Default Logic*
Los tres archivos de `catala/` se prueban con Catala 1.3.2. La [comparación reproducible](scripts/test_catala.py) cubre la escala ordinaria y seis escenarios de indemnizaciones. El navegador ejecuta JavaScript escrito por separado. El archivo de plazos de Catala solo clasifica días.

### 5. Fuentes Normativas Oficiales: BCN / Ley Chile y Contraste Histórico con `legalize-cl`
- **[Biblioteca del Congreso Nacional de Chile](https://www.bcn.cl/leychile).** El inventario `data/bcn_hashes.json` contiene 313 huellas. La comprobación de patrones de 17 reglas puede usar extractos locales. No establece por sí sola qué versión corresponde a cada caso. Para la edición 0.3 se registraron también [lecturas de tres pasajes](docs/preguntas/lecturas-bcn.json).
- **Contraste histórico en Git — [`legalize-cl`](https://github.com/legalize-dev/legalize-cl) y [`lexifina/chile-law`](https://github.com/lexifina/chile-law):** Utilizados para validación cruzada de textos consolidados (`CL-{idNorma}.md`, `6.401` normas en `legalize-cl`) y trazabilidad histórica de vigencias *point-in-time*. *(Nota de transparencia documental: ni `data/legalize-cl` ni `data/chile-law` incluyen carpetas o archivos de jurisprudencia judicial/administrativa; los `110` escenarios de regresión evaluados en el proyecto provienen del dataset curado [`benchmarks/casos_ciegos_v1.json`](benchmarks/casos_ciegos_v1.json)).*

---

## Arquitectura del Sistema

```mermaid
flowchart TB
    subgraph S1["1. Fuentes Oficiales y Sellado"]
        direction LR
        BCN["BCN / Ley Chile<br/>XML Oficial en Vivo"] --> HASH["Sellado SHA-256<br/>313 arts. + 215 Feriados"]
        HIST["lexifina/chile-law<br/>y legalize-cl"] --> HASH
    end

    subgraph S2["2. Implementaciones"]
        direction LR
        LEAN["Lean 4 · biblioteca y CLI"] <-->|"1.000/1.000<br/>Diff Test"| CAT["JavaScript · navegador"]
    end

    HASH --> S2

    subgraph S3["3A. Vía Legislativa (Bommarito)"]
        LINT["LintBoletines<br/>auditar-boletin"] --> CBO["CBO Lógico<br/>Reporte 72h Pre-Voto"]
    end

    subgraph S4["3B. Vía Forense y Ciudadana (Müller / Alexy / Walton)"]
        direction TB
        CLI["CLI leychilena"] --> MCP["Servidor MCP<br/>Agentes IA"]
        WEB["Web Client-Side<br/>Calculadoras JS"]
        OUT["Salida Tripartita:<br/>Justificación Interna · Elección Hermenéutica · Walton"]
        MCP --> OUT
        WEB --> OUT
    end

    LEAN --> LINT
    LEAN --> CLI
    CAT --> WEB
```

### Cobertura Normativa en Dos Niveles
- **Nivel B (Semántica Profunda, Reglas Ejecutables y Teoremas):** Constitución Política (`CPR`), Código Civil (`CC`), Código del Trabajo y Finiquito (`CT`), Código Tributario (`DL 830`), Código de Procedimiento Civil (`CPC`), Código Procesal Penal (`CPP`), Código Penal (`CP`), Código de Comercio (`CCom`), Código Orgánico de Tribunales (`COT`), Procedimiento Administrativo (`Ley 19.880`), Bases de la Administración (`LOC 18.575`), Protección al Consumidor (`Ley 19.496`), Letra de Cambio y Pagaré (`Ley 18.092`), Impuesto a la Renta (`DL 824 LIR`), IVA (`DL 825`), Insolvencia y Reemprendimiento (`Ley 20.720`), Compras Públicas (`Ley 19.886` / `Ley 21.634`), Transparencia (`Ley 20.285`), Datos Personales (`Ley 19.628` y `Ley 21.719` / `Ley 21.855`) y Migración (`Ley 21.325`).
- **Nivel A (Integridad Estructural, Vigencia y Grafo de Citas):** Los **14 Códigos de la República** completos (incluyendo Aguas, Sanitario, Minería, Aeronáutico, Justicia Militar y Procedimiento Penal), **90 leyes citadas** (`LeyChilena/LeyesCitadas/`), auditoría aritmética sobre **8.768 artículos** nucleares (`vigentes + derogados + transitorios = total`) y manifiesto sharded de **22.811 normas** (`lakefile.sharded.toml`).

---

## Ejemplos históricos y supuestos de cálculo

Los siguientes ejemplos corresponden a los supuestos documentados en `LeyChilena/Analisis/*.lean` y explicados con profundidad práctica para abogados y ciudadanos en **[`docs/explicacion-casos-abogado.md`](docs/explicacion-casos-abogado.md)**:

1. **El "Sábado Mágico" en Fiestas Patrias 2026 (`2026-09-14 + 15 días`):** Un mismo plazo de 15 días vence el **sábado `2026-10-03`** en juicio tributario ante el **TTA** o sede civil (`CPC Art. 66`, aplicable al TTA por `CT Arts. 131 y 148`: **el sábado es hábil**), pero recién el **martes `2026-10-06`** en etapa administrativa ante el **SII** o la Administración (`CT Art. 10` y `Ley 19.880 Art. 25`: **el sábado es inhábil**), y el **`2026-09-29`** en días corridos (`CC Art. 50`). Confundir sede SII con sede TTA cuesta perder el juicio por 3 días de extemporaneidad.
2. **Temporalidad *Point-in-Time* y Vacancia Legal (`--fecha-hecho`):**
   - El **Art. 53 de la Ley N° 19.880** (invalidación administrativa) fue reducido de **2 años a 1 año** por el `Art. 4 de la Ley N° 21.850` (`DO 2026-10-17`), acentuando la asimetría frente a los **3 y 6 años** del SII (`CT Art. 200`) y al silencio negativo fiscal (`Art. 65 Ley 19.880`).
   - La nueva **Ley N° 21.719 de Datos Personales** se encuentra en **vacancia legal hasta el `2027-10-15`** (prorrogada por la `Ley N° 21.855`), manteniéndose hoy plenamente vigente el *habeas data* civil de **2 días hábiles** del **Art. 16 de la Ley N° 19.628** (en superposición práctica con el amparo de transparencia de `20 + 15 días hábiles` de la `Ley N° 20.285` ante órganos públicos).
3. **Arbitraje de Tramos en Global Complementario (*Income Splitting* en `120 UTA`):** Bajo el `Art. 52 DL 824 (LIR)`, `120 UTA` en 1 persona pagan **`18,68 UTA`** (marginal `30,4%`), mientras divididas entre 4 socios reales de `30 UTA` pagan **`2,64 UTA`** (marginal `4,0%`, ahorro de `16,04 UTA` / `85,9%`). El modelo formaliza a la vez los **4 muros legales reales** que sancionan el fraccionamiento artificial: **Norma General Antielusión (`NGA, Arts. 4 bis–quinquies CT`)**, **retiros desproporcionados gravados con impuesto único del `40%` (`Art. 14 A N° 9 / Art. 21 LIR`)**, ejercicio efectivo de todos los socios en **sociedades de profesionales (`Art. 42 N° 2 LIR`)** y reglas de **cónyuges (`Art. 53 LIR`)**.
4. **Subtotal de indemnizaciones, Efectos Acantilado y Topes Legales (`1.377,00 UF`):** Para un sueldo de `120 UF`, `14 años` de servicio, despido improcedente por `Art. 161` y `sin aviso previo`, el doble recorte legal de **`90,00 UF` (`Art. 172 CT`)** y **`11 años / 330 días` (`Art. 163 CT`, salvo contratos previos al `14-ago-1981`)** más mes de aviso (`90 UF`) y recargo del `30%` (`297 UF`, `Art. 168 a)`) arroja exactamente **`1.377,00 UF`** (`137.700 CentUF`). Modela también el piso mínimo de `>= 1 año`, la fracción estricta `> 6 meses` (`3a 6m → 3a` vs. `3a 7m → 4a`), recargos del `30%` al `100%`, el salto de caducidad `60 → 90 días hábiles` con reclamo en la Inspección y la nulidad por cotizaciones impagas (*Ley Bustos*, `Art. 162 CT`).
5. ***Linting* Legislativo de Boletines del Congreso (`Boletín 16999-07`):** Simulación formal de indicaciones parlamentarias y del Ejecutivo que atrapa antes de votar `referenciaColgante` (citar un inciso derogado por una indicación previa o un `idNorma` inexistente), `contradiccion` (mezclar `diasHabilesAdmin` y `diasCorridos` en el mismo artículo) y `designacionDuplicada` (dos indicaciones insertando el numeral `"1°"` en el Art. 53).
6. **La Trampa Tributaria del Pago sin Reclamo (`CT Art. 126 N° 2` vs. `Art. 124 inc. 3°`):** Pagar una liquidación o giro cierra la vía administrativa de devolución de 3 años del `Art. 126` (salvo *error manifiesto* aritmético/ostensible), pero si el pago se realiza **dentro de los 90 días hábiles** (`Art. 24 inc. 3°`), el **`Art. 124 inc. 3° CT` amplía a `1 año` el reclamo judicial ante el TTA**, deteniendo además el nuevo **interés penal diario CMF + 3,5%** instaurado por la **`Ley N° 21.713`** desde el `2025-01-01`.
7. **Fractura Interna en Migración (`Ley N° 21.325`):** Dentro de la misma ley, las sanciones migratorias menores admiten recursos administrativos en **días hábiles administrativos** (`Arts. 139 y 179` → `Ley 19.880 Art. 25`), pero la **expulsión** queda excluida de la vía administrativa y encerrada en un reclamo judicial de apenas **`10 días corridos`** ante la Corte de Apelaciones (`Art. 141`, con efecto suspensivo y deber de ponderar arraigo familiar `Art. 129`, sin perjuicio del Amparo Constitucional del `Art. 21 CPR`).
8. **Menores e Incapaces Desprotegidos en lo Comercial y la *Lex Specialis* del Pagaré:** Un crédito civil ordinario (`5 años`, `Art. 2515 CC`) **se suspende** a favor de menores e incapaces hasta por **`10 años` (`Arts. 2509 y 2520 CC`)**; un crédito mercantil ordinario (`Art. 822 inc. 2° CCom`) dura **`4 años` y corre contra incapaces sin suspensión alguna**; y si el crédito consta en un **pagaré o letra de cambio**, la *lex specialis* de la **`Ley N° 18.092 (Arts. 98, 100 y 107)`** reduce la prescripción a **`1 año`** con interrupción estrictamente personal.
9. **Brecha Etaria Sexuada en el Código Civil (`Art. 26 CC`: 12 vs. 14 años):** El texto vigente del `Art. 26 CC` mantiene la salida de la impubertad (y el paso de incapacidad absoluta a relativa, `Art. 1447 CC`) a los **12 años para la mujer** y a los **14 años para el varón** (con efectos opuestos a los 13 años en nulidad absoluta vs. relativa, obligaciones naturales y cauciones), chocando frontalmente con la igualdad constitucional (`CPR Art. 19 N° 2`) y la neutralidad laboral (`CT Art. 13`).
10. **Insolvencia vs. Prelación Civil (`Ley N° 20.720 Art. 244` vs. `CC Art. 2472 N° 4, 5 y 8`):** Aunque los gastos concursales y honorarios del Veedor/Liquidador gozan de preferencia `N° 4` sobre las indemnizaciones generales del `N° 8`, el sistema consagra un escudo protector intermedio en el **`Art. 2472 N° 5 CC` (`Art. 163 bis CT` y `Art. 244 N° 2 Ley 20.720`, reforzado por `Ley N° 21.563`)** que permite pagar administrativamente y sin verificación previa las remuneraciones, cotizaciones e indemnizaciones de liquidación **hasta `90 UF`**.
11. **Unificación Laboral (`Art. 510 CT`) y Suspensión Civil (`Art. 2520 CC`) como Flags Hermenéuticos Explícitos:** Siguiendo a la Cuarta Sala de la Corte Suprema, `--derecho-minimo-legal` distingue la prescripción de **`24 meses`** para derechos legales irrenunciables (`Art. 510 inc. 1° CT`) frente a los **`6 meses`** post-término de estipulaciones contractuales (`inc. 2°`), mientras `--acreedor-incapaz` activa la suspensión civil de **`120 meses`** (`Art. 2520 CC`) y confirma la no-suspensión comercial de **`48 meses`** (`Art. 822 inc. 2° CCom`).

---

## Regresión de escenarios jurídicos

El modo automático compara la salida de un motor por caso (107 CLI y 3 JS) con las salidas esperadas de 110 escenarios. Las etiquetas institucionales son las del conjunto de ejemplos. Las regresiones normativas se cuentan aparte. [Casos](benchmarks/casos_ciegos_v1.json) · [Informe](docs/reporte-benchmark-v1.md)

| Etiqueta de la ficha | Casos | Coincidencias | Materias Evaluadas |
|---|---|---|---|
| **Corte Suprema (CS)** | `35` | **`35 / 35` (`100,0%`)** | Unificación Art. 510 CT (24m vs. 6m), Finiquitos Arts. 162/163/168/172 y pre-1981, TTA sábado hábil (Art. 66 CPC), Pagaré Ley 18.092 vs. CCom Art. 822 vs. CC Art. 2520, Prórroga CPP Art. 14 y Expulsión Art. 141 Ley 21.325 |
| **Servicio de Impuestos Internos (SII)** | `30` | **`30 / 30` (`100,0%`)** | Escala IGC Art. 52 (8 tramos) y autoridades Art. 52 bis b), *Income splitting* + NGA / Art. 14 A N° 9 / Soc. Profesionales / Art. 53 LIR, Plazos Art. 10 y Carta Art. 11 CT, Interés diario Ley 21.713, RAV Art. 123 bis, Reclamo 1 año Art. 124 inc. 3°, Art. 126 N° 2 y Art. 200 CT |
| **Contraloría General de la República (CGR)** | `24` | **`24 / 24` (`100,0%`)** | Ley 19.880 (cómputo Art. 25, carta certificada Art. 46, invalidación 1 año post-Ley 21.850 Art. 53, silencio Arts. 64–65), Transparencia Ley 20.285, Compras Públicas Ley 21.634, Feriados territoriales (Arica y Parinacota), bancario Art. 38 LGB, Art. 35 ter CT y Ley 20.983 |
| **Tribunal Constitucional (TC)** | `18` | **`18 / 18` (`100,0%`)** | Vigencias *point-in-time* y vacancias legales (Leyes 21.850, 21.719/21.855, gradualidad 40h Ley 21.561, Ley 21.634, Ley 21.713) y parámetros objetivos con precondiciones abiertas en requerimientos de inaplicabilidad (Art. 93 N° 6 CPR) |
| **Normativa** | `3` | `3 / 3` | Garantía legal en las fechas de transición y feriado comunal de Chillán y Chillán Viejo. |
| **Total Global** | **`110`** | **`110 / 110` (`100,0%`)** | **Explicitud de Precondiciones Abiertas: `29 / 29` (`100,0%`)** |

---

## Interfaces de Uso: CLI (9 Subcomandos), Servidor MCP y Web

### 1. CLI Ejecutable (`lake exe leychilena`)

```bash
# 1. Cómputo de plazos reales (regímenes: corridos | cpp | judicial | admin | tributario | migracion)
lake exe leychilena plazo --regimen judicial --dias 15 --desde 2026-09-14 --json
lake exe leychilena plazo --regimen admin --dias 15 --desde 2026-09-14 --notificacion carta-admin --region arica --json

# 2. Impuesto Global Complementario y simulación de splitting con alertas NGA (DL 824 Art. 52)
lake exe leychilena igc --uta 120 --socios 4 --json

# 3. Prescripción comparada con flags hermenéuticos explícitos (--derecho-minimo-legal, --acreedor-incapaz)
lake exe leychilena prescripcion --materia laboral --meses 18 --derecho-minimo-legal --json
lake exe leychilena prescripcion --materia civil --meses 72 --acreedor-incapaz --json
lake exe leychilena prescripcion --materia cambiaria --meses 12 --json

# 4. Subtotal de indemnizaciones en centésimos de UF (arts. 162, 163, 168 y 172 CT)
# Sin recargo por defecto. Añade --simular-art168 solo para simular la decisión judicial.
lake exe leychilena finiquito --causal art161 --sueldo-uf 60 --anios 5 --json
lake exe leychilena finiquito --causal art161 --sueldo-uf 120 --anios 14 --sin-aviso --simular-art168 --json
# Los meses se entienden exactos. --dias-adicionales permite distinguir 6 meses y un día.
# subtotal_diezmilesimas_uf conserva la precisión. Los alias cent_uf se truncan.
lake exe leychilena plazo177 --presencial-ordinario --separacion 2025-04-30 --corte 2025-05-14 --otorgamiento consta/2025-05-09 --json
# --disponibilidad consta/AAAA-MM-DD o ausente/AAAA-MM-DD solo con evidencia afirmativa.

# 5. Vigencia normativa Point-in-Time y vacancia legal (--fecha-hecho YYYY-MM-DD)
lake exe leychilena vigencia --regla ley19880-art53 --fecha-hecho 2026-11-01 --json
lake exe leychilena vigencia --regla ley21719-datos --fecha-hecho 2026-12-08 --json
lake exe leychilena vigencia --regla ley19496-art21 --fecha-hecho 2022-03-24 --json

# 6. Silencio administrativo positivo vs. negativo fiscal (Ley 19.880 Arts. 64–65)
lake exe leychilena silencio-admin --patrimonio-fiscal --json

# 7. CBO Lógico Legislativo: Linter formal de Boletines del Congreso (72h pre-votación)
lake exe leychilena auditar-boletin --demo --json
lake exe leychilena auditar-boletin --corregido --json

# 8. Auditoría estructural completa de los 12 cuerpos normativos nucleares (8.768 artículos)
lake exe leychilena auditar --json
```

`finiquito` calcula años de servicio, aviso previo y eventual recargo judicial. En la salida CLI, `subtotal_indemnizaciones_uf` y `subtotal_indemnizaciones_cent_uf` identifican este subtotal. Los campos históricos `total_uf` y `total_cent_uf` conservan los mismos valores. El motor web ofrece el subtotal en UF y pesos, con alias históricos `total_uf` y `total_clp`. El feriado pendiente, las remuneraciones, otros pactos y los descuentos se liquidan aparte, incluso al renunciar.

En la consulta `ley19496-art21`, usa la fecha de compra en `--fecha-hecho`. El plazo general de garantía se cuenta desde la recepción del producto. En compras del 23 de marzo de 2022 rigen tres meses y desde el día 24 rigen seis meses. [Ley 21.398, art. quinto transitorio](https://www.bcn.cl/leychile/Navegar?idNorma=1170464&idParte=10296206&idVersion=2021-12-24) · [SERNAC](https://www.sernac.cl/604/w3-article-64993.html)

#### Ejemplo de Salida Real — Hermenéutica Explícita + Cuestiones Críticas de Walton (`prescripcion`):
```json
{
  "materia": "laboral",
  "meses": 18,
  "plazo_base_meses": 24,
  "prescrito": false,
  "derecho_minimo_legal": true,
  "acreedor_incapaz": false,
  "cita": "CT Art. 510 inc. 1° / Cuarta Sala CS (24 meses derechos mínimos legales)",
  "eleccion_hermeneutica": "Tesis Cuarta Sala CS: derechos mínimos legales irrenunciables prescriben en 2 años (Art. 510 inc. 1° CT).",
  "cuestiones_criticas_walton": [
    "¿Hubo interrupción civil o natural, o suspensión administrativa (ej. reclamo ante Inspección del Trabajo)?",
    "¿La pretensión versa sobre un derecho mínimo legal irrenunciable o un beneficio contractual?",
    "¿Existen hechos que amplíen el plazo (ej. declaración maliciosamente falsa Art. 200 inc. 2° CT)?"
  ]
}
```

#### Ejemplo de Salida Real — CBO Lógico Legislativo (`auditar-boletin --demo --json`):
```json
{
  "boletin": "16999-07",
  "corregido": false,
  "total_hallazgos": 4,
  "cbo_logico": {
    "estado_aprobacion_borrador": "RECHAZADO_TECNICA_LEGISLATIVA",
    "requiere_correccion_antes_de_votacion": true,
    "publicacion_previa_horas": 72,
    "nota_alcance": "Audita técnica legislativa (Normtext), no mérito político"
  },
  "hallazgos": [
    {"tipo": "referenciaColgante", "articulo": "26", "detalle": "[Ind-2] Cita a subdivisión derogada 'inciso 2°' (idNorma 210676)."},
    {"tipo": "referenciaColgante", "articulo": "26", "detalle": "[Ind-3] Cita a idNorma 9999999 inexistente en catálogo BCN."},
    {"tipo": "contradiccion", "articulo": "25", "detalle": "[Ind-5] Contradicción de cómputo en artículo '25': mezcla regímenes incompatibles."},
    {"tipo": "designacionDuplicada", "articulo": "53", "detalle": "[Ind-7] Numeral duplicado '1°' en artículo '53'."}
  ]
}
```

### 2. Servidor MCP para Agentes de IA (`mcp/` — `ley-chilena-mcp`)
Conecta asistentes como Claude Desktop, Cursor o Antigravity por `stdio` (JSON-RPC 2.0) para consultar cinco herramientas locales (`calcular_plazo`, `simular_igc`, `auditar_prescripcion`, `verificar_vigencia` y `consultar_norma_bcn`), devolviendo citas canónicas a BCN, hashes SHA-256, `justificacion_interna`, `eleccion_hermeneutica` y `cuestiones_criticas_walton`. Ver **[`mcp/README.md`](mcp/README.md)**.

### 3. Calculadoras Web 100% Client-Side (`web/index.html`)
Interfaz estática sin backend ni envío de datos sensibles de clientes a terceros: calcula Plazos Chilenos (2020–2030), IGC (Art. 52 y Art. 52 bis) y el subtotal de indemnizaciones por término de contrato emitiendo **Certificados de Explicabilidad** con enlaces directos a Ley Chile y separación visual entre Justificación Interna, Elección Hermenéutica y Cuestiones Críticas de Walton.

### 4. Revisor de finiquito por concepto

Abre [el revisor](web/revisor-finiquito.html) desde la copia local con tu navegador. Carga un PDF digital o escaneado, corrige la lectura y compara sus partidas con otro PDF o con respaldos ingresados manualmente. PDF.js y el OCR en español se ejecutan en tu equipo, incluso al abrir el archivo por doble clic. **Probar finiquito real** inicia la lectura de un extracto anonimizado de abril de 2025 y de su hoja de cálculo. [Guía de revisión](docs/revisor-finiquito.md) · [Procedencia, importes y límites del caso real](web/ejemplos-pdf/caso-mmdh.md).

---

## Estructura del Repositorio y Documentación

```text
ley-chilena-lean/
├── LeyChilena/
│   ├── Kernel/            # TiposBasicos (días tipados), Calendario, FeriadosChileData, Vigencia, Jerarquia, Reglas, Lint
│   ├── Constitucion/      # CPR semántica y CPR_Completa
│   ├── Codigos/           # 14 Códigos de la República + CodigoTrabajoFiniquito
│   ├── Leyes/             # Leyes Nivel B (19.880, 18.575, 19.496, 18.092, DL 824, DL 825, 20.720, 19.886, 20.285, Datos, Migración)
│   ├── LeyesCitadas/      # 90 leyes citadas formalizadas a Nivel A
│   ├── Analisis/          # CasosPracticos, Discordancias, NuevasDiscordancias, Temporalidad, PruebasCalendario, PruebasCiegas, AuditoriaCompleta
│   └── LintBoletines/     # AstIndicacion, SimuladorBoletin y CasosBoletines (CBO Lógico)
├── catala/                # Especificaciones literarias en Catala (IGC, Finiquito, Plazos)
├── web/                   # Calculadoras web estáticas client-side y tests (test_web_engine.mjs)
├── mcp/                   # Paquete Python ley-chilena-mcp y pruebas de integración
├── benchmarks/            # 110 escenarios de CS, TC, CGR, SII y normativa
├── data/                  # bcn_hashes.json (313 arts. SHA-256), feriados_chile.json, vigencias_historicas.json, ejemplos_boletines/
├── scripts/               # audit_drift.py, radar_diario_oficial.py, test_differential.py, run_blind_benchmark.py, parse_boletin.py
├── docs/                  # Tratados jurídicos, filosofía del sistema, auditorías y guía Zero-Lean
├── Main.lean              # Ejecutable CLI `leychilena`
└── lakefile.toml          # Configuración Lean 4 (v4.14.0) + lakefile.sharded.toml (22.811 normas)
```

### Mapa de Documentación Jurídica y Metodológica (`docs/`)
- **[`docs/filosofia-y-utilidad-practica.md`](docs/filosofia-y-utilidad-practica.md):** Síntesis teórico-práctica sobre el *CBO Lógico* de Bommarito y la arquitectura hermenéutica explícita (Müller, Alexy y Walton / Pizani).
- **[`docs/explicacion-casos-abogado.md`](docs/explicacion-casos-abogado.md):** Guía jurídica exhaustiva de los 11 casos, asimetrías y trampas legales en Chile (qué ocurre en la práctica, fundamento legal/jurisprudencial y qué debe hacer el abogado o ciudadano).
- **[`docs/guia-juristas.md`](docs/guia-juristas.md):** Ruta **Zero-Lean** para que abogados, jueces, académicos y estudiantes auditen reglas o aporten casos sin programar en Lean 4.
- **[`docs/reporte-benchmark-v1.md`](docs/reporte-benchmark-v1.md):** Resultados de regresión (`110/110 = 100,0%`).
- **[`docs/discrepancias-practicas.md`](docs/discrepancias-practicas.md), [`docs/validacion-abogado-experto.md`](docs/validacion-abogado-experto.md) y [`docs/validacion-nuevas-discordancias.md`](docs/validacion-nuevas-discordancias.md):** Auditorías adversariales contra doctrina, reformas recientes y jurisprudencia chilena.

---

## Inicio Rápido (*Quickstart*) y Verificación Completa

1. Instalar **[`elan`](https://github.com/leanprover/elan)** (gestor de toolchains de Lean 4; el proyecto fija automáticamente `leanprover/lean4:v4.14.0` vía `lean-toolchain`), **Python 3.10+** y **Node.js 18+**.
2. Compilar el kernel formal, el ejecutable CLI y ejecutar toda la batería de verificación:

```bash
# 1. Compilación y control de dependencias de teoremas
lake build
lake build leychilena

lake env lean docs/austria/Audit.lean

# 2. Comparación de patrones de 17 reglas con las fuentes disponibles
python scripts/audit_drift.py --ci

# 3. Calendario, vigencia y validación de entradas (57 escenarios CLI)
python scripts/test_cli_plazos.py

# 4. Pruebas unitarias e integración del servidor MCP
python -m unittest discover -s mcp/tests -v

# 5. Calculadoras web, revisor de finiquitos y comparación Lean ↔ JS
node --test web/tests/test_web_engine.mjs web/tests/test_revisor_finiquito.mjs web/tests/test_extraer_finiquito.mjs
python scripts/test_differential.py
python scripts/test_plazo177.py
python scripts/test_fuentes.py

# 6. conjunto de regresión Jurisprudencial CS / SII / CGR / TC (110/110 = 100%)
python scripts/run_blind_benchmark.py
```

---

## Cómo Contribuir (Incluye Ruta *Zero-Lean* para Juristas)

¡Las contribuciones de abogados/as, jueces/as, asesores legislativos, académicos/as e ingenieros/as en métodos formales son bienvenidas!

- **Si eres jurista y no programas en Lean 4:** Revisa la **[Guía para Juristas (`docs/guia-juristas.md`)](docs/guia-juristas.md)** y utiliza nuestros 3 formularios guiados de GitHub Issues (*Reforma o Deriva BCN*, *Discordancia Jurídica / Lex Specialis* y *Nuevo Caso para el conjunto de regresión*).
- **Si envías código o Pull Requests:** Consulta **[`CONTRIBUTING.md`](CONTRIBUTING.md)**. Todo cambio normativo está sujeto a nuestra política de **revisión dual (*dual sign-off*)** en `.github/CODEOWNERS`: validación técnica (`0 sorry`, `0` deriva, paridad diferencial) + validación jurídica (fidelidad al *Normtext* BCN y explicitación hermenéutica).

---

## Licencia

El código fuente, las formalizaciones en Lean 4 / Catala, las herramientas y la documentación original de este repositorio se distribuyen bajo la licencia **[MIT](LICENSE)**. Los textos normativos oficiales de la República de Chile reproducidos o referenciados desde la Biblioteca del Congreso Nacional (BCN — Ley Chile) pertenecen al dominio público conforme a la legislación chilena vigente.

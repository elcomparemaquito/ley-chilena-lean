# Chilean Law in Lean 4 · Ley chilena en Lean 4

**¿Qué puede demostrar un expediente cuando faltan documentos?** Este proyecto abierto estudia preguntas del derecho chileno con pruebas en Lean 4, cálculos ejecutables en Catala y un taller en español que funciona en el navegador.

**[Abrir el taller de finiquitos](https://elcomparemaquito.github.io/chilean-law-in-lean/)** · [Explorar siete casos](https://elcomparemaquito.github.io/chilean-law-in-lean/casos/) · [Descargar la edición 0.4](https://github.com/elcomparemaquito/chilean-law-in-lean/releases/tag/research-0.4.0) · [Leer los papers](papers/)

[![Ejercicio de marzo de 2026. El escrito ingresa el 13, falta el comprobante al revisar el 14 y se acredita el ingreso al conocer el comprobante el 16.](docs/figuras/expediente.svg)](https://elcomparemaquito.github.io/chilean-law-in-lean/casos/)

**English.** An open research project on Chilean law, formal verification and reasoning with incomplete evidence. We study what a file can establish at a given date, prove selected properties in Lean 4 and compare executable rules with Catala and JavaScript. Start with the [English manuscript](papers/evidence-03.pdf), the [methodology and roadmap](docs/chilean-law-in-lean-4-plan.md) or the [replication materials](https://github.com/elcomparemaquito/chilean-law-in-lean/releases/download/research-0.4.0/metodos.zip).

> **Edición educativa de investigación.** Usa datos ficticios. La interpretación jurídica y la reproducción técnica independiente siguen pendientes. El taller ayuda a revisar cómo se obtiene un resultado. No determina si debes firmar, pagar, demandar o dejar vencer un plazo.

## Pruébalo en dos minutos

1. **Compara las partidas.** En el [taller](https://elcomparemaquito.github.io/chilean-law-in-lean/) la propuesta y los respaldos suman $230.000. Cambia el descuento propuesto de $10.000 a $30.000. El líquido calculado baja a $210.000. La diferencia que antes quedaba oculta se vuelve visible.
2. **Comprueba lo que leyó el programa.** Pulsa **Leer PDF ficticio** y luego **Ver líneas extraídas**. Descarga el documento del ejemplo. El lector detecta `353 257` y deja el total pendiente. El respaldo ficticio confirma $353.257. Escribe `353.257` en la propuesta y verifica el líquido de $523.257.
3. **Cambia una sola fecha.** En [Reposición](https://elcomparemaquito.github.io/chilean-law-in-lean/casos/), mueve el corte del 14 al 16 de marzo. El comprobante está fechado el 13 en ambos casos. Lo que cambia es cuándo queda a disposición de quien revisa.

Para trabajar sin conexión, [descarga el taller](https://github.com/elcomparemaquito/chilean-law-in-lean/releases/download/research-0.4.0/laboratorio.zip), descomprime la carpeta completa y abre `index.html`. No necesitas una cuenta ni instalar Lean. El PDF de la demostración se genera en tu navegador. La página pública no permite subir documentos personales.

<details>
<summary>Ver el taller con las dos diferencias que se compensan</summary>

![Taller en español. Dos diferencias de veinte mil pesos se compensan en el líquido.](docs/taller-04.png)

</details>

## Qué preguntas se pueden explorar

| Ejercicio | Qué puedes cambiar | Qué observar |
|---|---|---|
| [Montos del finiquito](LeyChilena/Codigos/Cotejo.lean) · LAB-AMT | Partidas, descuentos y líquido declarado | Diferencias por concepto, suma neta y datos pendientes |
| [Plazo del finiquito](LeyChilena/Codigos/Plazo177.lean) · LAB-177 | Fecha de separación y constancias de dos actos | Otorgamiento del documento y disponibilidad del dinero por separado |
| [Recargo judicial](LeyChilena/Codigos/Premisa168.lean) · LAB-168 | Supuestos salariales y lectura de un fallo | Dos importes condicionales y evidencia de la premisa |
| [Reposición administrativa](LeyChilena/Leyes/Reposicion.lean) · ADM-59 | Inicio, notificación, ingreso y corte | Cómo cambia la conclusión al aparecer evidencia |
| [Reposición tributaria](LeyChilena/Codigos/ReposicionTributaria.lean) · TAX-123 | Vía y fechas | Cuándo queda abierta la selección de la regla |
| [Garantía de consumo](LeyChilena/Leyes/Garantia.lean) · CON-21 | Compra, recepción y reclamación | Qué fecha selecciona la versión y cuál inicia el cómputo |
| [Escala tributaria](LeyChilena/Leyes/DL824_LIR.lean) · TAX-52 | Base en milésimas de UTA | Aporte de cada tramo antes de créditos y ajustes |

Cada enlace lleva al modelo correspondiente. El [registro de preguntas](docs/preguntas/registro.json) vincula disposiciones, supuestos, pruebas y límites. Los [ejemplos de desarrollo](docs/preguntas/ejemplos.json) se pueden inspeccionar y reproducir. La cobertura se refiere a preguntas concretas dentro de cada materia.

## Del texto al resultado

La metodología combina el [estudio del trabajo austríaco](docs/austria/README.md), la [comparación con Catala](docs/evaluacion-catala.md) y una semántica de [evidencia temporal](LeyChilena/Kernel/Evidencia.lean). Cada capa permite detectar errores distintos.

```mermaid
flowchart TD
    F["Fuente pública y versión"] --> P["Pregunta, ámbito y premisas"]
    P --> L["Lean 4 · especificación y teoremas"]
    P --> C["Catala · reglas de cálculo"]
    P --> J["JavaScript · interfaz local"]
    P --> H["Python · historias posibles"]
    L --> T["Pruebas de concordancia por ámbito"]
    C --> T
    J --> T
    H --> T
    T --> R["Ejemplos reproducibles y discrepancias"]
```

**Lean** demuestra propiedades de funciones definidas con premisas explícitas. **Catala** permite expresar y ejecutar cálculos con condiciones y excepciones. **JavaScript** ejecuta la interfaz. **Python** enumera historias posibles para dos preguntas temporales. La comparación entre motores se especifica para cada experimento. Una interpretación errónea compartida puede sobrevivir a todos los controles.

### El recorrido de un documento

```mermaid
flowchart LR
    A["PDF"] --> B{"¿Tiene texto útil?"}
    B -->|Sí| C["PDF.js"]
    B -->|No| D["OCR local"]
    C --> E["Línea, concepto y monto"]
    D --> E
    E --> F{"¿Es ambiguo?"}
    F -->|Sí| G["Revisar el original"]
    F -->|No| H["Cotejar el respaldo"]
    G --> H
    H --> I["Diferencias y total"]
```

El [piloto de desarrollo](docs/revisor-finiquito.md) incluye lectura local y OCR. El taller solo procesa una propuesta ficticia de texto fijo. El [banco de PDF](scripts/v04/documentos.py) genera seis familias para probar la lectura. Dejar un importe pendiente conserva la diferencia entre «no sabemos» y «cero».

| Primer ejercicio en CLP | Propuesta | Respaldo | Efecto sobre el líquido |
|---|---:|---:|---:|
| Remuneración | $180.000 | $200.000 | −$20.000 |
| Feriado | $60.000 | $60.000 | $0 |
| Anticipo descontado | $10.000 | $30.000 | +$20.000 |
| **Líquido** | **$230.000** | **$230.000** | **$0** |

<details>
<summary>Ver la regresión del caso público y las plantillas de desarrollo</summary>

El [caso documentado](web/ejemplos-pdf/caso-mmdh.md) usa extractos recortados de una rendición pública de 2025. En el ejercicio se cotejaron cuatro partidas y un líquido de $353.257. La propuesta y el cálculo tienen un origen común. Esta concordancia contable deja abiertas la procedencia de los conceptos y la fecha efectiva de pago.

![Demostración del cotejo local a partir de extractos del caso público](docs/demo-finiquito-real.gif)

[Captura fija](docs/prueba-finiquito-real.png) · [Modelos de prueba y montos esperados](web/ejemplos-pdf/formatos.md) · [Límites del piloto](docs/piloto-finiquito.md)

Los extractos forman parte de las regresiones del repositorio completo. Están excluidos de los dos ZIP de investigación y del sitio educativo.

</details>

### Evidencia, tiempo y contradicciones

Una historia indica los días en que pudo ocurrir un acto. Una constancia exige una ocurrencia. Una certificación de ausencia descarta ocurrencias hasta el día incluido. Al combinar los documentos visibles, algunas historias siguen siendo compatibles y otras quedan descartadas.

![Matriz de cuatro estados. Si solo cabe la historia oportuna, acreditado. Si solo cabe la no oportuna, excluido. Si caben ambas, insuficiente. Si ninguna es compatible, conflicto.](docs/figuras/estados.svg)

El teorema [Historias.correspondencia](docs/investigacion/v4/Historias.lean) cubre **un acto con corte estrictamente posterior al vencimiento**. Presupone las fechas y la clasificación de los datos. No verifica la autenticidad, el inicio del cómputo ni la elección jurídica del calendario.

### Dos actos en un finiquito

```mermaid
flowchart TD
    O["Otorgamiento"] --> A["Evaluar evidencia propia"]
    D["Disponibilidad del dinero"] --> B["Evaluar evidencia propia"]
    A --> Q{"¿Hay contradicción?"}
    B --> Q
    Q -->|Sí| R["Conflicto · revisar fuentes"]
    Q -->|No| N{"¿Se excluye un acto oportuno?"}
    N -->|Sí| X["Conjunción excluida"]
    N -->|No| S{"¿Se acreditan los dos actos?"}
    S -->|Sí| Y["Conjunción acreditada"]
    S -->|No| U["Información insuficiente"]
```

La [prueba de las nueve combinaciones](docs/investigacion/v1/Completaciones.lean) caracteriza la conjunción de dos observaciones parcialmente conocidas bajo independencia. La prioridad de los conflictos corresponde a la política del informe.

<details>
<summary>Ver el diagrama temporal del artículo 177 y los estados de la interfaz</summary>

![Escenario temporal del artículo 177 en el estudio metodológico](docs/austria/plazo177.png)

![Plazo del finiquito en la interfaz local](docs/plazo177-revisor.png)

[Modelo del escenario](docs/austria/Plazo177.lean) · [Explicación de los casos](docs/explicacion-casos-abogado.md)

</details>

### Qué cambia al comparar interpretaciones

El ejemplo laboral usa supuestos ficticios de 120 UF mensuales, catorce años y falta de aviso. La comparación de programas reveló que una versión inicial activaba el recargo solo por la causal. Ahora se conservan dos cálculos y se revisa por separado la evidencia sobre la decisión judicial.

```mermaid
flowchart LR
    A["Base del ejercicio · 990 UF"] --> B["Aviso · 90 UF"]
    B --> C["Escenario base · 1.080 UF"]
    C --> D["Simulación · sumar 297 UF"]
    D --> E["Escenario alternativo · 1.377 UF"]
    F["Lectura del fallo y fecha de corte"] --> G["Apoyo a la premisa"]
    G -.-> E
```

[Regla ejecutable en Catala](catala/codigo_trabajo_finiquito.catala_en) · [Comparación exacta de importes](docs/investigacion/v2/comparacion.json) · [Prueba de la premisa en Lean](LeyChilena/Codigos/Premisa168.lean)

## Qué se verificó en la edición 0.4

| Prueba reproducible | Resultado local | Límite |
|---|---|---|
| [Historias posibles](scripts/v04/historias.py) | 1.600 expedientes administrativos y 102.400 laborales, sin discrepancias | 93.500 conflictos por diseño. No es una muestra de expedientes chilenos |
| [Cambios deliberados](scripts/v04/mutaciones.py) | 20 de Lean, 40 de JavaScript y 40 de Catala detectados | Son cambios dirigidos. Cada uno tiene una entrada que revela la diferencia |
| [Comparación de cálculos](scripts/test_catala.py) | 30 bases tributarias, 6 casos laborales y 13 pruebas internas de Catala | No demuestra equivalencia para toda entrada |
| [Lectura de 1.000 PDF](scripts/v04/documentos.py) | 810 completos, 190 pendientes de revisión. 4.050 cifras exactas y 950 retenidas | Seis familias sintéticas, solo diez escaneos simulados |
| [Informes del laboratorio](scripts/v04/test_demo.py) | 28 exportaciones reproducidas y 5 alteraciones detectadas | Se comprueba el cálculo y la edición, no la autenticidad del relato |

[Resultados en JSON](docs/investigacion/v4/resultados.json) · [Registro y huellas de la entrega](docs/investigacion/v4/ejecucion.md) · [Estudio de validación pendiente](docs/investigacion/v1/protocolo.md)

### Papers y materiales de investigación

El manuscrito en inglés tiene tres versiones. El informe 0.4 agrega una prueba y experimentos nuevos. Ninguno ha sido revisado por pares. El [índice de publicaciones](papers/README.md) explica la procedencia y cómo compilar las fuentes.

| Edición | Lectura | Fuentes |
|---|---|---|
| **0.4** · Español | [¿Qué se puede verificar sin dictámenes externos?](papers/historias-04.pdf) | [LaTeX](papers/historias-04.tex) · [Texto accesible](docs/investigacion/v4/informe.md) |
| **0.3** · English | [What can a legal file establish? Evidence and deadlines in Chilean law with Lean 4](papers/evidence-03.pdf) | [LaTeX](papers/evidence-03.tex) · [Anexo de notificación 0.3.1](docs/investigacion/v3_1/README.md) |
| 0.2 · Archivo | [Primera comparación de los tres motores](papers/evidence-02.pdf) · Contiene una limitación corregida en la 0.3 | [LaTeX](papers/evidence-02.tex) |
| 0.1 · Archivo | [Protocolo y modelo inicial de evidencia parcial](papers/evidence-01.pdf) | [LaTeX](papers/evidence-01.tex) · [Cronología](docs/investigacion/v1/timeline.svg) |

## Ejecutar y reproducir

**Solo el navegador.** Descomprime el taller y abre `index.html`. En un clon del repositorio puedes abrir `web/abierto/index.html`. Usa la edición empaquetada para exportar informes con los metadatos de la versión.

**Prueba breve.** Usa Python 3.11, Node.js 22 y Lean 4.14.0 mediante elan. El primer uso de Lean puede requerir conexión. En algunos sistemas el comando de Python es `python3`.

```sh
git clone https://github.com/elcomparemaquito/chilean-law-in-lean.git
cd chilean-law-in-lean
python -X utf8 scripts/v04/verificar.py
```

Esta prueba compila el núcleo, revisa el teorema, ejecuta las regresiones de lectura y contrasta 4.160 expedientes. Para reconstruir ambos ZIP con la referencia guardada usa `python -X utf8 scripts/v04/empacar.py`.

**Experimento completo.** Instala Catala 1.3.2 y consulta la [guía de reproducción](docs/investigacion/v4/README.md) para las variantes de Windows. El comando con `--comparar` exige que los resultados locales coincidan con la referencia.

```sh
python -m pip install -r scripts/v04/requirements.txt
python -m playwright install chromium
python -X utf8 scripts/v04/verificar.py --completo
python -X utf8 scripts/v04/empacar.py --comparar
python -X utf8 scripts/v04/test_demo.py --zip output/edicion-0.4/laboratorio.zip --informes
```

El sitio y la [versión descargable](https://github.com/elcomparemaquito/chilean-law-in-lean/releases/tag/research-0.4.0) contienen los ejercicios. El ZIP de métodos es una selección reproducible sin historial ni PDF de desarrollo. El clon completo incluye además las herramientas históricas y los estudios.

<details>
<summary>Biblioteca, CLI, MCP, análisis legislativo y otros diagramas del proyecto</summary>

```mermaid
flowchart TD
    A["Fuentes y huellas de artículos"] --> B["Biblioteca Lean"]
    B --> C["CLI leychilena"]
    B --> D["Auditoría de boletines"]
    C --> E["Servidor MCP"]
    C --> F["Informes JSON y pruebas diferenciales"]
    G["Motores web"] --> F
    G --> H["Taller y laboratorio"]
```

| Componente | Punto de entrada |
|---|---|
| Fuentes, alcance y versiones | [Catálogo y límites](docs/chile-law-sources.md) · [Auditoría del corpus](docs/corpus-audit.md) |
| Núcleo formal | [Kernel](LeyChilena/Kernel/) · [Análisis de expedientes](LeyChilena/Analisis/Expediente.lean) · [Leyes](LeyChilena/Leyes/) |
| Reglas ejecutables | [Catala](catala/) · [Motores web](web/engine/) · [Pruebas](web/tests/) |
| Integraciones | [CLI](Main.lean) · [Servidor MCP](mcp/README.md) · [Revisor de boletines](LeyChilena/LintBoletines/) |
| Otros esquemas | [Vías de uso](docs/filosofia-y-utilidad-practica.md) · [Plan histórico de implementación](docs/roadmap-implementacion-swarms.md) · [Arquitectura y comandos originales](README-historico.md) |

Ejemplos de exploración desde la raíz del clon completo.

```sh
lake build leychilena
lake exe leychilena escala52 --mili-uta 13501
lake exe leychilena plazo177 --presencial-ordinario --separacion 2025-04-30 --corte 2025-05-14 --otorgamiento consta/2025-05-09 --json
lake exe leychilena auditar-boletin --demo --json
```

</details>

## Contribuir

Una buena contribución puede ser un caso de tres líneas. Describe los hechos inventados, el resultado esperado y el que observaste. Si cuestionas una interpretación, añade la fuente pública, la versión y un caso que distinga las dos lecturas.

**[Proponer un contraejemplo ficticio](https://github.com/elcomparemaquito/chilean-law-in-lean/issues/new?template=contraejemplo-sintetico.yml)** · [Guía para juristas](docs/guia-juristas.md) · [Guía para contribuir](CONTRIBUTING.md) · [Hoja de ruta](docs/chilean-law-in-lean-4-plan.md)

Los issues son públicos. Evita nombres, RUT, folios, capturas, archivos personales e informes privados. El código y la redacción recibieron asistencia de Gemini y Codex. Las decisiones de modelado están abiertas a crítica y la autoría académica sigue pendiente de confirmación.

**Licencia.** El código propio se distribuye bajo [MIT](LICENSE). Las dependencias del lector conservan sus [licencias y avisos](web/vendor/finiquitos/). Las fuentes jurídicas y los documentos de terceros se identifican por separado.

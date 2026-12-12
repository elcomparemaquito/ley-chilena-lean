# ¿Qué se puede verificar sin dictámenes externos?

**Chilean Law in Lean 4 · Informe técnico 0.4 · 12 de diciembre de 2026**

Investigación reproducible. Sin revisión jurídica ni técnica independiente.

[Prueba en Lean](Historias.lean) · [Resultados, huellas y contraejemplos](resultados.json)

## Abstract

We specify what a four-valued temporal evidence verifier means in terms of compatible event histories. We prove a single-event correspondence after the deadline in Lean 4. A separate finite Python model agrees with Lean and JavaScript on 104,000 generated records. Targeted changes to three implementations produce 100 observable differences. On 1,000 synthetic PDFs, the reader returns all five expected figures on 810 documents and withholds all figures on 190 ambiguous documents. These experiments test specified behavior. Legal fidelity and performance on real files remain open questions.

## 1. Una pregunta que cualquier persona puede comprobar

Una propuesta ficticia indica $180.000 de remuneración, $60.000 de feriado y $10.000 de descuento. Los respaldos del ejercicio indican $200.000, $60.000 y $30.000. Ambos líquidos suman $230.000. Comparar solo el total ocultaría dos diferencias. El taller conserva el signo de cada partida, distingue lo desconocido del cero y suspende el cálculo si hay cifras ambiguas.

El botón **Leer PDF ficticio** crea otra propuesta en el navegador. PDF.js lee el archivo y el extractor propone tres cifras. El monto del feriado figura como `353 257` y queda pendiente. El ejercicio permite descargar el PDF, revisar el texto extraído y corregir ese importe usando el respaldo ficticio. El líquido resultante es $523.257. Esta prueba de interfaz es adicional a los 1.000 documentos de la sección 5.

En el laboratorio de plazos, ¿qué permite concluir un comprobante fechado después del vencimiento? Por sí solo, el hecho de que algo conste después deja abierta la posibilidad de que también ocurriera antes. Para descartar esa posibilidad se necesita una premisa adicional. Esta separación entre hechos, hipótesis y conclusión es el objeto de la prueba.

## 2. Del expediente a las historias posibles

La metodología distingue cuatro trabajos. Se explicitan los supuestos de cada pregunta y su evolución temporal. Se prueba una propiedad del modelo en Lean. Se ejecutan algunas reglas de cálculo en Catala. Se comprueba la implementación que ve el usuario con casos reproducibles. Los cuatro trabajos tienen distintos alcances.

Para un acto, una historia indica en qué días ocurrió. La selección y confirmación de datos ocurre antes de entrar al núcleo. Un dato positivo o negativo es visible si el día del hecho es anterior o igual al día de conocimiento y este no supera el corte. Una constancia visible exige la ocurrencia en su día. Una ausencia visible hasta cierto día la descarta hasta ese día inclusive. Una historia es compatible cuando satisface todas esas restricciones. El acto es oportuno si ocurrió al menos una vez hasta el vencimiento inclusive.

| ¿Existe historia con acto oportuno? | ¿Existe historia sin acto oportuno? | Estado |
|---|---|---|
| Sí | No | Acreditado |
| No | Sí | Excluido |
| Sí | Sí | Insuficiente |
| No | No | Conflicto |

`Historias.correspondencia` prueba ambas equivalencias para cualquier lista de datos del núcleo y un corte **estrictamente posterior** al vencimiento. Una construcción conserva los días positivos y, cuando es posible, agrega el día del vencimiento. Otra considera solo los positivos. Una ausencia que cubre una ocurrencia exigida imposibilita toda historia. Lean informa las dependencias `propext` y `Quot.sound`.

El resultado se refiere a un acto y fechas ya dadas. Quedan fuera la determinación del inicio, el calendario aplicable, la autenticidad, la interpretación de los documentos, la independencia entre actos y la traducción del derecho a premisas. El teorema tampoco certifica JavaScript, Catala ni la lectura de PDF.

## 3. Contraste por enumeración

En `scripts/v04/historias.py`, Python enumera todas las combinaciones de días de ocurrencia entre inicio y corte, usando un bit por día. Calcula qué conjuntos de afirmaciones admite cada historia. Esta implementación se escribió por separado, bajo las mismas hipótesis y en el mismo proyecto.

Se generan 25 inicios consecutivos desde el 5 de enero de 2026. El corte cae uno o dos días después del vencimiento. Por acto se ofrecen constancia y ausencia en tres fechas, una entre uno y cinco días antes, el propio vencimiento y el corte. Se prueban los 64 subconjuntos por acto. Para dos actos se toma el producto de las posibilidades y se pregunta por su conjunción. Se incluyen cambios de orden y de fecha de conocimiento. La serie usa el perfil nacional en una ventana sin feriados nacionales. Se contrastan el vencimiento, los estados por acto y el global con la referencia, y las salidas completas entre Lean y JavaScript.

| Pregunta CL-1 | Casos | Acreditado | Excluido | Insuficiente | Conflicto | Diferencias |
|---|---:|---:|---:|---:|---:|---:|
| ADM-59, un acto | 1.600 | 200 | 200 | 100 | 1.100 | 0 |
| LAB-177, dos actos | 102.400 | 1.600 | 6.400 | 2.000 | 92.400 | 0 |

Son exhaustivos los subconjuntos de esta cuadrícula. Los 93.500 conflictos entre 104.000 casos se explican por combinar también afirmaciones incompatibles. No estiman la frecuencia de disputas en Chile. El generador conserva, si encuentra diferencias, una entrada con el menor número de antecedentes entre los fallos de la serie. El campo `historias.minimo` quedó vacío.

## 4. ¿Detectaríamos un cambio incorrecto?

El contraste separado de Catala 1.3.2 ejecuta 13 pruebas internas y reproduce la comparación de 30 entradas tributarias y seis laborales con Lean y JavaScript. La integración de Catala se concentra en esas magnitudes. La enumeración temporal de la sección anterior usa Python, Lean y JavaScript.

| Código modificado en una copia temporal | Variantes con cambio de salida | Ejemplo |
|---|---:|---|
| Lean | 20 de 20 | Cambiar ≤ por < excluye la igualdad en una comprobación de fecha. |
| JavaScript | 40 de 40 | Cambiar el día de descanso mueve el vencimiento de un ejercicio. |
| Catala | 40 de 40 | Anular una tasa cambia el impuesto calculado a 13,501 UTA. |

Cada entrada de `mutaciones` registra la sustitución, los datos y las dos salidas observadas. En el primer ejemplo, la constancia del día 2, con vencimiento y corte en 2, cambia de «sí» a «abierto» en la función interna. Esta prueba de frontera tiene un alcance distinto del teorema posterior al cierre.

Se exige una diferencia observable. Un error de compilación o ejecución no cuenta como detección. Se eligieron modificaciones dirigidas y ejecutables durante el desarrollo. Por ejemplo, se descartó relajar una validación de meses que provocaba una excepción interna y se probó un límite más estricto. Para JavaScript se ordenan subconjuntos de antecedentes por cantidad y longitud de la entrada. Para Lean y Catala se emplean testigos de los dominios ensayados. No se garantiza un mínimo global ni se estima la probabilidad de detectar un error nuevo.

## 5. Documentos con respuesta conocida

ReportLab genera seis familias propias. Se comparan cinco importes por archivo con los datos usados para producirlo. El navegador ejecuta el lector local con PDF.js y, en la serie rasterizada sin capa de texto, OCR con Tesseract. La ejecución se hace sin acceso a la red durante la lectura.

| Formato | PDF | Completos | Cifras exactas | Cifras pendientes | Cifras incorrectas propuestas |
|---|---:|---:|---:|---:|---:|
| Lineal | 200 | 200 | 1.000 | 0 | 0 |
| Columnas | 200 | 200 | 1.000 | 0 | 0 |
| Dos páginas | 200 | 200 | 1.000 | 0 | 0 |
| Vertical | 200 | 200 | 1.000 | 0 | 0 |
| Grupos separados por espacios | 190 | 0 | 0 | 950 | 0 |
| Escaneos simulados | 10 | 10 | 50 | 0 | 0 |
| Total | 1.000 | 810 | 4.050 | 950 | 0 |

Una cifra como `353 257` puede ser un solo importe o dos columnas. El lector anterior podía sugerir $257. El lector corregido retiene la cifra para revisión. La prueba de regresión separada contiene 150 controles y 180 líneas ambiguas. La cobertura de lectura fue del 81 % de las cifras de este conjunto. El 19 % restante requiere intervención. Los diez escaneos limpios proceden de imágenes generadas. No permiten extrapolar a fotos, manuscritos, timbres, copias degradadas o plantillas desconocidas.

## 6. Reproducción

Desde la raíz del paquete de código, con Lean 4.14.0 mediante elan, Node.js 22 y Python 3.11, ejecutar sin optimización de Python.

```sh
python -X utf8 scripts/v04/verificar.py
```

La versión breve compila, verifica la prueba, ejecuta las regresiones del lector y contrasta 4.160 expedientes. Para el experimento completo se necesita además Catala 1.3.2 en el PATH o indicado con `--catala`, las dependencias fijadas y un navegador de Playwright.

```sh
python -m pip install -r scripts/v04/requirements.txt
python -m playwright install chromium
python -X utf8 scripts/v04/verificar.py --completo
```

En Windows se puede usar Edge instalado con `--channel msedge`. Ese fue el entorno de la corrida de referencia. La instalación de herramientas puede requerir Internet. Comparar `output/edicion-0.4/resultados.json` con `docs/investigacion/v4/resultados.json` en el paquete de código. Las huellas normalizan finales de línea en el código propio. El motor OCR y el renderizado pueden variar entre plataformas. Conservar cualquier divergencia con la versión del entorno y un ejemplo sintético.

## 7. Qué queda abierto

La concordancia puede reproducir una premisa equivocada en todos los motores. Falta contrastar de forma independiente las decisiones de modelado y evaluar documentos representativos con autorización y protección de datos. Hasta entonces se ofrece un taller educativo con datos ficticios y un banco de pruebas abierto. El ejercicio no determina obligaciones, pagos efectivos ni si conviene firmar.

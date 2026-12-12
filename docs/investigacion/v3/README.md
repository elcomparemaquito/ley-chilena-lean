# Ley chilena en Lean 4 · edición 0.3

**Candidata de investigación del 12 de diciembre de 2026.** Autoría, aprobación, reproducción por una persona independiente y validación jurídica pendientes. Sin resultados externos. Contribución de IA en el código, pruebas, redacción y síntesis de fuentes, incluido el trabajo previo con Gemini y la ampliación con Codex. El titular del proyecto debe confirmar autorías, afiliaciones, licencias y responsabilidades antes de difusión. Código y material original bajo MIT. Se enlazan las fuentes oficiales. No se redistribuyen los PDF de desarrollo, el instalador de Catala ni los formularios del estudio.

**Advertencia de actualización.** Sustituir la versión 0.2 para revisar plazos. En esa versión, un ingreso el día 10 y una constancia de ausencia hasta el 11 podían producir un resultado favorable si el vencimiento era el 13. También se rechazaban registros futuros incompletos y se devolvía texto arbitrario en fechas de vías inciertas. Se conservan el antecedente técnico y las pruebas de los tres defectos. La versión 0.3 detecta el conflicto incluso antes del cierre, filtra los registros futuros por fecha de conocimiento antes de exigir sus demás campos y controla las fechas de cada vía.

**English.** This is a local research demonstrator with seven questions and synthetic examples. Open index.html from the extracted laboratory package. See the methods archive for the manuscript, tests, reference code and study limitations. Independent review and approval are pending.

## Recorrido de cinco minutos

Extrae laboratorio.zip completo y abre index.html en un navegador moderno. En el repositorio abre web/estudio.html. Usa solo datos ficticios. La vista no guarda sesiones. Cambiar de pregunta o restaurar el ejemplo borra los cambios del formulario. Los informes descargados quedan en el equipo. Los enlaces a fuentes requieren conexión y solo se abren al pulsarlos.

1. En Reposición la notificación se supone eficaz el viernes 6 de marzo de 2026. Los cinco días hábiles son del 9 al 13. Al corte del 14 falta evidencia. Mueve el corte al 16. El ingreso del 13 se acredita al incorporarse su respaldo. Cambia la fecha del hecho al 15. Un acto tardío aislado deja abierta la posibilidad de otro anterior.
2. Restaura el ejemplo, mueve el corte al 16 y agrega una ausencia hasta el 13 conocida el 16. Confirma el segundo respaldo. Aparece un conflicto y se conservan las dos referencias. Cambia la vía a acto tributario para observar el bloqueo de la regla ordinaria.
3. En Plazo del finiquito quita la confirmación de disponibilidad. Un instrumento otorgado deja de bastar. En Montos, dos diferencias de $20.000 se compensan. Distingue el origen del documento de la mera igualdad del líquido.
4. En Garantía cambia la compra del 24 al 23 de marzo de 2022. Mantén la entrega del 1 de abril. Bajo la hipótesis definida, el límite pasa de octubre a julio. En Reposición tributaria prueba la misma notificación de marzo y elimina la clasificación.
5. En Escala tributaria contrasta 13,500 y 13,501 UTA. El salto de 0,001 UTA añade 0,00004 UTA. Guarda el informe. Comprueba el identificador de la pregunta, las unidades, fuentes, calendario, versión y motor.

6. En Recargo judicial observa 1.080 UF de base y 1.377 UF de simulación. La diferencia es de 297 UF aunque el archivo esté vacío. Agrega una lectura, confirma que acoge la pretensión y cambia el corte al 3 de noviembre de 2026. La lectura se conoce el día 4. Restablece el corte, añade otra lectura que rechace la pretensión y comprueba el conflicto. La firma y eficacia de la sentencia deben verificarse fuera del programa.

## Qué se puede afirmar

Cada fila necesita responsable técnico humano, especialista jurídico y decisión de salida. Los tres siguen sin asignación nominal. La fecha de corte de la edición limita los ejemplos. Los calendarios de días admiten hechos iniciales de 2026 y la garantía compras desde 2022. Los vencimientos posteriores al corte son proyecciones bajo las reglas declaradas. Estos límites de simulación no fijan la vigencia real de una ley.

| Pregunta | Fuente y condición por verificar | Motor y propiedad comprobada | Prueba de interfaz | Dictamen y decisión |
| --- | --- | --- | --- | --- |
| LAB-AMT | Montos confirmados en CLP. Signo, procedencia, declaración de integridad y origen a cargo del usuario | JS y Cotejo.diferencia en Lean. Signo, cancelación y falta de respaldo | 100 combinaciones de líneas, ejemplo de cancelación | Pendiente. Aritmética de ejemplo |
| LAB-168 | [CT 161, 162, 163, 168 a y 172](https://www.bcn.cl/leychile/navegar?idNorma=207436). Hipótesis ordinaria declarada | Premisa168.exige_fallo, sin_efecto_futuro y efecto_exacto. Se contrasta la premisa al corte y se muestran ambos subtotales | 335 controles, seis escenarios de Catala y exportación en navegador | Pendiente. Sin condena ni deuda determinada |
| LAB-177 | [CT 177](https://www.bcn.cl/leychile/navegar?idNorma=207436), [DT 596 p. 2](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2). Vía presencial confirmada. Sábado admisible salvo festivo | Plazo177.vencimiento y PruebaTemporal.verificar. Conjunción y límite inclusivo | 83 casos y 6 rechazos originales, CL-1 y navegador | Pendiente. Simulación |
| ADM-59 | [Ley 19.880 arts. 1, 25, 45 a 47 y 59](https://www.bcn.cl/leychile/navegar?idNorma=210676). Notificación eficaz, régimen general | Reposicion.vencimiento. Sin fecha o con vía especial no calcula. Evidencia al corte | CL-1, marzo, conflicto y vía especial | Pendiente. Simulación |
| CON-21 | [Ley 19.496 arts. 20 y 21](https://www.bcn.cl/leychile/navegar?idNorma=1160403), [Ley 21.398 art. quinto transitorio](https://www.bcn.cl/leychile/navegar?idNorma=1170464), [CC 48](https://www.bcn.cl/leychile/navegar?idNorma=172986). Compra como selector interpretativo | Garantia.meses y sumarMeses. Casos del 23 y 24 de marzo y fines de febrero | CL-1 y cambio de versión | Pendiente. Solo bien durable sin excepciones |
| TAX-123 | [CT tributario arts. 10, 123 bis y 124](https://www.bcn.cl/leychile/navegar?idNorma=6374), [guía SII](https://www.sii.cl/servicios_online/docs/informacionRAV.pdf). Acto elegible ya clasificado | ReposicionTributaria.vencimiento. Exige clasificación. Sin plazo judicial | CL-1 y contraste con cinco días | Pendiente. Simulación |
| TAX-52 | [DL 824 art. 52](https://www.bcn.cl/leychile/navegar?idNorma=6368), [SII AT 2026](https://www.sii.cl/valores_y_fechas/renta/2026/personas_naturales.html). Base ordinaria ya fijada | DL824_LIR.escala_monotona y exención inicial. Catala y JS contrastados | 30 bases, 8 aportes por base y total. Navegador en primer umbral | Pendiente. Escala sin créditos ni impuesto final |

CL-1 cubre 461 pares con 41 controles explícitos. Los otros 420 pares exploran calendarios y territorios. Otros 790 pares prueban contradicciones en distintos días, privacidad y proyección de filas futuras incompletas. Los 335 casos judiciales incluyen los seis escenarios monetarios del experimento Catala. Las muestras se solapan. La paridad del resultado no certifica cada feriado. Se incluyen calendario nacional, Arica, Chillán, Chillán Viejo y resto de Ñuble. Otros feriados locales, cambios sobrevenidos, horas de recepción, suspensiones y vías especiales requieren revisión. Las condiciones de vía, compra, notificación y territorio se dan por conocidas al corte. Si son inciertas, se debe indicar esa incertidumbre. La máquina no las descubre.

## Fuentes y responsabilidades

El registro en docs/preguntas/registro.json identifica la definición, teoremas, pruebas, condiciones, objeciones y revisión de cada pregunta. Los 27 ejemplos de docs/preguntas/ejemplos.json son sintéticos. El registro jurídico mantiene pendientes la asignación nominal, la versión aplicable y la decisión independiente. La revisión técnica de esta edición se realizó en el entorno de desarrollo.

Las huellas en fuentes.json distinguen el catálogo local y el texto visible de Ley Chile. La descarga directa de BCN respondió HTTP 401. Para los [artículos 45 y 47 de la Ley 19.880](https://www.bcn.cl/leychile/navegar?idNorma=210676) y el [artículo quinto transitorio de la Ley 21.398](https://www.bcn.cl/leychile/navegar?idNorma=1170464), se compararon dos lecturas de la vista pública en el navegador de investigación. Se conserva únicamente el resumen criptográfico de cada artículo. Las lecturas provienen de la misma fuente. No sustituyen dos dictámenes humanos. Los enlaces pueden mostrar textos actualizados.

Para comprobar esas huellas, copiar localmente el artículo completo en UTF-8, incluyendo su encabezado y todos sus incisos, sin interfaz, notas, líneas del navegador ni encabezado de la sección. Aplicar `python scripts/huella_visible.py "210676/45" --archivo lectura.txt`, sustituyendo el selector por `210676/47` o `1170464/quinto transitorio` según proceda. El programa normaliza Unicode NFC y espacios y elimina el cierre de comillas exterior de la ley modificatoria. Un cambio exige revisar los límites del texto copiado y posibles reformas. La huella del texto visible y las del inventario local se mantienen en categorías distintas. Sigue pendiente contrastar la redacción histórica aplicable a cada hecho. Las instrucciones DT y SII se distinguen de las disposiciones legislativas.

El verificador contrasta 16 filas de las cuatro tablas numeradas del artículo con los programas actuales. La tabla descriptiva de dominios resume decisiones interpretativas. Si el artículo y las pruebas divergen, el proceso se interrumpe. La revisión de las premisas corresponde a especialistas independientes.

## Interfaces y custodia

| Acceso | Qué ejecuta | Uso de la edición |
| --- | --- | --- |
| index.html del paquete o web/estudio.html del repositorio | JavaScript en el dispositivo | Siete ejercicios manuales. El paquete incorpora metadatos de reproducción. |
| CLI expediente, cotejo y escala52 | Ejecutable compilado con Lean | Referencia de los supuestos, diferencias firmadas y escala exacta. |
| Catala 1.3.2 | Intérprete oficial sobre los tres archivos literarios | Prueba interna de 13 ejemplos y comparación de 36 cálculos. No ejecuta el historial probatorio. |
| web/revisor-finiquito.html | JavaScript, PDF.js y OCR local | Prototipo privado de desarrollo. Fuera de la distribución. |
| web/index.html y MCP | Calculadoras anteriores en JS y puente CLI de plazos, IGC y otras consultas | No se expone el expediente CL-1 mediante MCP. No usar esas vías como sustituto del laboratorio. |

Al aplicar un PDF en el revisor de desarrollo se asigna un número local, y la persona revisora puede declarar el grupo de origen. El JSON de cotejo evita nombres, etiquetas libres y texto del documento. Incluye cifras aplicadas, referencias de página, modo de lectura y cambios posteriores. Los valores leídos originalmente requieren una selección adicional que se reinicia tras cada exportación. El informe sigue conteniendo información financiera sensible. Una nueva importación puede reemplazar importes y las referencias asociadas. Es un registro del cotejo actual, sin historial permanente ni autenticación de fuentes. No compartir expedientes reales ni publicar el prototipo.

## Reproducir desde metodos.zip

Extrae en una carpeta vacía. Se probaron Lean 4.14.0 según lean-toolchain, Python 3.11, Node 22 y Catala 1.3.2. Instala Lean con elan y utiliza el [distribuidor oficial de Catala](https://github.com/CatalaLang/installers/releases/tag/1.3.2). En Windows, scripts/catala_local.ps1 comprueba la firma INRIA y SHA-256 del MSI antes de extraerlo dentro de .lake. No modifica PATH. En otros sistemas indica el ejecutable con --catala o CATALA. Ejecuta el verificador desde la raíz sin optimización de Python.

```powershell
./scripts/catala_local.ps1
python -X utf8 scripts/verificar_producto.py
python -X utf8 scripts/test_estudio.py --channel msedge
```

La última prueba usa Playwright 1.58 con Edge o Chromium instalado. El archivo de fuentes incluye la vista sin empaquetar. El informe de esa vista marca desarrollo. El ZIP del laboratorio incorpora huellas de la edición. La comparación con Catala se regenera en .lake/comparacion.json y se contrasta con la copia de docs/investigacion/v2. Para recrear el artículo con ReportLab 4.4.9 y pypdf ejecuta `python docs/investigacion/v3/paper.py`.

El comando `leychilena expediente` consume una línea JSON por caso. Se puede pasar el objeto hallazgo de un informe de plazos. Los identificadores de fuente, página y origen son enteros positivos locales. Las fechas civiles son ISO. En LAB-168 se envía además supuestos con sueldoCentUF positivo de hasta 99.999.999 centésimas, anios de 0 a 99, meses de 0 a 11 y dos indicadores booleanos diasAdicionales y sinAviso. El acto fallo usa acoge o rechaza. La ausencia de documento no equivale a una sentencia de rechazo. El valor vacío de inicio o compra expresa desconocimiento. Solo un dato confirmado puede acreditar. Las referencias conocidas después del corte se descartan antes del control cronológico del hecho. La fecha de conocimiento debe ser válida para ignorar una fila futura. Se exige el resto de su estructura solo cuando la fila ya es visible. Los códigos de aportes están en el orden de los antecedentes conservados. El tipo ausente significa ausencia establecida hasta el cierre del día, nunca que el usuario no encontró un documento. La unidad de salida de `escala52 --mili-uta 13501` es una diezmillonésima de UTA. `cotejo` devuelve la diferencia en CLP o null si no se puede comparar.

```json
{"formato":"CL-1","pregunta":"ADM-59","via":"ordinaria","inicio":"2026-03-06","compra":"","region":"nacional","corte":"2026-03-14","antecedentes":[{"acto":"ingreso","tipo":"consta","fecha":"2026-03-13","conocido":"2026-03-16","fuente":1,"pagina":1,"origen":1,"confirmado":true}]}
```

## Controles en el repositorio de desarrollo

```powershell
python -X utf8 scripts/verificar_producto.py --completo
python -X utf8 scripts/test_edicion.py
python -X utf8 scripts/edicion.py --reconstruir --catala .lake/publicable/catala/CommApp/Catala/toolchain/bin/catala.exe
python -X utf8 scripts/test_estudio.py --zip output/edicion-0.3/laboratorio.zip --channel msedge
python -X utf8 scripts/edicion.py --retirar ADM-59
python -X utf8 scripts/test_estudio.py --zip output/edicion-0.3/retiro.zip --retiro --channel msedge
```

El empaquetador compara las huellas del núcleo, las fichas, la interfaz, las fuentes y el calendario con la edición fijada. Se detiene ante una diferencia. No comprueba automáticamente reformas publicadas en la web. Ante un cambio, suspender la pregunta afectada, conservar el paquete anterior y registrar norma, fecha, impacto y responsable. Modificar el perfil y actualizar el inventario solo después de revisar la nueva versión. Reproducir el caso adverso, los pares y la prueba de retiro antes de autorizar una reedición. El retiro quita la opción de la nueva interfaz. Una copia local previa no puede revocarse a distancia. Consultar [el repositorio](https://github.com/elcomparemaquito/ley-chilena-lean) antes de reutilizar una edición.

**Resultado adverso registrado.** En el estado fc3dbd9 los tres borradores rechazaban sintaxis en Catala 1.3.2. Entre los fallos estaban comparaciones al inicio de línea interpretadas como directivas y la ubicación de etiquetas. La reparación sintáctica permitió reproducir el recargo implícito de 297 UF. Desde 0.2 la simulación exige selección expresa. Si falta sentencia, el cálculo base sigue siendo un supuesto y la simulación solo un contrafactual. Este experimento no determina si el incremento corresponde a una persona.

La configuración de Pages utiliza exclusivamente el laboratorio ficticio si el responsable ha habilitado Pages. Una etiqueta de versión prepara un borrador de GitHub Release. Las salidas CLI y MCP mantienen su condición experimental y requieren evaluación separada. Revisar los archivos adjuntos antes de cualquier publicación. La ficha docs/investigacion/v3/acta-tecnica.md está disponible para la reproducción externa.

## Decisiones que exigen intervención externa

- **Archivo de métodos.** Repetir en otro equipo, cotejar SHA256SUMS, anotar entorno, resultados y divergencias. La reconstrucción local es un ensayo técnico interno. Revisar derechos, responsables y autorización antes de difundir.
- **Artículo.** Aprobar autoría, fuentes, revisión técnica externa, conflictos de interés y texto final. El estudio de 20 expedientes ficticios permanece congelado. Mantener las predicciones fuera de los paquetes de lectura según el protocolo de v1. Los cuatro filtros manuales se evalúan aparte.
- **Producto con documentos.** Dos lecturas independientes por especialidad y arbitraje si procede. Reservar casos inéditos autorizados por familia documental, empleador y causa bajo custodia separada. Revisar privacidad, correcciones, accesibilidad y comprensión. Medir conclusiones favorables y adversas sin apoyo, errores de fechas, omisiones y abstenciones indebidas por tarea. Frenar la salida si alguien interpreta igualdad de montos como recomendación de firmar o si un error de plazo altera la decisión.
- **Estudio Lean y Catala.** Preparar un ejercicio cruzado con el orden de los lenguajes contrabalanceado. Dar a cada participante el mismo texto, unidades y casos. Introducir por separado una condición omitida, un límite alterado y una reforma. Medir detección, falsos positivos, tiempo y cambios necesarios. Separar aprendizaje, familiaridad y desacuerdo jurídico. Registrar el plan antes de reclutar. Sin participantes ni resultados observados hasta la fecha.

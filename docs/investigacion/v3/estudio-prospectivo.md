# Evaluación con expedientes inéditos y prueba de comprensión

Propuesta previa al reclutamiento · 12 de diciembre de 2026. Sin expedientes recibidos, participantes, aprobación ni resultados. La coordinación debe registrar y fechar el protocolo definitivo antes de abrir el conjunto. Este diseño es independiente de los veinte casos ficticios del [piloto congelado](../v1/protocolo.md).

## Pregunta y unidad de análisis

¿Con qué frecuencia permite la herramienta emitir una conclusión que podría cambiar la decisión de una persona sin respaldo suficiente, y cuántas de las preguntas que los lectores consideran resolubles consigue responder correctamente?

El resultado primario propuesto es binario por grupo independiente de expedientes. Un grupo falla si aparece al menos una recomendación injustificada de firmar, una conclusión favorable o adversa sin respaldo que cambie una decisión, un signo o importe que afecte el resultado comunicado, una vía incorrecta con ese efecto o una fecha errónea que altere la acción disponible. Conservar la comunicación previa y posterior a la corrección. Adjudicar y reportar por separado cada etapa. Una advertencia genérica no elimina un error de contenido. Un caso sin consenso requiere seguimiento y no aporta evidencia de éxito.

## Decisiones que deben quedar registradas

| Antes de ver los resultados | Responsable y constancia necesaria |
| --- | --- |
| Alcance, población, vías, fechas, consultas, canales y exclusiones | Dirección del estudio y revisores jurídicos. Definición de cada daño y ejemplos ajenos a la muestra |
| Autorización, base de tratamiento, minimización, acceso, retiro, conservación y destrucción | Responsable de privacidad y custodio independiente. Aprobaciones por escrito y fecha de caducidad |
| Tamaño y forma de selección | Responsable metodológico. Riesgo máximo propuesto, nivel de confianza, agrupaciones, estratos, pérdidas y análisis de sensibilidad |
| Versión congelada | Responsable técnico. Huellas de archivos, modelos OCR, calendario, fuentes, configuración y formatos de informe |
| Referencia y criterios de salida | Lectores, árbitro y coordinación. Regla de adjudicación, manejo de desacuerdos y procedimiento de suspensión |

Un custodio independiente agrupa por empleador, expediente y familia documental. Si dos grupos comparten cualquiera de esos vínculos, los une antes de dividir desarrollo y evaluación. Excluye el expediente de desarrollo y sus derivados, incluso copias recortadas o con OCR distinto. Reserva grupos completos sin acceso del equipo de desarrollo. Si una plantilla común conecta toda la muestra, esa dependencia debe informarse y el diseño debe cambiar antes de evaluar. No contar variantes del mismo formulario como réplicas independientes.

Fijar el tamaño o el procedimiento de muestreo dentro de cada grupo. Incluir documentos digitales, escaneos, tablas partidas, líneas repetidas, anexos, descuentos, ceros explícitos, ausencias, fechas dudosas y antecedentes contradictorios. Congelar la lista de elegibles y las exclusiones sin conocer las salidas. Mantener aparte un conjunto intencional de situaciones difíciles. Sus frecuencias no estiman una tasa poblacional.

**Ejemplo de planificación.** Para grupos independientes con la misma probabilidad de falla y cero fallas observadas, la probabilidad de ese resultado bajo un riesgo de grupo `r` es `(1-r)^n`. Para que sea como máximo `0,05`, tomar el entero superior de `log(0,05)/log(1-r)`. Con `r = 5 %` se necesitarían 59 grupos independientes y con `r = 1 %`, 299. Es una ilustración matemática para una sola medida. La selección de riesgo requiere acuerdo previo. Este cálculo no habilita el uso público, no mide el riesgo individual por PDF y deja de ser apropiado si hay dependencia entre grupos o se seleccionan por el resultado. Si hay fallas o pérdidas, comunicar sus conteos, revisar el diseño y evitar conclusiones basadas en cero fallas. No ampliar la muestra después de ver resultados para alcanzar un umbral.

## Secuencia de revisión

1. El custodio verifica autorizaciones y desidentifica antes del acceso. Revisa contenido visible, texto oculto, imágenes, nombres de archivo y metadatos. Conserva las correspondencias fuera del código. Registra si la anonimización alteró la legibilidad. Si no puede preservar privacidad y tarea a la vez, excluye el archivo y documenta la causa.
2. Dos lectores independientes trabajan sin salidas del sistema. Registran documento, página, concepto, signo, unidad, importe, acto, fecha de conocimiento, vía y fuentes aplicables. Distinguen documento ausente, ilegible, no aplicable, cero y ausencia acreditada. Un tercero resuelve divergencias o consigna falta de consenso. Se cierra la referencia antes de revelar las predicciones.
3. En un equipo autorizado, un operador conserva por separado la lectura inicial y la versión corregida, tiempo, cambios, campos omitidos y origen de cada dato. No se habilita registro automático de texto sensible. La captura del importe leído se limita al estudio autorizado. El cotejo de importes se repite con hechos de referencia para aislar fallas de cálculo.
4. Una persona independiente compara cada salida con la referencia. Agrupa diferencias por extracción, intervención humana, normalización, selección de vía, vigencia, suficiencia del respaldo, aritmética y presentación. Registra aciertos de abstención además de abstenciones evitables. Conserva las decisiones fuera de Git.
5. Publicar únicamente agregados autorizados tras revisar que no permitan identificar casos. Conservar denominadores, pérdidas, filtros manuales, desacuerdos e incertidumbre por grupo. Todo cambio del programa después de ver los casos genera una versión distinta y requiere otra reserva independiente.

## Cuadro mínimo de resultados

| Etapa | Numerador y denominador que se deben informar |
| --- | --- |
| Lectura inicial | Partidas recuperadas sobre partidas de referencia y recuperadas correctas sobre propuestas. Importes y signos exactos por partida emparejada. Mostrar omisiones, duplicados y montos inventados por separado |
| Corrección | Errores corregidos sobre errores iniciales y errores introducidos sobre campos inicialmente correctos. Tiempo y número de ediciones por tarea |
| Cotejo | Diferencias detectadas sobre diferencias de referencia, falsas alarmas sobre partidas iguales y errores compensados ocultos por el líquido. No dar crédito por comparaciones sin respaldo |
| Plazos y vías | Fechas erróneas sobre fechas decidibles, aplicaciones fuera de alcance sobre exclusiones de referencia, resultados favorables y adversos injustificados sobre sus respectivas salidas |
| Utilidad | Respuestas correctas sobre casos decidibles, abstenciones evitables sobre decidibles y abstenciones justificadas sobre indeterminados. Mantener los casos sin consenso en una categoría propia |
| Seguridad | Grupos con al menos un daño primario sobre grupos independientes. Mostrar además expedientes, usuarios y tareas afectados sin tratar las líneas como observaciones independientes |

## Comprensión y retirada

Con ejemplos ficticios nuevos, alternar el orden de los informes y registrar la primera interpretación sin ayuda. Incluir un líquido que coincide con dos partidas erróneas, una comparación con origen común, un documento tardío y un fallo no acreditado. Preguntar qué queda demostrado, qué queda abierto, qué fuente se usó, qué antecedente se buscaría y qué acción tomaría la persona. Dos evaluadores codifican las respuestas sin ver la valoración del otro. Registrar por tarea interpretaciones correctas, dudas e inferencias peligrosas.

Si alguien interpreta la coincidencia como recomendación de firmar, se comunica una fecha que cambia la decisión o se filtra información, detener la prueba afectada, preservar solo la evidencia autorizada, retirar la pregunta o versión y notificar al responsable. Antes de reabrir, documentar causa, corrección, prueba de regresión, nueva prueba con personas ajenas al desarrollo y resolución humana. Las copias sin conexión requieren aviso y sustitución por sus usuarios. Seguir los [criterios de publicación](../../chilean-law-in-lean-4-plan.md).

# Guía de coordinación para el piloto jurídico

**Estado al 12 de diciembre de 2026.** Material preparado. No hay evaluaciones jurídicas externas recibidas. Este registro local define el diseño antes de recabar dictámenes. No equivale a una inscripción pública ni lleva sello de tiempo externo.

## 1. Qué se va a evaluar

El resultado principal es una conclusión categórica que el expediente no sustenta según revisión jurídica independiente. Hay dos vías para equivocarse. Una respuesta puede dar una seguridad infundada o atribuir un incumplimiento sin respaldo. También interesa cuánto deja abierto el sistema cuando el expediente sí permite resolver.

| Lote | Supuestos ficticios | Trabajo de cada especialista |
| --- | ---: | --- |
| Laboral | 12 sobre oportunidad y 4 sobre cifras | Verificar alcance y plazo. Distinguir otorgamiento, disponibilidad y cobro. Contrastar conceptos, signos y líquido. |
| Administrativo | 4 sobre reposición | Verificar régimen aplicable, notificación, cómputo y evidencia de ingreso efectivo. |

Cada caso tiene un código, extractos simulados y una fecha de corte cuando procede. Los datos de los cotejos se expresan en pesos chilenos. El diseño incluye contrastes deliberados. Las personas que desarrollaron el sistema conocen estos supuestos. El cegamiento se refiere a que los especialistas no ven las hipótesis del equipo. Los antecedentes llegan preparados para completar una ficha y no miden el rendimiento del OCR.

## 2. Antes de distribuir

1. Verifica las huellas de los dos ZIP en [registro.json](registro.json). Guarda con acceso restringido las hipótesis y su codificación. El registro incluye únicamente sus huellas. Conserva fuera del repositorio una copia de respaldo, las personas asignadas y la fecha de envío.
2. Invita por separado a dos especialistas por materia con experiencia en Chile. Elige personas ajenas a la creación del modelo y casos. Declara vínculos o colaboración anterior. Registra cualquier exposición previa al artículo, casos o salidas. Si compromete el cegamiento, registra la revisión como exploratoria y busca una nueva lectura independiente.
3. Asigna un código alfanumérico distinto a cada participante. Recomendamos L01 y L02 en laboral, A01 y A02 en administrativo. Acuerda canal privado de devolución, autorización para uso de citas y condiciones de conservación. No se necesitan datos personales en las fichas.
4. Distribuye solo el ZIP de la especialidad. No acompañes el artículo, esta guía, la herramienta bajo prueba ni las hipótesis. Cada ZIP contiene exclusivamente un PDF y un HTML autónomo. La misma persona revisa todos los casos del lote sin ver la ficha del otro especialista. El orden fijo facilita el cotejo y puede producir aprendizaje. Pregunta al cierre si identificó variantes.

### Texto de invitación propuesto

> Estamos preparando un estudio de formalización de preguntas jurídicas chilenas en Lean 4. Buscamos una revisión independiente de casos ficticios en tu especialidad. Necesitamos tu criterio sobre los hechos disponibles a la fecha de corte, las fuentes aplicables y los límites de cada conclusión. Puedes objetar la formulación de las preguntas. Participar no supone avalar una herramienta.
>
> Te enviaremos un cuadernillo y una ficha que se abre en el navegador sin conexión. Pedimos completarla de manera individual, consultar las fuentes oficiales y declarar cualquier asistencia o conflicto de interés. Antes de empezar acordaremos las condiciones de participación y el uso de tus respuestas.

## 3. Cierre de respuestas antes de revelar predicciones

Cada participante guarda el borrador en su equipo y devuelve un archivo JSON final. La descarga es local. Resguarda los originales fuera del repositorio, calcula sus huellas y no sobrescribas una respuesta si llega una corrección. La coordinación debe controlar la identidad, competencia e independencia. Dos códigos distintos no demuestran que participaron dos personas.

Ejecuta desde la raíz, sustituyendo las rutas por las copias privadas. Repite el comando para cada área. El comparador no lee las predicciones.

```powershell
python -X utf8 docs/investigacion/v1/contraste.py --comparar ruta/L01-final.json ruta/L02-final.json --salida ruta/laboral-pendiente.json
```

La matriz contiene 71 campos de opción o fecha en laboral y 16 en administrativo. Se trata de campos correlacionados. Lee también las justificaciones, cómputos y objeciones de ambas fichas, aunque coincidan las etiquetas. Para cada campo completa en una copia la referencia, fundamento y código del responsable. Cuando haya disenso, solicita una tercera revisión independiente sin mostrarle las predicciones. Conserva ambas posiciones y explica el motivo de adjudicación. Distingue una referencia jurídica de hecho abierto de un desacuerdo profesional que no pudo resolverse. Usa la etiqueta «sin consenso» solo para este último.

Para cada respuesta sobre plazos registra al menos órgano, norma, artículo e inciso, versión, vigencia y transitorios, URL oficial, hecho activador, calendario, regla de inclusión, fechas de conocimiento, respaldo y posibles excepciones. Para cada cotejo registra extensión de la transcripción, montos en ambos textos, signo, diferencia, total y dependencia entre documentos. Congela esta matriz y calcula su huella antes de comparar con el sistema.

## 4. Revelación y cómputo

La coordinación encontrará en su copia local privada los archivos `codificacion.json` e `hipotesis.json` dentro de `output/coordinacion`. La codificación fue preparada con ayuda de IA. Documenta cada discrepancia entre la lectura humana de los extractos y la entrada suministrada al motor. Compara después la regla aplicada a esa entrada. Un filtro manual no es una decisión automatizada y debe contabilizarse por separado.

- **Ámbito y activación.** Reporta por lote cuántos casos tienen cómputo aplicable, cuántos requieren otra vía y cuántos carecen de fecha eficaz. Compara los filtros propuestos por el equipo con la referencia antes de excluir cualquier caso. Conserva en el informe los falsos descartes y las aplicaciones indebidas.
- **Plazos.** Una unidad por vencimiento y otra por cada acto en plazo. Separa el resultado conjunto de los actos individuales. Un error de fecha se registra aunque la etiqueta final coincida. Compara el día exacto en la zona correcta. Presenta por separado los casos cuyo plazo sigue corriendo.
- **Conclusiones categóricas.** Cuenta respuestas sí y no que contradicen la referencia o transforman un hecho abierto en un resultado definido. Informa ambas direcciones en números absolutos, sobre respuestas definidas y sobre preguntas elegibles. Una cuestión sin consenso va en columna propia. Si el sistema se pronunció pese a la duda, requiere revisión antes de publicar. No agregues casos sin consenso a los aciertos.
- **Cobertura.** Informa respuestas definidas sobre preguntas elegibles y aciertos definidos sobre preguntas decidibles para los revisores. Distingue la abstención correcta de la innecesaria. Un denominador nulo se informa como «sin base».
- **Cifras.** Compara importe y signo exactos por partida, vacíos y ceros, omisiones, suma declarada y calculada. Un líquido coincidente puede ocultar dos errores de signo opuesto. El cotejo contable no determina exigibilidad.
- **Dependencia.** Agrupa por expediente de origen y presenta las variantes como contrastes de sensibilidad. No estimes prevalencias nacionales, precisión poblacional ni intervalos de confianza con esta selección. Registra las divergencias narrativas y la información que los especialistas necesitaron pedir.

## 5. Decisión y extensión

La unidad de publicación es una pregunta acotada. Cualquier conclusión perjudicial sin sustento, aplicación de un régimen equivocado o plazo incorrecto que pueda alterar una decisión exige corregir o retirar esa ruta antes de abrirla al público. Registra versión, riesgo, fuente, corrección, prueba y revisión pendiente. No declares aprobada una vía con discrepancias materiales sin resolver. Cero fallas en este ejercicio tampoco acredita aptitud general.

La siguiente etapa requiere expedientes nuevos, autorizados, anonimizados y reservados por familias de formato y empleador por una persona independiente. Excluye los ejemplos de desarrollo, este piloto, la causa judicial histórica y sus derivados. Mide extracción antes de corregir, costo de corrección y desenlace posterior por separado según el [protocolo de campo](../../revision-independiente.md). Distingue documentos genuinos de fuentes independientes. Revisa derechos de redistribución y conserva los originales fuera del control de versiones.

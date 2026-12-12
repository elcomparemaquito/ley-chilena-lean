# Edición 0.3.1 · Inicio de un procedimiento administrativo

12 de diciembre de 2026 · Candidata local de investigación. Solo ejemplos ficticios. Se mantiene el artículo 0.3 y se identifica por separado el nuevo anexo. Pendientes dictámenes, reproducción externa y aprobación. No se adjuntan expedientes reales.

**English.** This supplement models an amendment that depends on when proceedings started. A reviewer supplies an effective service date supported by a record available at the cutoff. A date printed on the decision cannot activate the clock. The annex is separate from the 0.3 paper and its theorem counts. Independent review is pending.

## Prueba de dos minutos

1. Abre index.html de la carpeta extraída, elige **Reposición** y pulsa **Cargar ejemplo de julio**. El procedimiento empieza el 30 de junio. Una constancia de notificación del 6 de julio se da por verificada. El ingreso del 13 se conoce el 14. El informe indica que se conserva el régimen previo a la reforma.
2. Cambia solo el inicio del procedimiento al 1 de julio. Se anula la confirmación anterior y se suspende el cálculo. Selecciona **Notificación eficaz verificada** para comparar con el mismo dato ya comprobado bajo la otra hipótesis. El informe indica régimen reformado. En ambos casos, al suponer la misma fecha eficaz, el cálculo ordinario llega al 13. El cambio legal afecta la premisa que debe comprobarse.
3. Elige **Solo fecha impresa en el acto**. Desaparece el vencimiento. Prueba después una constancia conocida el 15 de julio, confirma su eficacia y mantén el corte al 14. La constancia no aparece en el informe. Al mover el corte al 15 sí puede usarse.
4. En **Plazo del finiquito**, desmarca la disponibilidad. El diagrama conserva el otorgamiento y deja el otro acto sin acreditar. En **Montos**, la diferencia entre líquido transcrito y declarado se informa aunque todas las partidas coincidan con sus respaldos.

## Alcance jurídico del anexo

Los [artículos 76 y 77 de la Ley 21.806](https://www.bcn.cl/leychile/navegar?idNorma=1221118) modifican la [Ley 19.880](https://www.bcn.cl/leychile/navegar?idNorma=210676) y vinculan la transición al inicio del procedimiento. Se distingue la situación previa al 1 de julio de 2026 de la posterior, incluido ese día. Para el período anterior sigue haciendo falta comprobar el texto aplicable al inicio. Para el período posterior deben comprobarse el régimen, el canal y la eficacia. La selección no reemplaza esa revisión.

Se asume un procedimiento ordinario. La fecha de inicio del procedimiento se declara conocida al corte. El medio, los efectos de la notificación electrónica o tácita, los reglamentos, el cómputo desde un envío y las vías especiales quedan fuera de la determinación automática. El dato eficaz procede de una revisión humana. El anexo permite una sola lectura de ese dato. Si hay lecturas incompatibles, seleccionar eficacia pendiente. Se conservan múltiples constancias del ingreso. El selector de esta reforma no determina la vigencia completa de la ley.

El registro de lecturas añade las huellas de ambos artículos completos. Se cotejaron dos accesos de Ley Chile por número de ley e identificador de norma, con espacios normalizados y texto NFC. Son dos consultas del mismo proveedor. No equivalen a dos fuentes independientes. Las versiones históricas siguen pendientes.

## Reproducir el adaptador ADM-1

En la raíz de métodos, tras compilar con `lake build leychilena`, ejecutar `python -X utf8 scripts/test_inicio.py`. El programa verifica la política de dependencias de los seis teoremas del anexo y compara informes completos de Lean y JavaScript. El comando `lake env lean --run docs/investigacion/v3_1/Inicio.lean` admite una línea JSON por caso. Ejemplo de entrada sintética con fecha impresa.

```json
{"formato":"ADM-1","procedimiento":"2026-06-30","notificacion":{"tipo":"impreso","fecha":"2026-07-06","conocido":"2026-07-06","fuente":9,"pagina":1,"origen":9},"caso":{"formato":"CL-1","pregunta":"ADM-59","via":"ordinaria","inicio":"","compra":"","region":"nacional","corte":"2026-07-14","antecedentes":[]}}
```

En esta entrada, el control selecciona anterior y el hallazgo devuelve faltaInicio sin fecha de vencimiento. Cambiar impreso por eficaz habilita el cómputo y queda pendiente acreditar el ingreso. En la entrada, `caso.inicio` debe estar vacío. La salida contiene `controlInicio` y `hallazgo`. Para reproducir desde la exportación de la interfaz, usar los campos formato, procedimiento y notificacion de controlInicio y el objeto hallazgo como caso con inicio vacío. Los registros descartados por fecha permanecen fuera de la exportación.

El comando histórico `leychilena expediente` sigue recibiendo CL-1 con el inicio ya establecido. La demostración actual de reposición pasa por ADM-1 antes de CL-1. Los seis teoremas pertenecen al anexo y no cambian los conteos del artículo. La vista ejecuta JavaScript. Los controles numéricos con Catala se reproducen en el archivo de métodos. La formalización de la transición está en Lean.

## Contrastar un informe sin volver a introducir los datos

En el archivo de métodos, compila con `lake build leychilena` y ejecuta `python -X utf8 scripts/reproducir_informe.py ruta/ADM-59-ejemplo.json` con una descarga del laboratorio 0.3.1. Puedes pasar más rutas en la misma orden. Se admiten las siete preguntas. Para reproducir la prueba en navegador, ejecuta `python -X utf8 scripts/test_estudio.py --zip ruta/laboratorio.zip` con Playwright y Chromium, o añade `--channel msedge`.

El cliente local coteja la versión, las huellas del catálogo y el perfil de la pregunta. Recalcula en Lean los hallazgos de plazos y de supuesto judicial, los tramos y los efectos de cada partida. Para montos, Python comprueba las etiquetas, los totales y el descuadre. No verifica la prosa, la presentación del calendario, la autenticidad del archivo o el documento original. Cambiar los datos de entrada y recalcular el resultado correspondiente puede generar otro informe coherente. Usar una compilación y un manifiesto de confianza. No cargar expedientes reales.

## Resumen del artículo 0.3

Un comprobante conocido después del vencimiento puede acreditar una presentación oportuna. La falta de un comprobante deja abierta la pregunta. El artículo estudia cómo conservar esa distinción al revisar el finiquito y la reposición administrativa. Se formalizan reglas sobre observaciones incompletas y se contrastan las salidas de Lean y JavaScript. Un ejemplo con Catala permite aislar una diferencia de 297 UF que depende de una premisa judicial. Los experimentos prueban propiedades y coincidencias de implementación bajo supuestos expresos. La revisión profesional de los supuestos y la medición con expedientes inéditos quedan pendientes.

## Distribución y límites

El paquete contiene un identificador de edición y una lista de retiros. Si falta el registro al cargar la interfaz o es incompatible con el HTML, se deshabilitan las consultas. Verificar el manifiesto por separado. Este mecanismo detecta copias mezcladas, no autentica la procedencia ni revoca archivos ya copiados. Para conservar la edición original usar el commit 2452dec. Las instrucciones 0.3 que siguen describen los experimentos previos. En la interfaz actual, volver a comprobar la eficacia después de editar la fecha, el procedimiento o la referencia. Los cambios, pruebas y documentación del anexo se prepararon con asistencia de Codex.

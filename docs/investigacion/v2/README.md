# Ley chilena en Lean 4 · edición 0.2

**Candidata de investigación del 12 de diciembre de 2026.** Autoría, aprobación, reproducción por una persona independiente y validación jurídica pendientes. Sin resultados externos. Contribución de IA en el código, pruebas, redacción y síntesis de fuentes, incluido el trabajo previo con Gemini y la ampliación con Codex. El titular del proyecto debe confirmar autorías, afiliaciones, licencias y responsabilidades antes de difusión. Código y material original bajo MIT. Se enlazan las fuentes oficiales. No se redistribuyen los PDF de desarrollo, el instalador de Catala ni los formularios del estudio.

## Recorrido de cinco minutos

Extrae laboratorio.zip completo y abre index.html en un navegador moderno. En el repositorio abre web/estudio.html. Usa solo datos ficticios. La vista no guarda sesiones. Cambiar de pregunta o restaurar el ejemplo borra los cambios del formulario. Los informes descargados quedan en el equipo. Los enlaces a fuentes requieren conexión y solo se abren al pulsarlos.

1. En Reposición la notificación se supone eficaz el viernes 6 de marzo de 2026. Los cinco días hábiles son del 9 al 13. Al corte del 14 falta evidencia. Mueve el corte al 16. El ingreso del 13 se acredita al incorporarse su respaldo. Cambia la fecha del hecho al 15. Un acto tardío aislado deja abierta la posibilidad de otro anterior.
2. Restaura el ejemplo, mueve el corte al 16 y agrega una ausencia hasta el 13 conocida el 16. Confirma el segundo respaldo. Aparece un conflicto y se conservan las dos referencias. Cambia la vía a acto tributario para observar el bloqueo de la regla ordinaria.
3. En Plazo del finiquito quita la confirmación de disponibilidad. Un instrumento otorgado deja de bastar. En Montos, dos diferencias de $20.000 se compensan. Distingue el origen del documento de la mera igualdad del líquido.
4. En Garantía cambia la compra del 24 al 23 de marzo de 2022. Mantén la entrega del 1 de abril. Bajo la hipótesis definida, el límite pasa de octubre a julio. En Reposición tributaria prueba la misma notificación de marzo y elimina la clasificación.
5. En Escala tributaria contrasta 13,500 y 13,501 UTA. El salto de 0,001 UTA añade 0,00004 UTA. Guarda el informe. Comprueba el identificador de la pregunta, las unidades, fuentes, calendario, versión y motor.

## Qué se puede afirmar

Cada fila necesita responsable técnico humano, especialista jurídico y decisión de salida. Los tres siguen sin asignación nominal. La fecha de corte de la edición limita los ejemplos. Los calendarios de días admiten hechos iniciales de 2026 y la garantía compras desde 2022. Los vencimientos posteriores al corte son proyecciones bajo las reglas declaradas. Estos límites de simulación no fijan la vigencia real de una ley.

| Pregunta | Fuente y condición por verificar | Motor y propiedad comprobada | Prueba de interfaz | Dictamen y decisión |
| --- | --- | --- | --- | --- |
| LAB-AMT | Montos confirmados en CLP. Signo, procedencia, declaración de integridad y origen a cargo del usuario | JS y Cotejo.diferencia en Lean. Signo, cancelación y falta de respaldo | 100 combinaciones de líneas, ejemplo de cancelación | Pendiente. Aritmética de ejemplo |
| LAB-177 | [CT 177](https://www.bcn.cl/leychile/navegar?idNorma=207436), [DT 596 p. 2](https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2). Vía presencial confirmada. Sábado admisible salvo festivo | Plazo177.vencimiento y PruebaTemporal.revisar. Conjunción y límite inclusivo | 83 casos y 6 rechazos originales, CL-1 y navegador | Pendiente. Simulación |
| ADM-59 | [Ley 19.880 arts. 1, 25, 45 a 47 y 59](https://www.bcn.cl/leychile/navegar?idNorma=210676). Notificación eficaz, régimen general | Reposicion.vencimiento. Sin fecha o con vía especial no calcula. Evidencia al corte | CL-1, marzo, conflicto y vía especial | Pendiente. Simulación |
| CON-21 | [Ley 19.496 arts. 20 y 21](https://www.bcn.cl/leychile/navegar?idNorma=1160403), [Ley 21.398 art. quinto transitorio](https://www.bcn.cl/leychile/navegar?idNorma=1170464), [CC 48](https://www.bcn.cl/leychile/navegar?idNorma=172986). Compra como selector interpretativo | Garantia.meses y sumarMeses. Casos del 23 y 24 de marzo y fines de febrero | CL-1 y cambio de versión | Pendiente. Solo bien durable sin excepciones |
| TAX-123 | [CT tributario arts. 10, 123 bis y 124](https://www.bcn.cl/leychile/navegar?idNorma=6374), [guía SII](https://www.sii.cl/servicios_online/docs/informacionRAV.pdf). Acto elegible ya clasificado | ReposicionTributaria.vencimiento. Exige clasificación. Sin plazo judicial | CL-1 y contraste con cinco días | Pendiente. Simulación |
| TAX-52 | [DL 824 art. 52](https://www.bcn.cl/leychile/navegar?idNorma=6368), [SII AT 2026](https://www.sii.cl/valores_y_fechas/renta/2026/personas_naturales.html). Base ordinaria ya fijada | DL824_LIR.escala_monotona y exención inicial. Catala y JS contrastados | 30 bases, 8 aportes por base y total. Navegador en primer umbral | Pendiente. Escala sin créditos ni impuesto final |

CL-1 cubre 461 pares con 41 controles explícitos. Los otros 420 pares exploran calendarios y territorios. La paridad del resultado no certifica cada feriado. Se incluyen calendario nacional, Arica, Chillán, Chillán Viejo y resto de Ñuble. Otros feriados locales, cambios sobrevenidos, horas de recepción, suspensiones y vías especiales requieren revisión. Las condiciones de vía, compra, notificación y territorio se dan por conocidas al corte. Si son inciertas, se debe indicar esa incertidumbre. La máquina no las descubre.

Las huellas de fuentes.json corresponden a artículos normalizados del inventario local y ficheros técnicos. Falta la huella de los arts. 45 y 47 de la Ley 19.880 y del quinto transitorio de la Ley 21.398. También falta revisar la versión exacta aplicable al hecho de cada caso, incluidos los cambios entre compra y recepción. Los enlaces de BCN pueden mostrar un texto actualizado. La DT y el SII son fuentes de interpretación o instrucciones administrativas. Ninguna huella acredita validez jurídica. LAB-AMT coteja documentos. Las huellas de las normas laborales adicionales sirven al contraste paralelo de indemnizaciones.

## Reproducir desde metodos.zip

Extrae en una carpeta vacía. Se probaron Lean 4.14.0 según lean-toolchain, Python 3.11, Node 22 y Catala 1.3.2. Instala Lean con elan y utiliza el [distribuidor oficial de Catala](https://github.com/CatalaLang/installers/releases/tag/1.3.2). En Windows, scripts/catala_local.ps1 comprueba la firma INRIA y SHA-256 del MSI antes de extraerlo dentro de .lake. No modifica PATH. En otros sistemas indica el ejecutable con --catala o CATALA. Ejecuta el verificador desde la raíz sin optimización de Python.

```powershell
./scripts/catala_local.ps1
python -X utf8 scripts/verificar_producto.py
python -X utf8 scripts/test_estudio.py --channel msedge
```

La última prueba usa Playwright 1.58 con Edge o Chromium instalado. El archivo de fuentes incluye la vista sin empaquetar. El informe de esa vista marca desarrollo. El ZIP del laboratorio incorpora huellas de la edición. La comparación con Catala se regenera en .lake/comparacion.json y se contrasta con la copia de docs/investigacion/v2. Para recrear el artículo con ReportLab 4.4.9 y pypdf ejecuta `python docs/investigacion/v2/paper.py`.

El comando `leychilena expediente` consume una línea JSON por caso. Se puede pasar el objeto hallazgo de un informe de plazos. Los identificadores de fuente, página y origen son enteros positivos locales. Las fechas civiles son ISO. El valor vacío de inicio o compra expresa desconocimiento. Solo un dato confirmado puede acreditar. Las referencias conocidas después del corte se descartan antes del control cronológico del hecho. Se exige siempre un registro bien tipado y una fecha de conocimiento válida. El tipo ausente significa ausencia establecida hasta el cierre del día, nunca que el usuario no encontró un documento. La unidad de salida de `escala52 --mili-uta 13501` es una diezmillonésima de UTA. `cotejo` devuelve la diferencia en CLP o null si no se puede comparar.

```json
{"formato":"CL-1","pregunta":"ADM-59","via":"ordinaria","inicio":"2026-03-06","compra":"","region":"nacional","corte":"2026-03-14","antecedentes":[{"acto":"ingreso","tipo":"consta","fecha":"2026-03-13","conocido":"2026-03-16","fuente":1,"pagina":1,"origen":1,"confirmado":true}]}
```

## Controles en el repositorio de desarrollo

```powershell
python -X utf8 scripts/verificar_producto.py --completo
python -X utf8 scripts/test_edicion.py
python -X utf8 scripts/edicion.py --reconstruir --catala .lake/publicable/catala/CommApp/Catala/toolchain/bin/catala.exe
python -X utf8 scripts/test_estudio.py --zip output/edicion/laboratorio.zip --channel msedge
python -X utf8 scripts/edicion.py --retirar ADM-59
python -X utf8 scripts/test_estudio.py --zip output/edicion/retiro.zip --retiro --channel msedge
```

El empaquetador compara las huellas de fuentes y calendario con la edición fijada. Se detiene ante una diferencia. No comprueba automáticamente reformas publicadas en la web. Ante un cambio, suspender la pregunta afectada, conservar el paquete anterior y registrar norma, fecha, impacto y responsable. Modificar el perfil y actualizar el inventario solo después de revisar la nueva versión. Reproducir el caso adverso, los pares y la prueba de retiro antes de autorizar una reedición. El retiro quita la opción de la nueva interfaz. Una copia local previa no puede revocarse a distancia. Consultar [el repositorio](https://github.com/elcomparemaquito/ley-chilena-lean) antes de reutilizar una edición.

**Resultado adverso registrado.** En el estado fc3dbd9 los tres borradores rechazaban sintaxis en Catala 1.3.2. Entre los fallos estaban comparaciones al inicio de línea interpretadas como directivas y la ubicación de etiquetas. La reparación sintáctica permitió reproducir el recargo implícito de 297 UF. En 0.2 la simulación exige selección expresa. Si falta sentencia, el cálculo base sigue siendo un supuesto y la simulación solo un contrafactual. Este experimento no determina si el incremento corresponde a una persona.

La configuración de Pages utiliza exclusivamente el laboratorio ficticio si el responsable ha habilitado Pages. Una etiqueta de versión prepara un borrador de GitHub Release. Las salidas CLI y MCP mantienen su condición experimental y requieren evaluación separada. Revisar los archivos adjuntos antes de cualquier publicación. La ficha docs/investigacion/v2/acta-tecnica.md está disponible para la reproducción externa.

## Decisiones que exigen intervención externa

- **Archivo de métodos.** Repetir en otro equipo, cotejar SHA256SUMS, anotar entorno, resultados y divergencias. La reconstrucción local es un ensayo técnico interno. Revisar derechos, responsables y autorización antes de difundir.
- **Artículo.** Aprobar autoría, fuentes, revisión técnica externa, conflictos de interés y texto final. El estudio de 20 expedientes ficticios permanece congelado. Mantener las predicciones fuera de los paquetes de lectura según el protocolo de v1. Los cuatro filtros manuales se evalúan aparte.
- **Producto con documentos.** Dos lecturas independientes por especialidad y arbitraje si procede. Reservar casos inéditos autorizados por familia documental, empleador y causa bajo custodia separada. Revisar privacidad, correcciones, accesibilidad y comprensión. Medir conclusiones favorables y adversas sin apoyo, errores de fechas, omisiones y abstenciones indebidas por tarea. Frenar la salida si alguien interpreta igualdad de montos como recomendación de firmar o si un error de plazo altera la decisión.
- **Estudio Lean y Catala.** Preparar un ejercicio cruzado con el orden de los lenguajes contrabalanceado. Dar a cada participante el mismo texto, unidades y casos. Introducir por separado una condición omitida, un límite alterado y una reforma. Medir detección, falsos positivos, tiempo y cambios necesarios. Separar aprendizaje, familiaridad y desacuerdo jurídico. Registrar el plan antes de reclutar. Sin participantes ni resultados observados hasta la fecha.

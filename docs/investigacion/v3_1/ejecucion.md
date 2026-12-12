# Registro de entrega 0.3.1

**12 de diciembre de 2026 · Verificación interna local.** El resultado de esta ejecución es una candidata para evaluación independiente. Ninguna pregunta está habilitada como orientación jurídica para documentos reales. No se ejecutó un despliegue, una publicación remota ni un envío a terceros.

[Recorrido de uso](README.md) · [Contraste con las autoridades](autoridades.md) · [Artículo 0.3](../v3/paper.md) · [Acta técnica sin completar](../v3/acta-tecnica.md) · [Protocolo del piloto](../v1/protocolo.md)

## Archivos verificados

La versión de los experimentos del artículo sigue siendo 0.3. El anexo ADM-1, el diagrama por acto, los controles de retiro y el cliente de reproducción se entregan en la 0.3.1. Los archivos y las huellas de la 0.3 se preservan. Las diferencias de este registro se refieren a la nueva ejecución.

| Archivo | Contenido sin contar SHA256SUMS | SHA-256 de la copia local |
| --- | --- | --- |
| laboratorio.zip | 13 entradas, siete ejercicios | `0dca7663c55f00efa768021785309fa4dfe782c69a4603702fc37f6949b9f4de` |
| metodos.zip | 212 entradas, manuscrito, fuentes, cliente y pruebas | `7c0f6fc43c4c75806d5dae2e93975be8807bd951e7229aa61afdc9f899eef341` |
| retiro.zip | 13 entradas, ensayo de retiro de ADM-59 | `4d856e6f0c43175dc99802ec70d31babf7919524d3a9e3ebc81bd846c45092a1` |

Se comprobó la integridad de cada ZIP, se contrastaron los archivos con la lista de construcción y se cotejó la carpeta extraída del laboratorio. Las pruebas de determinismo invirtieron el orden de inserción. El control del inventario compara también el código del anexo y los artículos 76 y 77 de la Ley 21.806. Quedan fuera los lotes y las predicciones del piloto, PDF, OCR, ejecutables, archivos de personas y copias privadas. Se incluye LICENSE del repositorio. La aprobación de autoría, responsabilidades y derechos de difusión sigue pendiente.

## Repetición local

Se usaron Windows, Lean 4.14.0, Python 3.11, Node 22, Catala 1.3.2 y Playwright con Edge. Desde el repositorio, con Catala disponible o indicando su ruta mediante `--catala`, ejecutar estos comandos. Las instrucciones de reproducción desde el ZIP están en su archivo LEEME.md. Mantener la optimización de Python desactivada para ejecutar todas las aserciones de la suite.

```powershell
python -X utf8 scripts/verificar_producto.py --completo
python -X utf8 scripts/test_edicion.py
python -X utf8 scripts/edicion.py --reconstruir
python -X utf8 scripts/test_estudio.py --channel msedge --zip output/edicion-0.3.1/laboratorio.zip --captura output/edicion-0.3.1/marzo.png
python -X utf8 scripts/reproducir_informe.py output/edicion-0.3.1/julio.json
python -X utf8 scripts/edicion.py --retirar ADM-59
python -X utf8 scripts/test_estudio.py --channel msedge --zip output/edicion-0.3.1/retiro.zip --retiro
python -X utf8 scripts/test_cerrar_piloto.py
```

El control completo de la biblioteca y las regresiones pasó en el repositorio. La verificación del archivo de métodos se repitió en un directorio temporal vacío, con 320 tareas de compilación. GitHub Actions continúa sin ejecutar por este trabajo. El archivo de retiro es solo un ensayo. La comprobación de metadatos impide volver a las preguntas de desarrollo si el registro falta o no corresponde a la edición y a sus retiros. No constituye una firma. Cualquier usuario de una copia anterior tiene que sustituirla.

## Resultados por pregunta

| Pregunta | Versión y fuente | Ejecución y propiedad comprobada | Interfaz y caso límite | Dictamen externo | Salida |
| --- | --- | --- | --- | --- | --- |
| LAB-AMT | CLP, regla de comparación, sin determinación de derecho | Lean para efecto firmado y ausencia de respaldo. JS para cotejo. Python para etiquetas y totales | 100 combinaciones. Dos errores compensados y un líquido incorrecto con partidas iguales | Pendiente | Solo investigación |
| LAB-177 | CT 177 y criterios DT. Texto a fecha de separación pendiente | Lean y JS. Conjunción, corte y conflicto | 83 escenarios y seis rechazos previos. Diagrama de dos actos y corte sin disponibilidad | Pendiente | Solo investigación |
| ADM-59 | Ley 19.880 y transición de la Ley 21.806. Eficacia externa | Seis teoremas del anexo y comparación Lean y JS sobre 349 casos. Incluye la imposibilidad de activar desde un impreso | Cambio de 30 de junio a 1 de julio. Se pide reconfirmar. Si la constancia todavía no se conoce, el informe coincide con el que carece de constancia | Pendiente | Solo investigación |
| CON-21 | Leyes 19.496 y 21.398. Compra como hipótesis de selección | Lean y JS. Cambio de período y fin de mes | Dos compras en días consecutivos, misma recepción | Pendiente | Solo investigación |
| TAX-123 | Código Tributario y guía SII. Clasificación externa | Lean y JS. La vía especial impide el cálculo ordinario | Mismo acto y distinta vía. El plazo judicial no forma parte del ejercicio | Pendiente | Solo investigación |
| TAX-52 | DL 824 y tabla SII AT 2026 | Lean, JS y Catala. Monotonía en Lean y 30 cálculos comparados por tramos | 13,500 y 13,501 UTA. Comprobación de tasa, aportes y total | Pendiente | Solo investigación |
| LAB-168 | CT 161 a 163, 168 y 172. Requisitos del caso pendientes | Premisa en Lean y JS. Seis comparaciones aritméticas con Catala | 335 casos. Se muestran ambos escenarios con lectura ausente, futura o contradictoria | Pendiente | Solo investigación |

Los 2.221 teoremas del entorno importado por la raíz pasaron el control de dependencias. Se mantienen las 740 declaraciones ajenas al conjunto de teoremas fuera de esa política. Las seis pruebas declaradas del anexo se controlaron por separado. Se reprodujeron las 16 filas de las cuatro tablas numeradas del manuscrito. Los recuentos no estiman exactitud jurídica ni son muestras independientes.

La prueba de interfaz en Edge sin red generó 28 informes de las siete preguntas. Se volvieron a calcular sus hallazgos y se rechazaron cinco resultados modificados deliberadamente. Se comprobó la exportación de julio con el cliente en otra ejecución. El cliente contrasta los hechos aportados y sus consecuencias computables. No autentica los hechos, las explicaciones libres ni la identidad del emisor.

En el revisor de desarrollo se repitieron los tres formatos ficticios y el [extracto real](../../../web/ejemplos-pdf/caso-mmdh.md). Se comprobó el cambio de $60.000 a $65.000 y el descuadre resultante de $5.000. En el extracto coincidieron cuatro partidas y el líquido de $353.257 con el cálculo del empleador. Ambos documentos pertenecen al mismo expediente. Esta prueba no es una evaluación con archivos inéditos.

## Puertas de publicación

| Entrega | Evidencia disponible | Pendiente y decisión |
| --- | --- | --- |
| Biblioteca y ejemplos | Compilación local limpia, manifiesto, licencia del proyecto, localizadores, código y límites documentados | Revisión independiente de distribución y autorización del titular. Conservar local |
| Artículo | Manuscrito inglés, resumen en español en el anexo, resultados reproducidos y límites | Persona técnica independiente, autoría, afiliación y aprobación. No enviar |
| Comparación Catala | Tres programas, 13 pruebas internas y 36 comparaciones de cálculo | No se ha probado equivalencia general ni medido la revisión por profesionales. Conservar como experimento |
| Preguntas | Registro de supuestos, pruebas y retiro ensayado | Falta resolución jurídica y técnica por pregunta. No habilitar respuestas para casos reales |
| Documentos | Cotejo de desarrollo, advertencias y exclusión de los ZIP | Faltan [expedientes reservados, privacidad y comprensión](../v3/estudio-prospectivo.md). No distribuir este flujo |

El piloto de 20 casos continúa congelado en `fc3dbd9` y corresponde al producto `4a9736a`. Se verificaron los lotes y se reprodujeron internamente las hipótesis originales. El programa de cierre exige las matrices de las dos especialidades y las huellas de sus respuestas antes de leer las predicciones. Se probaron cuatro controles con simulaciones, incluido un cierre conjunto ficticio que rechaza áreas repetidas, huella incorrecta, predicciones modificadas y sobrescritura. Ver [instrucciones para coordinación](../v3/ejecucion.md). No se recibieron evaluaciones externas ni se usaron datos de participantes. La referencia humana para esa versión no valida automáticamente el anexo.

**Para reanudar la decisión de salida** se necesitan revisores independientes, el acta de reproducción y los dictámenes. Quien coordine debe mantener la separación entre el grupo técnico y los lectores ciegos. El expediente técnico y los ZIP de métodos no deben acompañar los lotes ciegos. La autorización para compartir archivos sigue siendo una decisión independiente del cumplimiento técnico.

# Registro de ejecución local de la edición 0.3

12 de diciembre de 2026 · Windows · Implementación del núcleo y las interfaces en `3aead2c`. Este registro distingue la verificación interna de la [reproducción por un tercero](acta-tecnica.md). No hay dictámenes, participantes ni resultados de evaluación externa. Tampoco se ejecutó una publicación remota.

## Archivos comprobados

Los ZIP se generan en `output/edicion-0.3`. El PDF se genera en `output/pdf`. Las huellas corresponden a los bytes de esta ejecución local. El manifiesto del interior de cada ZIP identifica sus entradas. El recuento de archivos excluye el propio manifiesto de sumas.

| Artefacto | Contenido | SHA-256 |
| --- | --- | --- |
| laboratorio.zip | 12 archivos, siete ejercicios ficticios | `791d4f47e98f821009c0badcf46de4874d0590623f4c0ddf0306e21a20f0442e` |
| metodos.zip | 206 archivos, fuentes, código, artículo y pruebas | `ddeb351b430b19f148938b89c080bac7ebfd53ea18d4257c82d077517d9b7d96` |
| chilean-law-in-lean-0.3.pdf | Seis páginas, versión en inglés, pendiente de aprobación | `3b561a9204934aee7a81b509945d0ae1acdfcd8ec7d0b50b18a3a32a4a902c26` |

Usar la 0.3 para los ejercicios de plazos. La 0.2 aceptaba un ingreso del día 10 pese a una constancia que negaba ingresos hasta el 11 si el plazo vencía el 13. La 0.3 exige revisar el conflicto. También evita que un registro futuro incompleto afecte el corte y limita las fechas de vías inciertas. Ver [guía y límites por pregunta](README.md). El paquete de demostración excluye la importación de PDF.

## Pruebas completadas

Se usaron Lean 4.14.0, Python 3.11.4, Node 22.14, Catala 1.3.2, Playwright 1.58 con Edge y ReportLab 4.4.9 para la composición. Desde la raíz y con Catala disponible según la guía se puede repetir el control.

```powershell
python -X utf8 scripts/edicion.py --reconstruir
python -X utf8 scripts/verificar_producto.py --completo
python -X utf8 scripts/test_estudio.py --channel msedge
python -X utf8 scripts/test_edicion.py
python -X utf8 scripts/test_cerrar_piloto.py
```

| Revisión interna | Resultado observado |
| --- | --- |
| Reconstrucción desde el archivo de métodos | Compilación y reproducción de las 16 filas de las cuatro tablas numeradas. El PDF regenerado localmente conservó su huella. |
| Alcance de Lean | 159 archivos de biblioteca. La auditoría sobre el entorno importado cubrió 158 módulos incluida la raíz y 88.924 declaraciones. Los 2.221 teoremas cumplieron la política de dependencias, que admite `Quot.sound`, `propext` y `Classical.choice`. Solo aparecieron los dos primeros. Hubo 740 declaraciones ajenas a la clase de teoremas fuera de esa política. No se extiende la conclusión a todo el compilador. |
| Registro y pruebas negativas | Siete fichas, 28 nombres de declaraciones comprobados, 27 ejemplos. Se detectaron las seis mutaciones ensayadas. |
| Evidencia y cálculo | 461 pares de plazos, otros 790 pares de evidencia, 335 expedientes de premisa judicial y 100 combinaciones de partidas con signo. Se contrastaron Lean y JavaScript. |
| Catala | 13 pruebas internas y coincidencia de los tres motores en 30 ejemplos tributarios y seis laborales. No se demostró equivalencia general. |
| Regresión | 110 de 110 casos y 29 de 29 precondiciones abiertas. Se ejecutaron 1.000 comparaciones diferenciales, 57 escenarios de CLI, 83 casos laborales y seis rechazos. Pasaron 31 pruebas de JavaScript y 18 de MCP. |
| Interfaz y distribución | Se recorrieron las siete preguntas sin conexión en vista ancha y estrecha. Se probó el retiro de ADM-59 conservando LAB-177, la detección de cambios y el empaquetado reproducible. Una copia descargada con anterioridad debe sustituirse manualmente. |
| Revisor PDF de desarrollo | Tres formatos con importes ficticios y el [extracto público anonimizado](../../../web/ejemplos-pdf/caso-mmdh.md). Cuatro partidas coincidieron por un total de $353.257 en el extracto. Los documentos proceden del mismo expediente. Esa coincidencia no acredita suficiencia jurídica ni independencia. Se probó la corrección de importes y la exportación sin texto libre. |
| Piloto congelado | El control privado de integridad de v1 pasó sin modificar el estudio. Las tres pruebas de cierre usaron datos simulados. No se puntuaron respuestas de personas. |

Los resultados dependen de las versiones y de las hipótesis declaradas. El cotejo de texto visible en [tres pasajes de Ley Chile](../../preguntas/lecturas-bcn.json) sirve para detectar cambios en esas lecturas. Sigue pendiente verificar versiones operativas, excepciones e interpretación por fecha y vía.

## Coordinación privada del piloto original

Las herramientas de esta sección quedan en el repositorio de trabajo, fuera de los ZIP de la edición. Se mantiene el [protocolo de v1](../v1/protocolo.md) con sus materiales fijados en `fc3dbd9` y el producto evaluado en `4a9736a`. Las conclusiones que lleguen sobre ese lote deberán identificarse con la versión evaluada. No trasladar automáticamente resultados a la 0.3.

1. Se generaron con `scripts/preparar_coordinacion.py` cuatro borradores de invitación sin enviar en `output/coordinacion/borradores`. Las plazas L01, L02, A01, A02 y T01 siguen sin asignar. La coordinación verifica independencia, autorización y consentimiento y conserva la correspondencia de identidad y código fuera del repositorio. Se requieren dos lectores por especialidad y arbitraje independiente cuando corresponda. La reproducción técnica requiere otra persona.
2. Se ejecutó `scripts/resguardo_estudio.ps1` y su opción `-Verificar` con PowerShell moderno. La copia local protegida mediante DPAPI conserva dos JSON y dos paquetes ciegos. Se verificaron las cuatro huellas tras descifrar en memoria. La recuperación depende de la misma cuenta y equipo. El registro de asignaciones está separado y no contiene identidades. Esta protección no cubre los originales ni constituye una copia independiente ante pérdida del equipo.
3. Antes de fijar la referencia humana, cada lector autorizado recibe únicamente el material ciego de su área. Mantener separados el artículo, ejemplos, programas, hipótesis y respuestas de otras personas. Seguir el protocolo y conservar las respuestas originales, con sus huellas. No incorporar esos archivos a Git.
4. Crear una matriz por área. En la copia adjudicada, completar en cada fila `referencia` con una categoría admitida o `sin consenso`, `fundamento` y `revisor` con código alfanumérico de 3 a 12 caracteres. Para desacuerdos o cambios de referencia, usar un código distinto de ambos lectores y documentar `arbitrajeIndependiente` como verdadero. Confirmar a nivel de matriz `independenciaComprobada`, `lecturasCiegas`, `fundamentosRevisados` y `consentimientoComprobado` únicamente tras comprobarlos. El programa valida la estructura y conserva el par original. No autentica a las personas.

Ejemplo para el par laboral. Sustituir las rutas por ubicaciones privadas y repetir para el área administrativa.

```powershell
python -X utf8 docs/investigacion/v1/contraste.py --comparar ruta/L01-final.json ruta/L02-final.json --salida ruta/laboral-pendiente.json
python -X utf8 scripts/cerrar_piloto.py --lecturas ruta/L01-final.json ruta/L02-final.json --matriz ruta/laboral-adjudicada.json
```

El segundo comando entrega la huella sin abrir las predicciones. Registrar ambas huellas y la fecha fuera del repositorio. A partir de la edición 0.3.1, el programa exige las dos áreas en la fase de contraste. Solo cuando se hayan cerrado ambas y la coordinación haya autorizado el contraste, crear un informe conjunto. El destino debe ser nuevo. Resguardar los resultados.

```powershell
python -X utf8 scripts/cerrar_piloto.py --lecturas ruta/L01-final.json ruta/L02-final.json --matriz ruta/laboral-adjudicada.json --cierre HUELLA_LABORAL --otras-lecturas ruta/A01-final.json ruta/A02-final.json --otra-matriz ruta/administrativa-adjudicada.json --otro-cierre HUELLA_ADMINISTRATIVA --salida ruta/informe-privado-nuevo.json
```

La comprobación de archivos no asegura que el cierre haya sido ciego. La coordinación custodia los originales, comprueba la independencia y deja constancia fechada de las dos huellas antes de cualquier revelación. Los informes por área quedan en el campo `areas` del informe conjunto.

El informe distingue filtros manuales, desacuerdos y denominadores por campo. Revisar además importes, signos, motivos, dependencias y explicaciones. Una discrepancia puede deberse al supuesto jurídico, al ingreso de hechos o al cálculo. Los 87 campos de 20 casos no constituyen 87 observaciones independientes.

## Decisión de salida

Se conserva la edición para investigación local. Faltan reproducción independiente, control jurídico de las preguntas, revisión de derechos de distribución, autoría y aprobación. Para el uso público con documentos se añaden la [evaluación prospectiva](estudio-prospectivo.md), la revisión de privacidad y las pruebas de comprensión. La autorización para difundir o enviar materiales es una decisión separada.

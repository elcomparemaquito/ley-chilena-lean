# Registro técnico local · 12 de diciembre de 2026

**Decisión de la edición 0.2.** Entregar a revisión una demostración de investigación con ejemplos ficticios y su archivo de métodos. El revisor de PDF reales continúa como prototipo local. Cualquier publicación, firma y evaluación externa permanece pendiente. Ejecución asistida por Codex en el equipo de desarrollo.

## Identidad de las salidas

| Archivo | SHA-256 de la ejecución local |
| --- | --- |
| laboratorio.zip | `4d3c0e9202a4ed8b8067a11dc2ccc921784b7fa138b80b4a59f2edb576ed42c4` |
| metodos.zip | `76720d311c0f1ee4e27412df971baad48c2b9699479bf362ffba9883c3a3f4ec` |
| chilean-law-in-lean-0.2.pdf | `6d8aaa22a2277f6f0fc717b99f111468f1de40732907af603ef085e3c6d2056e` |

El directorio local output/edicion contiene los ZIP y su registro de huellas. El artículo está en output/pdf. Los SHA-256 de este documento identifican los bytes evaluados. No son firmas de aprobación. Se usó Windows, Lean 4.14.0, Python 3.11.4, Node 22.14.0, Catala 1.3.2, Playwright 1.58.0 con Edge y ReportLab 4.4.9 para maquetar. El entorno de GitHub Actions queda sin ejecutar. El núcleo corresponde al commit 071d178. El estudio anterior permanece en fc3dbd9.

## Ensayos y alcance

| Ensayo | Resultado |
| --- | --- |
| Reconstrucción de metodos.zip | Construcción desde una carpeta vacía y verificador de investigación completo en el equipo de desarrollo. Sin intervención externa. |
| Compilación Lake y auditoría de dependencias | 318 tareas de construcción. 2.192 declaraciones de teorema, ninguna fuera de la política. Otras 701 declaraciones fuera de esa política. |
| CL-1 | 922 ejecuciones, 461 pares, 41 controles de resultado explícito antes de duplicar y 420 variaciones de calendario. La entrada futura no altera el informe. |
| Importes | 100 combinaciones sobre diferencias firmadas. Se verificó el caso de compensación en Edge. |
| Catala, Lean y JS | 13 pruebas internas de Catala. Paridad en los 30 ejemplos de escala y seis de indemnizaciones. Cotejo adicional con la tabla ordinaria del SII. |
| Regresión previa | 1.000 vectores diferenciales, 57 casos CLI de plazos, 83 escenarios y seis rechazos en la vista laboral original, 110 casos del banco de regresión y 29 precondiciones abiertas. |
| Comprobaciones adversas | Cinco mutaciones detectadas. La auditoría de 17 reglas superó la verificación de patrones y huellas locales. |
| PDF de desarrollo | Tres plantillas y un expediente público recortado. Cuatro partidas del caso real y líquido de $353.257. Dos documentos con origen común. Sin inferencia de exactitud en expedientes inéditos. |
| Laboratorio extraído | Seis preguntas en Edge sin red, informes descargados y control de desborde a 360 px. Retiro de ADM-59 con continuidad de LAB-177. |
| Distribución | Dos empaquetados por orden inverso produjeron bytes idénticos. Se verificaron las 11 y 195 entradas de los inventarios internos. El PDF regenerado a partir del archivo de métodos produjo la misma huella. |

El primer intento de auditoría después de separar los módulos falló por una referencia a la antigua ubicación de exige_ambos. Se modificó el control para comprobar también la importación y la dependencia del módulo común. La descarga directa de BCN devolvió HTTP 401. Permanecen las lagunas documentadas en [la guía](README.md). La validación de una ruta jurídica no puede inferirse de la coincidencia entre motores.

La prueba local con las hipótesis privadas reprodujo la versión congelada sin modificarla ni incluirla en la distribución. La [ficha de reproducción](acta-tecnica.md) queda en blanco para otra persona. Los paquetes de validación jurídica se custodian aparte.

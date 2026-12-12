# Artículos y fuentes LaTeX

La serie recoge **tres versiones de un manuscrito en inglés y un informe técnico en español**. Son documentos de investigación del proyecto. No han pasado por revisión por pares ni por validación jurídica independiente. La autoría individual y las afiliaciones siguen pendientes de confirmación.

| Lectura | PDF | LaTeX | Texto de referencia |
|---|---|---|---|
| 0.4 · Historias compatibles, pruebas de mutación y lectura de documentos | [4 páginas](historias-04.pdf) | [Fuente](historias-04.tex) | [Informe](../docs/investigacion/v4/informe.md) |
| 0.3 · What can a legal file establish? Corrección de conflictos y evaluación separada del recargo | [6 páginas](evidence-03.pdf) | [Fuente](evidence-03.tex) | [Manuscrito](../docs/investigacion/v3/paper.md) |
| 0.2 · Primera comparación ejecutada con Catala. Versión histórica con una limitación conocida en los conflictos temporales | [6 páginas](evidence-02.pdf) | [Fuente](evidence-02.tex) | [Manuscrito](../docs/investigacion/v2/paper.md) |
| 0.1 · Diseño inicial del estudio de evidencia parcial | [9 páginas](evidence-01.pdf) | [Fuente](evidence-01.tex) | [Manuscrito congelado](../docs/investigacion/v1/paper.md) |

Para los plazos, comienza por la 0.3 y su [anexo 0.3.1 sobre notificación](../docs/investigacion/v3_1/README.md). El informe 0.4 añade un teorema y nuevos experimentos. Las cifras pertenecen a la versión que las midió. Las ediciones históricas citan sus propios scripts y archivos de métodos. El [paquete 0.4](https://github.com/elcomparemaquito/chilean-law-in-lean/releases/tag/research-0.4.0) tiene una guía de reproducción propia.

## Compilación

Cada fuente es editable. Comparte [la hoja de estilo](chileanlaw.sty), con tipografías TeX Gyre Pagella y Heros, marcadores PDF, tablas y referencias enlazadas. La maquetación se realizó con Tectonic 0.17.0 y el catálogo 33. El primer uso puede requerir conexión para instalar paquetes. Desde esta carpeta se puede compilar un artículo o los cuatro.

```sh
tectonic historias-04.tex
tectonic evidence-03.tex
tectonic evidence-02.tex
tectonic evidence-01.tex
```

La edición tipográfica identifica los borradores históricos y añade enlaces a las fuentes. El informe 0.4 desarrolla en notación matemática la tabla de historias, presenta el ejemplo en pesos como cuadro y distingue los alcances de las pruebas. Los textos originales permanecen en el árbol de investigación. No se han agregado nombres de autores, afiliaciones, DOI ni créditos de revistas.

## Cómo citar

Para identificar el material, indica el título, la versión, la fecha del documento y la [edición del repositorio](https://github.com/elcomparemaquito/chilean-law-in-lean/tree/research-0.4.0). El [registro de ejecución](../docs/investigacion/v4/ejecucion.md) permite identificar los artefactos por su suma SHA-256.

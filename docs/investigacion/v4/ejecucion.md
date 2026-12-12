# Registro de entrega 0.4

12 de diciembre de 2026 · Verificación interna en Windows · Sin publicación remota

[Guía de uso y reproducción](README.md) · [Informe](informe.md) · [Resultados](resultados.json)

## Edición pública

El [lanzamiento de investigación](https://github.com/elcomparemaquito/chilean-law-in-lean/releases/tag/research-0.4.0) y el [taller](https://elcomparemaquito.github.io/chilean-law-in-lean/) corresponden a la difusión educativa. Los resultados y el ZIP del taller se conservan byte por byte. El ZIP de métodos se reempaquetó para ejecutar Playwright sobre Ubuntu 24.04 y exponer Lake a los pasos de Windows en GitHub Actions. El único archivo de trabajo que cambió en ese ZIP fue `.github/workflows/v04.yml`, además de su suma de verificación. La reproducción del lanzamiento genera `metodos.zip` de 13.949.023 bytes con SHA-256 `e2028d5efd14140a28776e1b9c76726bdba1bdaa2cde5495d5b585d42340564b`.

## Archivos de referencia de la corrida local en 16c228b

| Archivo | Bytes | SHA-256 |
|---|---:|---|
| `laboratorio.zip` | 2.008.224 | `64f446ec5da38c6570932c52b89e882ef058a66aed62826a1e0ad95a9f64b0ed` |
| `metodos.zip` | 13.948.703 | `6b34b477ff079c5695cc30293d2fc708574d73ccca0b6e44ed2eff3f86f128e1` |
| `resultados.json` | 81.517 | `025d153562e00002c32f048dfa9d7a00243bf02187c1f47a8268ad5a2617fd34` |

Las huellas corresponden a los bytes distribuidos, con finales de línea LF en los archivos de texto propios. Los ZIP se reconstruyen con `python -X utf8 scripts/v04/empacar.py` desde la raíz. El parámetro `--comparar` exige, además, que coincida el resultado de una ejecución completa local. Cada ZIP contiene un inventario SHA-256. Estas huellas permiten detectar diferencias. No constituyen una firma ni una evaluación externa.

## Comprobaciones ejecutadas

- Python 3.11.4, Node.js 22.14.0, Lean 4.14.0, Catala 1.3.2 y Edge mediante Playwright 1.58.0. Verificación breve y completa local. Se repitió el experimento completo desde una extracción sin compilaciones previas ni historial Git, usando las mismas herramientas instaladas. El JSON coincidió byte por byte.
- Tras completar la interfaz y la documentación, se comprobó que las entradas del experimento conservaban sus huellas y que los dos ZIP reconstruidos desde el código distribuido eran idénticos a los originales. La interfaz se verificó por separado en la entrega final.
- Lectura del PDF ficticio, descarga, corrección y recálculo. Control de red, enlaces y anchos de 360 y 1.330 píxeles. Los siete ejercicios incorporados conservan la versión 0.3.1. Se contrastaron 28 exportaciones y se detectaron cinco informes alterados deliberadamente.
- El banco de pruebas mantiene una regresión de importes tomados de un caso público previo. El expediente y los PDF de desarrollo se excluyen de ambos ZIP. El estudio inicial permanece congelado. No se incorporaron dictámenes, respuestas de participantes ni expedientes privados.

## Distribución

Para uso educativo se comparte el ZIP del taller completo. Para iniciar un repositorio independiente se descomprime el ZIP de métodos, preservando la licencia, avisos de terceros, fuentes y pruebas. El flujo incluido ejecuta comprobaciones y no publica artefactos. No se ha ejecutado en GitHub Actions. El repositorio de desarrollo conserva sus flujos anteriores de publicación de la edición 0.3.1. Esta verificación local no habilita la distribución de un servicio de asesoría con documentos reales.

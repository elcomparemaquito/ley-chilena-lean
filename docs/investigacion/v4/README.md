# Ley chilena en Lean 4 · Edición abierta 0.4

¿Puede coincidir el líquido de un finiquito aunque haya dos diferencias? Prueba el ejemplo con montos inventados. La edición incluye siete ejercicios sobre evidencia, plazos, consumo, tributos y trabajo, además de un banco de pruebas para investigar cómo se aplican las reglas.

## Para usar el taller

1. Descomprime todo el ZIP. Abre `web/abierto/index.html` con el navegador. En el ZIP pequeño basta con abrir `index.html`. Funciona sin conexión y sin instalar programas.
2. Ambos líquidos dan $230.000. Cambia el descuento propuesto a $30.000 y observa qué pasa con el neto calculado.
3. Pulsa **Leer PDF ficticio**. El navegador genera y procesa una segunda propuesta. Abre **Ver líneas extraídas** y descarga el ejemplo si quieres cotejarlo. En este caso el respaldo confirma $353.257. Corrige el importe separado por un espacio y observa cómo vuelve el total.
4. En **Explorar los siete casos**, modifica una fecha de corte para ver cómo cambia la evidencia disponible.

El taller es educativo y utiliza JavaScript. Usa datos inventados. Evita ingresar documentos o información personal. El banco de 1.000 PDF se ejecuta por separado con archivos generados. Falta evaluación técnica y jurídica independiente. El programa no establece si debes firmar.

## Para revisar o reutilizar el código

El proyecto combina demostraciones en Lean 4, cálculos en Catala y modelos explícitos de la evidencia. Los experimentos temporales contrastan Lean y JavaScript con una enumeración escrita en Python. La comparación con Catala se limita a cálculos tributarios y laborales.

- Lee el método en `docs/investigacion/v4/informe.md`, la prueba en `Historias.lean` y la evidencia en `resultados.json` dentro de la misma carpeta.
- Para la prueba breve usa Lean 4.14.0 con elan, Python 3.11 y Node.js 22. Para la completa instala también Catala 1.3.2 en el PATH o usa `--catala RUTA`. En Windows puedes preparar una copia local con `./scripts/catala_local.ps1` desde PowerShell.
- Desde la raíz del código ejecuta la primera línea para la prueba breve. Las demás reproducen la serie completa y comprueban la distribución.

```sh
python -X utf8 scripts/v04/verificar.py
python -m pip install -r scripts/v04/requirements.txt
python -m playwright install chromium
python -X utf8 scripts/v04/verificar.py --completo
python -X utf8 scripts/v04/empacar.py --comparar
python -X utf8 scripts/v04/test_demo.py --zip output/edicion-0.4/laboratorio.zip --informes
```

En Windows puedes omitir la instalación de Chromium si agregas `--channel msedge` a la verificación completa y a la prueba del taller. La referencia se generó en Edge. Para generar los ZIP desde las huellas de la edición, sin repetir el experimento, ejecuta `python -X utf8 scripts/v04/empacar.py`. Los ZIP y sus sumas de verificación quedan en `output/edicion-0.4/`. Ningún comando de este flujo publica archivos.

Para contrastar un informe JSON descargado desde uno de los siete ejercicios del **ZIP del taller**, compila con `lake build leychilena` y ejecuta `python -X utf8 scripts/reproducir_informe.py ruta/informe.json`. La verificación contrasta el cálculo y los metadatos de la edición. El origen del relato y la autenticidad de los antecedentes quedan fuera.

## Cómo contribuir

- Si un resultado te sorprende, crea un **Contraejemplo ficticio**. Indica versión, pasos, salida obtenida y salida esperada. Usa siempre fechas y montos inventados. No adjuntes imágenes, PDF, informes privados, nombres ni RUT.
- Para cuestionar una premisa indica la fuente pública, el artículo, la fecha y un ejemplo que distinga las dos lecturas. Para una corrección de código, añade una prueba que falle antes del cambio. Las huellas fijan el experimento original. Una revisión posterior debe identificar los nuevos resultados por separado.
- El flujo de GitHub Actions comprueba la versión breve en las solicitudes de cambio. La ejecución completa se inicia manualmente. No despliega servicios.

## Alcance del paquete y licencias

El ZIP de métodos contiene una selección reproducible del proyecto. Incluye la biblioteca Lean, el lector y sus dependencias, el taller y los materiales de este experimento. Excluye historial Git, expedientes, estudios privados y archivos PDF. El índice de fuentes se limita a los identificadores y huellas necesarios para el laboratorio 0.3.1 incluido.

Código propio bajo MIT, ver `LICENSE`. Las dependencias del lector tienen sus propios avisos y licencias en `web/vendor/finiquitos/`. Las versiones y la construcción se documentan en `scripts/pdf-vendor/`. Las citas de fuentes se ofrecen para identificar la interpretación estudiada. Conservar las atribuciones al redistribuir.

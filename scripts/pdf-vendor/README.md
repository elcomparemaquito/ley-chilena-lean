# Motores locales para la importación de PDF

El revisor carga PDF.js al abrir un documento. Si se requiere reconocimiento de texto, carga Tesseract y los datos de español. Los archivos distribuidos en `web/vendor/finiquitos/` permiten procesar el documento al abrir el HTML por doble clic o desde un servidor estático.

Para reconstruirlos, ejecuta desde la raíz del repositorio:

```sh
npm ci --prefix scripts/pdf-vendor
node scripts/pdf-vendor/build.mjs
```

Las versiones exactas están en `package-lock.json`. Los avisos de licencia acompañan a los motores distribuidos. Para actualizar los dos PDF públicos incluidos en el modo demostración desde disco, regenera también su copia codificada con `python scripts/preparar_demo_finiquito.py`.

La prueba de interfaz utiliza los PDF físicos mediante el selector de archivos y admite un navegador instalado:

```sh
python -m pip install playwright==1.58.0
python -m playwright install chromium
python scripts/test_importacion_finiquito.py
```

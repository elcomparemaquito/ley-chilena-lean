"use strict";

const LectorPDF = (() => {
  const carpeta = new URL("../vendor/finiquitos/", document.currentScript.src);
  const cargas = new Map();

  function cargar(archivo) {
    if (!cargas.has(archivo)) {
      cargas.set(archivo, new Promise((resolve, reject) => {
        const script = document.createElement("script");
        script.src = new URL(archivo, carpeta).href;
        script.onload = resolve;
        script.onerror = () => {
          cargas.delete(archivo);
          reject(new Error("No se pudo cargar el lector local. Conserva la carpeta vendor junto al revisor."));
        };
        document.head.append(script);
      }));
    }
    return cargas.get(archivo);
  }

  function agruparLineas(items, vista) {
    const tokens = items.filter(i => i.str?.trim()).map(i => {
      const t = PdfFiniquito.Util.transform(vista.transform, i.transform);
      return { texto: i.str.trim(), x: t[4], y: t[5], altura: Math.hypot(t[2], t[3]) || 10 };
    }).sort((a, b) => a.y - b.y || a.x - b.x);
    const renglones = [];
    for (const token of tokens) {
      const ultimo = renglones.at(-1);
      if (ultimo && Math.abs(ultimo.y - token.y) <= Math.max(1.5, Math.min(ultimo.altura, token.altura) * .38)) {
        ultimo.tokens.push(token);
      } else {
        renglones.push({ y: token.y, altura: token.altura, tokens: [token] });
      }
    }
    return renglones.map(r => r.tokens.sort((a, b) => a.x - b.x).map(t => t.texto).join(" "));
  }

  async function crearOCR() {
    await cargar("ocr.js");
    const url = URL.createObjectURL(new Blob([FiniquitoOCR.worker], { type: "text/javascript" }));
    try {
      // Tesseract añade "/spa.traineddata.gz" al langPath. El fragmento mantiene
      // ese nombre fuera del contenido de la URL de datos que lee el worker.
      const langPath = "data:application/gzip;base64," + FiniquitoOCR.idioma + "#";
      return await new Promise((resolve, reject) => {
        Tesseract.createWorker("spa", 1, {
          workerPath: url, workerBlobURL: false, cacheMethod: "none", langPath,
          errorHandler: error => reject(new Error("No se pudo iniciar el OCR local: " + error)),
        }).then(resolve, reject);
      });
    } finally {
      URL.revokeObjectURL(url);
    }
  }

  async function leer(archivo, { forzarOCR = false, progreso = () => {} } = {}) {
    if (archivo.size > 40 * 1024 * 1024) throw new Error("Este PDF excede los 40 MB. Selecciona un extracto con las páginas del finiquito.");
    await cargar("pdf.js");
    let tarea, ocr;
    try {
      tarea = PdfFiniquito.getDocument({
        data: new Uint8Array(await archivo.arrayBuffer()),
        useWorkerFetch: false, useWasm: false, isEvalSupported: false, useSystemFonts: true,
      });
      const pdf = await tarea.promise;
      if (pdf.numPages > 60) throw new Error("Selecciona hasta 60 páginas de un solo finiquito por lectura.");
      const paginas = [], escaneadas = [];
      for (let n = 1; n <= pdf.numPages; n++) {
        progreso(`Leyendo página ${n} de ${pdf.numPages}…`);
        const p = await pdf.getPage(n);
        const vista = p.getViewport({ scale: 1 });
        const contenido = await p.getTextContent();
        const items = contenido.items.slice();
        // Los importes de un formulario editable pueden existir sólo en la anotación.
        for (const a of await p.getAnnotations({ intent: "display" })) {
          if (a.subtype !== "Widget" || a.fieldType !== "Tx" || !a.fieldValue || !a.rect) continue;
          const [x, y, derecha, arriba] = a.rect;
          if (!items.some(i => i.str?.trim() === String(a.fieldValue).trim() &&
              i.transform[4] >= x - 2 && i.transform[4] <= derecha + 2 && i.transform[5] >= y - 2 && i.transform[5] <= arriba + 2)) {
            items.push({ str: String(a.fieldValue), transform: [10, 0, 0, 10, x, y + (arriba - y) * .25] });
          }
        }
        let lineas = agruparLineas(items, vista);
        if (forzarOCR || lineas.join(" ").length < 25 || !lineas.some(l => /\d{2}/.test(l))) {
          progreso(`Reconociendo texto en español · página ${n} de ${pdf.numPages}…`);
          ocr ??= await crearOCR();
          const escala = Math.min(3, 2600 / Math.max(vista.width, vista.height));
          const imagen = p.getViewport({ scale: escala });
          const canvas = document.createElement("canvas");
          canvas.width = Math.ceil(imagen.width);
          canvas.height = Math.ceil(imagen.height);
          try {
            await p.render({ canvasContext: canvas.getContext("2d"), viewport: imagen }).promise;
            const res = await ocr.recognize(canvas);
            lineas = res.data.text.split(/\r?\n/).map(l => l.trim()).filter(Boolean);
          } finally {
            canvas.width = canvas.height = 0;
          }
          escaneadas.push(n);
        }
        paginas.push(lineas);
        p.cleanup();
      }
      return { paginas, escaneadas };
    } catch (error) {
      if (error.name === "PasswordException") throw new Error("El PDF está protegido por contraseña. Abre una copia desbloqueada para revisarlo.");
      throw error;
    } finally {
      try {
        if (ocr) await ocr.terminate();
      } finally {
        if (tarea) await tarea.destroy();
      }
    }
  }
  return { leer };
})();

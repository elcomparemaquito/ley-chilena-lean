// Rebuild the two locally loaded browser bundles. No document is sent to a service.
import { build } from "esbuild";
import { mkdir, readFile, writeFile, copyFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";
import path from "node:path";

const here = path.dirname(fileURLToPath(import.meta.url));
const modules = path.join(here, "node_modules");
const out = path.resolve(here, "../../web/vendor/finiquitos");
await mkdir(out, { recursive: true });
const read = (name) => readFile(path.join(modules, name), "utf8");
const jsString = (text) => JSON.stringify(text.replace(/\/\/[#@] sourceMappingURL=.*$/gm, ""));

await build({
  absWorkingDir: here,
  // PDF.js can run its message handler on the main thread. This avoids module
  // workers and origin-dependent dynamic imports when opened from local disk.
  stdin: { contents: 'import "pdfjs-dist/legacy/build/pdf.worker.mjs"; export * from "pdfjs-dist/legacy/build/pdf.mjs";', resolveDir: here },
  bundle: true, format: "iife", globalName: "PdfFiniquito", platform: "browser",
  minify: true, legalComments: "inline", target: "es2022",
  outfile: path.join(out, "pdf.js"),
});

const core = await read("tesseract.js-core/tesseract-core-lstm.wasm.js");
const ocrWorker = await read("tesseract.js/dist/worker.min.js");
const spa = await readFile(path.join(modules, "@tesseract.js-data/spa/4.0.0_best_int/spa.traineddata.gz"));
// Both worker and WASM are self-contained so the app also works via file://.
const ocr = [
  (await read("tesseract.js/dist/tesseract.min.js")).replace(/\/\/[#@] sourceMappingURL=.*$/gm, ""),
  "globalThis.FiniquitoOCR = { worker: " + jsString(core + "\n;" + ocrWorker) + ", idioma: " + JSON.stringify(spa.toString("base64")) + " };",
];
await writeFile(path.join(out, "ocr.js"), ocr.join("\n"), "utf8");
const licencias = [
  ["pdfjs-dist/LICENSE", "PDFjs-LICENSE.txt"],
  ["tesseract.js/LICENSE.md", "Tesseract-LICENSE.txt"],
  ["tesseract.js-core/LICENSE", "Tesseract-core-LICENSE.txt"],
  ["tesseract.js/dist/worker.min.js.LICENSE.txt", "Tesseract-worker-NOTICES.txt"],
  ["tesseract.js/dist/tesseract.min.js.LICENSE.txt", "Tesseract-NOTICES.txt"],
];
for (const [src, dest] of licencias) await copyFile(path.join(modules, src), path.join(out, dest));
await writeFile(path.join(out, "Fuentes.txt"), [
  "PDF.js — Mozilla y colaboradores. https://github.com/mozilla/pdf.js",
  "Tesseract.js y Tesseract.js-core — https://github.com/naptha/tesseract.js",
  "Datos OCR en español: spa.traineddata, variante 4.0.0_best_int.",
  "Distribución del modelo: https://github.com/naptha/tessdata",
  "Licencia del modelo: Apache 2.0 (texto completo en Tesseract-core-LICENSE.txt).",
  "https://github.com/naptha/tessdata/blob/gh-pages/LICENSE",
  "Versiones de los paquetes y sus integridades: scripts/pdf-vendor/package-lock.json.",
].join("\n") + "\n", "utf8");

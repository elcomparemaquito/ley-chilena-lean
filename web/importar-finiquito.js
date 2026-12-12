"use strict";

const ImportarFiniquito = (() => {
  const id = s => document.getElementById(s);
  const crear = (tag, texto = "") => Object.assign(document.createElement(tag), { textContent: texto });

  function iniciar(aplicar) {
    let filas = [];
    let documento;
    let urlOriginal;
    let cargaEjemplo;
    const controles = ["pdf-archivo", "pdf-columna", "pdf-leer", "pdf-real", "pdf-real-respaldo", "pdf-ocr"];
    const { conceptos, pesos } = RevisorFiniquito;
    const opciones = [
      ["revisar", "Elegir destino"], ["ignorar", "Excluir · base, subtotal u otra línea"],
      ["liquido", "Líquido declarado del documento"],
      ...conceptos.map(c => [c.id, c.nombre]), ["nuevo-haber", "Otro haber con este nombre"], ["nuevo-descuento", "Otro descuento con este nombre"],
    ];

    function limpiarBorrador() {
      if (urlOriginal) URL.revokeObjectURL(urlOriginal);
      urlOriginal = null;
      documento = null;
      filas = [];
      id("pdf-validacion").textContent = "";
      id("pdf-original").removeAttribute("href");
      id("pdf-lineas").replaceChildren();
      id("pdf-texto").replaceChildren();
      id("pdf-borrador").hidden = true;
    }

    function nuevaFila(fila) {
      const bloque = crear("div");
      bloque.className = "pdf-fila";
      const original = crear("small", fila.pagina ? `Pág. ${fila.pagina} · ${fila.texto}` : "Línea agregada durante la revisión");
      const nombre = crear("input");
      nombre.className = "pdf-concepto";
      nombre.value = fila.nombre;
      const monto = crear("input");
      monto.className = "pdf-monto";
      monto.inputMode = "numeric";
      monto.value = fila.monto ?? "";
      const destino = crear("select");
      destino.className = "pdf-destino";
      for (const [valor, titulo] of opciones) destino.add(new Option(titulo, valor));
      destino.value = fila.destino || (["haber", "descuento"].includes(fila.tipo) ? "nuevo-" + fila.tipo : fila.tipo);
      bloque.append(original);
      for (const [etiqueta, el] of [["Concepto leído", nombre], ["Importe · CLP", monto], ["Aplicar como", destino]]) {
        const label = crear("label", etiqueta);
        label.append(el);
        bloque.append(label);
      }
      filas.push({ fila, nombre, monto, destino });
      id("pdf-lineas").append(bloque);
      return nombre;
    }

    async function archivoEjemplo(nombre) {
      if (location.protocol === "file:") {
        // Misma secuencia de bytes que el PDF descargable, también con doble clic.
        cargaEjemplo ??= new Promise((resolve, reject) => {
          const script = crear("script");
          script.src = "./ejemplos-pdf/caso-local.js";
          script.onload = resolve;
          script.onerror = () => { cargaEjemplo = null; reject(new Error("No se encontró el archivo de ejemplo.")); };
          document.head.append(script);
        });
        await cargaEjemplo;
        const bytes = Uint8Array.from(atob(CasoFiniquitoLocal[nombre]), c => c.charCodeAt(0));
        return new File([bytes], nombre, { type: "application/pdf" });
      }
      const res = await fetch("./ejemplos-pdf/" + nombre);
      if (!res.ok) throw new Error("No se pudo abrir el PDF del caso público.");
      return new File([await res.blob()], nombre, { type: "application/pdf" });
    }

    async function leer(ejemplo) {
      const columna = ejemplo || id("pdf-columna").value;
      id("pdf-columna").value = columna;
      const seleccionado = id("pdf-archivo").files[0];
      if (!ejemplo && !seleccionado) {
        id("pdf-estado").textContent = "Selecciona un PDF antes de iniciar la lectura.";
        return;
      }
      limpiarBorrador();
      controles.forEach(c => id(c).disabled = true);
      id("pdf-estado").textContent = "Abriendo PDF en este equipo…";
      try {
        const archivo = ejemplo ? await archivoEjemplo(columna === "propuesta" ? "finiquito-real-mmdh.pdf" : "calculo-real-mmdh.pdf") : seleccionado;
        const lectura = await LectorPDF.leer(archivo, {
          forzarOCR: id("pdf-ocr").checked,
          progreso: mensaje => id("pdf-estado").textContent = mensaje,
        });
        const extraido = ExtractorFiniquito.extraer(lectura.paginas);
        documento = { nombre: archivo.name, columna, ejemplo: Boolean(ejemplo), ocr: lectura.escaneadas };
        id("pdf-origen").value = ejemplo ? "1" : "";
        id("pdf-origen").disabled = Boolean(ejemplo);
        urlOriginal = URL.createObjectURL(archivo);
        id("pdf-original").href = urlOriginal;
        id("pdf-nombre").textContent = `Revisar ${columna} · ${archivo.name}`;
        id("pdf-avisos").textContent = extraido.avisos.join(" ");
        extraido.filas.forEach(nuevaFila);
        lectura.paginas.forEach((lineas, i) => {
          id("pdf-texto").append(crear("h4", `Página ${i + 1}`), crear("pre", lineas.join("\n")));
        });
        id("pdf-efecto").textContent = columna === "propuesta"
          ? "Aplicar reemplaza la propuesta actual. Se sumarán las líneas asignadas al mismo concepto dentro del PDF."
          : "Aplicar reemplaza los respaldos de los conceptos asignados y conserva los demás. Se sumarán las líneas asignadas al mismo concepto dentro del PDF. Comprueba que corresponden al mismo caso.";
        id("conservar-wrap").hidden = columna !== "propuesta";
        id("pdf-conservar").checked = false;
        id("pdf-completa").checked = false;
        id("pdf-borrador").hidden = false;
        id("pdf-estado").textContent = `${extraido.filas.length} líneas sugeridas. ${lectura.escaneadas.length ? "OCR local en páginas " + lectura.escaneadas.join(", ") : "Lectura de texto digital"}. Revisa los importes contra el original.`;
      } catch (error) {
        limpiarBorrador();
        id("pdf-estado").textContent = "No se pudo leer el PDF. " + error.message;
      } finally {
        controles.forEach(c => id(c).disabled = false);
      }
    }

    id("pdf-aplicar").addEventListener("click", () => {
      if (!documento) return;
      try {
        const datos = [];
        for (const { fila, nombre, monto, destino } of filas) {
          const clave = destino.value;
          if (clave === "ignorar") continue;
          if (clave === "revisar") { destino.focus(); throw new Error("Asigna un destino a cada línea pendiente o elige excluirla."); }
          const valor = pesos(monto.value, nombre.value || "importe");
          if (valor === null) { monto.focus(); throw new Error("Completa el monto o excluye la línea."); }
          if (!nombre.value.trim()) { nombre.focus(); throw new Error("Escribe el concepto de la línea."); }
          datos.push({ clave, monto: valor, nombre: nombre.value.trim(), pagina: fila.pagina, original: fila.texto, leido: fila.monto });
        }
        if (!datos.length) throw new Error("Incluye por lo menos una partida o el líquido del documento.");
        if (datos.filter(d => d.clave === "liquido").length > 1) throw new Error("Elige una sola línea como líquido declarado.");
        const grupo = id("pdf-origen");
        if (!grupo.validity.valid || (grupo.value && !/^[1-9]\d{0,3}$/.test(grupo.value))) {
          grupo.focus();
          throw new Error("Usa un grupo de origen entero entre 1 y 9999 o deja el campo vacío.");
        }
        documento.origen = grupo.value ? Number(grupo.value) : null;
        aplicar(documento, datos, id("pdf-conservar").checked, id("pdf-completa").checked);
        const { columna, nombre, ejemplo } = documento;
        limpiarBorrador();
        id("pdf-estado").textContent = `${nombre} aplicado como ${columna}. Consulta el resultado de la revisión.`;
        id("pdf-ver-resultado").hidden = false;
        if (columna === "propuesta") id("pdf-real-respaldo").hidden = !ejemplo;
      } catch (error) {
        id("pdf-estado").textContent = error.message;
        id("pdf-validacion").textContent = error.message;
      }
    });
    id("pdf-agregar").addEventListener("click", () => nuevaFila({ nombre: "", texto: "", tipo: "revisar" }).focus());
    id("pdf-descartar").addEventListener("click", () => { limpiarBorrador(); id("pdf-estado").textContent = "Lectura descartada."; });
    for (const selector of ["pdf-columna", "pdf-archivo", "pdf-ocr"]) {
      id(selector).addEventListener("change", () => { limpiarBorrador(); id("pdf-estado").textContent = ""; });
    }
    id("pdf-lineas").addEventListener("input", () => id("pdf-validacion").textContent = "");
    id("pdf-leer").addEventListener("click", () => leer());
    id("pdf-real").addEventListener("click", () => leer("propuesta"));
    id("pdf-real-respaldo").addEventListener("click", () => leer("respaldo"));
  }
  return { iniciar };
})();

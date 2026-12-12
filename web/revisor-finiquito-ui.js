"use strict";

(() => {
  const { conceptos, revisar, estimarFeriadoFijo, pesos } = RevisorFiniquito;
  const byId = (id) => document.getElementById(id);
  const moneda = new Intl.NumberFormat("es-CL", { style: "currency", currency: "CLP", maximumFractionDigits: 0 });
  const clp = (monto) => moneda.format(monto);
  const crear = (tag, texto = "") => Object.assign(document.createElement(tag), { textContent: texto });
  const filas = new Map();
  const listas = new Map();
  let secuencia = 0;
  let ejemploActivo = false;
  let archivoPropuesta = "";
  let controlLiquido = null;
  let fuenteLiquido = null;
  let folio = 0;
  let informe = null;

  function relacion(a,b) {
    if (!a || !b) return "sinPar";
    if (!a.origen || !b.origen) return "desconocido";
    return a.origen===b.origen ? "compartido" : "gruposDistintos";
  }

  // Lista cerrada. Ningún texto del PDF, nombre de archivo ni etiqueta libre pasa al informe.
  function traza(fuente, actual, original) {
    if (!fuente) return null;
    const lineas=fuente.lineas.map(l=>({
      pagina:l.pagina, metodo:l.metodo, aplicado:l.aplicado, corregido:l.corregido,
      ...(original ? {leido:l.leido} : {})
    }));
    return {fuente:fuente.id,origen:fuente.origen,aplicado:fuente.monto,
      edicionPosterior:actual!==fuente.monto,lineas};
  }

  function construirInforme(filasVisibles, revision, completa, liquido) {
    const original=byId("incluir-lectura").checked;
    const partidas=revision.resultados.flatMap((r,i)=>{
      const f=filasVisibles[i], {propuesta,respaldo}=f.fuentes;
      if (!propuesta && !respaldo && r.ofertado===null && r.referencia===null) return [];
      return [{concepto:f.ancla.slice("partida-".length),tipo:r.tipo,estado:r.estado,
        oferta:r.ofertado,referencia:r.referencia,diferencia:r.diferencia,
        origen:relacion(propuesta,respaldo),propuesta:traza(propuesta,r.ofertado,original),
        respaldo:traza(respaldo,r.referencia,original)}];
    });
    return {formato:"CL-1",pregunta:"LAB-AMT",motor:"JavaScript",version:"0.3",
      validacionJuridica:"pendiente",unidad:"CLP",transcripcionCompleta:completa,
      lecturaOriginal:original,partidas,neto:revision.neto,descuadre:revision.descuadre,
      liquidoDeclarado:liquido,liquidoRespaldo:controlLiquido?.monto??null,
      origenLiquidos:relacion(fuenteLiquido,controlLiquido),
      fuenteLiquido:traza(fuenteLiquido,liquido,original),
      fuenteRespaldo:traza(controlLiquido,controlLiquido?.monto,original)};
  }
  const orientaciones = {
    "": "Ten a mano la carta de término, las fechas del contrato, las liquidaciones y el saldo de vacaciones.",
    renuncia: "Comprueba los días trabajados y las vacaciones pendientes aunque el subtotal de indemnizaciones sea cero. Revisa aparte cualquier pago pactado.",
    mutuo: "Contrasta las sumas pactadas con el acuerdo, y revisa por separado las remuneraciones devengadas y el saldo de vacaciones.",
    art161: "Revisa la fecha del aviso, los años de servicio, la remuneración base y el eventual descuento AFC. Para un recargo, pide el fundamento y el documento que lo reconoce.",
    plazo: "Contrasta la fecha pactada y las renovaciones con la causal indicada. Revisa remuneraciones y vacaciones pendientes.",
    obra: "Comprueba la fecha del contrato y el término efectivo de la obra. Registra por separado la indemnización por tiempo servido cuando corresponda.",
    otra: "Anota la causal que se discute y pide su fundamento. Coteja igualmente los pagos y descuentos respaldados.",
  };

  function entrada(nombre, columna) {
    const input = crear("input");
    input.type = "text";
    input.inputMode = "numeric";
    input.autocomplete = "off";
    input.setAttribute("aria-label", `${columna} · ${nombre}`);
    return input;
  }

  function agregarFila({ id, tipo, nombre, ayuda = "" }, editable = false) {
    const fila = crear("div");
    fila.className = "partida";
    fila.id = "partida-" + id;
    const concepto = crear("div");
    concepto.className = "concepto";
    let nombreInput;
    if (editable) {
      nombreInput = crear("input");
      nombreInput.type = "text";
      nombreInput.placeholder = "Nombre del concepto";
      nombreInput.setAttribute("aria-label", "Nombre del concepto adicional");
      concepto.append(nombreInput);
      const quitar = crear("button", "Quitar fila");
      quitar.type = "button";
      quitar.className = "quitar";
      quitar.addEventListener("click", () => {
        fila.remove();
        filas.delete(id);
        actualizar();
      });
      concepto.append(quitar);
    } else {
      concepto.append(crear("strong", nombre), crear("small", ayuda));
    }
    const propuesta = entrada(nombre, "Propuesta");
    const respaldo = entrada(nombre, "Respaldo");
    const estado = crear("span", "Pendiente");
    estado.className = "estado";
    fila.append(concepto);
    for (const [etiqueta, input] of [["Propuesta", propuesta], ["Respaldo", respaldo]]) {
      const label = crear("label");
      const texto = crear("span", etiqueta);
      texto.className = "movil";
      label.append(texto, input);
      fila.append(label);
    }
    fila.append(estado);
    listas.get(tipo).append(fila);
    filas.set(id, { nombre, nombreInput, tipo, propuesta, respaldo, estado, nodo: fila, ancla: fila.id, fuentes: {} });
    if (editable) nombreInput.focus();
  }

  function crearGrupo(tipo, titulo, accion) {
    const grupo = crear("div");
    grupo.className = "grupo";
    grupo.append(crear("h3", titulo));
    const encabezado = crear("div");
    encabezado.className = "columnas";
    ["Concepto y antecedente", "Propuesta · CLP", "Respaldo · CLP", "Revisión"].forEach(t => encabezado.append(crear("span", t)));
    grupo.append(encabezado);
    const lista = crear("div");
    listas.set(tipo, lista);
    grupo.append(lista);
    conceptos.filter(c => c.tipo === tipo).forEach(c => agregarFila(c));
    const agregar = crear("button", accion);
    agregar.type = "button";
    agregar.addEventListener("click", () => {
      agregarFila({ id: "extra-" + (++secuencia), nombre: tipo === "haber" ? "Haber adicional" : "Descuento adicional", tipo }, true);
      byId("completa").checked = false;
      actualizar();
    });
    grupo.append(agregar);
    byId("partidas").append(grupo);
  }

  function mensajeFila({ estado, diferencia, ofertado, referencia }) {
    if (estado === "sinTranscribir") return "Falta transcribir";
    if (estado === "sinRespaldo") return ofertado === null ? "No figura · revisar si aplica" : "Falta respaldo";
    if (estado === "ausenteConCero") return "No figura · $0 en respaldo";
    if (estado === "coincide") return "Coincide";
    const efecto = diferencia < 0 ? "menos" : "más";
    return `${estado === "omitido" ? "No figura" : "Diferencia"} · ${clp(Math.abs(diferencia))} ${efecto} en el líquido`;
  }

  function actualizar() {
    informe=null;
    byId("guardar-cotejo").disabled=true;
    const completa = byId("completa").checked;
    const declarada = byId("liquido").value;
    const presentes = [...filas.values()];
    const partidas = presentes.map(f => ({
      nombre: f.nombreInput?.value.trim() || f.nombre, tipo: f.tipo,
      propuesta: f.propuesta.value, respaldo: f.respaldo.value,
    }));
    byId("orientacion").textContent = orientaciones[byId("causal").value];
    try {
      if (presentes.some(f => f.nombreInput && !f.nombreInput.value.trim() && (f.propuesta.value || f.respaldo.value || completa))) {
        throw new Error("Dale un nombre al concepto adicional o quita la fila.");
      }
      const revision = revisar({ partidas, transcripcionCompleta: completa, liquidoDeclarado: declarada });
      revision.resultados.forEach((r, i) => {
        presentes[i].estado.textContent = mensajeFila(r);
        presentes[i].estado.dataset.estado = r.estado;
      });
      const hayMontos = completa || revision.resultados.some(r => r.ofertado !== null);
      byId("total-haberes").textContent = hayMontos ? clp(revision.haberes) : "—";
      byId("total-descuentos").textContent = hayMontos ? clp(revision.descuentos) : "—";
      byId("total-neto").textContent = hayMontos ? clp(revision.neto) : "—";
      let texto = "Completa la transcripción para contrastar el líquido.";
      if (completa) {
        if (revision.descuadre === null) texto = "Falta el líquido declarado en la propuesta para comprobar la suma.";
        else if (revision.descuadre === 0) texto = "El líquido declarado cuadra con las partidas transcritas.";
        else texto = `La suma de las partidas es ${clp(Math.abs(revision.descuadre))} ${revision.descuadre > 0 ? "mayor" : "menor"} que el líquido declarado.`;
      }
      byId("cuadratura").textContent = texto;
      const liquido = pesos(declarada, "líquido");
      byId("cotejo-liquido").textContent = controlLiquido ? [
        `Líquido en el respaldo «${controlLiquido.archivo}»: ${clp(controlLiquido.monto)}.`,
        liquido === null ? "Falta el líquido de la propuesta." : liquido === controlLiquido.monto ? "Coincide con el líquido declarado." :
          `Diferencia con el líquido declarado: ${clp(Math.abs(liquido - controlLiquido.monto))}.`,
      ].join(" ") : "";
      informe=construirInforme(presentes, revision, completa, liquido);
      byId("guardar-cotejo").disabled=!informe.partidas.length && liquido===null && !controlLiquido;
      const relaciones=[informe.origenLiquidos,...informe.partidas.map(p=>p.origen)];
      const advertencia=byId("aviso-origen");
      advertencia.hidden=relaciones.every(r=>r==="sinPar");
      advertencia.textContent=relaciones.includes("compartido")
        ? "Hay documentos con origen compartido. Que sus cifras coincidan no aporta corroboración independiente."
        : relaciones.includes("desconocido") ? "Hay documentos sin grupo de origen. Verifica si derivan del mismo cálculo."
        : "Se declararon grupos de origen distintos. Comprueba si los respaldos son independientes.";
      const resumenPDF = byId("comparacion-pdf");
      resumenPDF.replaceChildren();
      const visibles = presentes.filter(f => f.fuentes.propuesta || f.fuentes.respaldo);
      if (visibles.length) {
        resumenPDF.append(crear("h3", "Partidas cotejadas con documentos"));
        if (archivoPropuesta) resumenPDF.append(crear("small", "Propuesta: " + archivoPropuesta));
        const respaldos = [...new Set(visibles.map(f => f.fuentes.respaldo?.archivo).filter(Boolean))];
        if (respaldos.length) resumenPDF.append(crear("small", "Respaldos: " + respaldos.join(", ")));
        const tabla = crear("table");
        const cabecera = tabla.createTHead().insertRow();
        for (const t of ["Concepto", "Propuesta", "Respaldo", "Resultado"]) cabecera.append(crear("th", t));
        const cuerpo = tabla.createTBody();
        revision.resultados.forEach((r, i) => {
          const f = presentes[i];
          if (!f.fuentes.propuesta && !f.fuentes.respaldo) return;
          const tr = cuerpo.insertRow();
          tr.insertCell().textContent = r.nombre;
          for (const [lado, valor] of [["propuesta", r.ofertado], ["respaldo", r.referencia]]) {
            const celda = tr.insertCell();
            celda.append(valor === null ? "Pendiente" : clp(valor));
            if (f.fuentes[lado]) {
              const fuente = f.fuentes[lado];
              const procedencia = crear("details");
              procedencia.append(crear("summary", valor === fuente.monto ? "Ver origen" : "Editado · ver origen"), crear("small", fuente.detalle));
              celda.append(procedencia);
            }
          }
          tr.insertCell().textContent = mensajeFila(r);
        });
        resumenPDF.append(tabla);
      }
      const diferencias = revision.resultados.filter(r => r.diferencia !== null && r.diferencia !== 0);
      const pendientes = revision.resultados.filter(r => r.diferencia === null);
      byId("hallazgos").textContent = `Partidas con diferencia: ${diferencias.length}. Pendientes de transcripción o respaldo: ${pendientes.length}.`;
      const detalle = byId("detalle-hallazgos");
      detalle.replaceChildren();
      revision.resultados.forEach((r, i) => {
        if (!(r.diferencia || (r.estado === "sinRespaldo" && r.ofertado > 0))) return;
        const inciso = crear("li");
        const enlace = crear("a", r.nombre);
        enlace.href = "#" + presentes[i].ancla;
        inciso.append(enlace, " — " + mensajeFila(r));
        detalle.append(inciso);
      });
      byId("error").hidden = true;
      byId("resultado").hidden = false;
    } catch (error) {
      presentes.forEach(f => { f.estado.textContent = "Por revisar"; delete f.estado.dataset.estado; });
      byId("resultado").hidden = true;
      byId("error").textContent = error.message;
      byId("error").hidden = false;
    }
  }

  function cargarEjemplo(tipo) {
    if (!["renuncia", "despido"].includes(tipo)) return;
    ejemploActivo = true;
    const renuncia = tipo === "renuncia";
    byId("causal").value = renuncia ? "renuncia" : "art161";
    const montos = renuncia
      ? { sueldo: [180000, 180000], feriado: [60000, 75000], otrosDescuentos: [20000, 20000] }
      : { sueldo: [300000, 300000], aviso: [900000, 900000], anios: [1800000, 1800000], feriado: [135000, 135000], afc: [80000, null] };
    for (const [id, f] of filas) {
      const [propuesta, respaldo] = montos[id] ?? [null, 0];
      f.propuesta.value = propuesta ?? "";
      f.respaldo.value = respaldo ?? "";
    }
    byId("liquido").value = renuncia ? 220000 : 3055000;
    byId("completa").checked = true;
    byId("aviso-ejemplo").hidden = false;
    byId("aviso-ejemplo").textContent = renuncia
      ? "Ejemplo ficticio de renuncia. El líquido cuadra, pero el respaldo de vacaciones supera en $15.000 lo ofrecido."
      : "Ejemplo ficticio por necesidades de la empresa. El líquido cuadra y queda pendiente el respaldo del descuento AFC.";
  }

  crearGrupo("haber", "Haberes", "Agregar haber");
  crearGrupo("descuento", "Descuentos", "Agregar descuento");
  function aplicarDocumento(doc, datos, conservar, completa) {
    const normalizar = s => s.trim().toLocaleLowerCase("es-CL").normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/\s+/g, " ");
    const grupos = new Map();
    const id=++folio;
    const lectura=d=>({
      pagina:d.pagina??null,metodo:!d.pagina?"manual":doc.ocr.includes(d.pagina)?"ocr":"texto",
      aplicado:d.monto,leido:d.leido??null,corregido:d.leido!=null && d.leido!==d.monto
    });
    const fuente=(monto,lineas)=>({id,origen:doc.origen,monto,lineas,archivo:doc.nombre});
    byId("incluir-lectura").checked=false;
    const total = datos.find(d => d.clave === "liquido");
    for (const d of datos.filter(d => d.clave !== "liquido")) {
      const extra = d.clave.startsWith("nuevo-");
      const tipo = extra ? d.clave.slice(6) : filas.get(d.clave).tipo;
      const clave = extra ? d.clave + "|" + normalizar(d.nombre) : d.clave;
      if (!grupos.has(clave)) grupos.set(clave, { extra, tipo, id: d.clave, nombre: d.nombre, monto: 0, notas: [], lineas: [] });
      const g = grupos.get(clave);
      g.monto += d.monto;
      g.lineas.push(lectura(d));
      if (!Number.isSafeInteger(g.monto)) throw new Error("La suma de una partida excede el rango admitido.");
      const ubicacion = d.pagina ? `Pág. ${d.pagina}: ${d.original}` : "Línea manual";
      const ajuste = d.leido === d.monto ? "" : ` · monto confirmado: ${clp(d.monto)}`;
      g.notas.push(`${ubicacion} → ${d.nombre}${ajuste}`);
    }
    if (doc.columna === "propuesta") {
      for (const [key, f] of filas) {
        f.propuesta.value = "";
        delete f.fuentes.propuesta;
        if (!conservar) { f.respaldo.value = ""; delete f.fuentes.respaldo; }
        if (f.nombreInput && !f.respaldo.value) { f.nodo.remove(); filas.delete(key); }
      }
      if (!conservar) controlLiquido = null;
      fuenteLiquido=total ? fuente(total.monto,[lectura(total)]) : null;
      byId("liquido").value = total?.monto ?? "";
      byId("completa").checked = completa;
      byId("causal").value = "";
      byId("aviso-ejemplo").hidden = true;
      byId("base-feriado").value = byId("dias-feriado").value = byId("detalle-feriado").textContent = "";
      ejemploActivo = false;
      archivoPropuesta = doc.nombre;
      document.getElementById("form-177").reset();
    } else if (total) {
      controlLiquido = fuente(total.monto,[lectura(total)]);
    }
    for (const g of grupos.values()) {
      let f = filas.get(g.id);
      if (g.extra) {
        f = [...filas.values()].find(posible => posible.nombreInput && posible.tipo === g.tipo && normalizar(posible.nombreInput.value) === normalizar(g.nombre));
        if (!f) {
          const key = "extra-" + (++secuencia);
          agregarFila({ id: key, nombre: g.nombre, tipo: g.tipo }, true);
          f = filas.get(key);
          f.nombreInput.value = g.nombre;
        }
      }
      f[doc.columna].value = g.monto;
      f.fuentes[doc.columna] = { ...fuente(g.monto,g.lineas), detalle: "F"+id+" · "+doc.nombre + " · " + g.notas.join(" + ") };
    }
    actualizar();
  }
  ImportarFiniquito.iniciar(aplicarDocumento);
  cargarEjemplo(new URLSearchParams(location.search).get("ejemplo"));
  actualizar();
  function marcarEdicion() {
    if (ejemploActivo) byId("aviso-ejemplo").textContent = "Trabajando sobre una copia del ejemplo ficticio.";
  }
  document.addEventListener("input", (e) => {
    if (e.target.closest("#importacion")) return;
    marcarEdicion();
    if (e.target === filas.get("feriado").respaldo || e.target === byId("base-feriado") || e.target === byId("dias-feriado")) {
      byId("detalle-feriado").textContent = "";
    }
    actualizar();
  });
  byId("usar-feriado").addEventListener("click", () => {
    const base = byId("base-feriado").value;
    const dias = byId("dias-feriado").value;
    try {
      const estimado = estimarFeriadoFijo(base, dias);
      filas.get("feriado").respaldo.value = estimado;
      byId("detalle-feriado").textContent = `Respaldo aplicado: ${clp(pesos(base, "base"))} ÷ 30 × ${dias} días = ${clp(estimado)}.`;
      marcarEdicion();
      actualizar();
    } catch (error) {
      byId("detalle-feriado").textContent = error.message;
    }
  });
  byId("guardar-cotejo").addEventListener("click", () => {
    actualizar();
    if (!informe || byId("guardar-cotejo").disabled) return;
    const url=URL.createObjectURL(new Blob([JSON.stringify(informe,null,2)],{type:"application/json"}));
    const a=crear("a");
    a.href=url;
    a.download="cotejo-local.json";
    a.click();
    setTimeout(()=>URL.revokeObjectURL(url),2000);
    byId("incluir-lectura").checked=false;
  });
  byId("imprimir").addEventListener("click", () => window.print());
})();

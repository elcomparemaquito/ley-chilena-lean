"use strict";

// El lector de PDF entrega líneas en orden visual. Se conserva cada línea original
// para que la persona confirme la lectura, aun cuando la clasificación sea incierta.
const ExtractorFiniquito = (() => {
  const reglas = [
    ["afc", "descuento", /\b(?:afc|seguro de cesantia)\b/],
    ["aviso", "haber", /\b(?:aviso (?:sustitutivo |sustitutorio )?previo|mes de aviso|desahucio)\b/],
    ["anios", "haber", /\b(?:indemniz\w*|ind\.)\s+(?:legal\s+)?(?:por\s+)?anos?\b/],
    ["feriado", "haber", /\b(?:feriado|vacacion(?:es)?)\b/],
    ["obra", "haber", /\b(?:indemniz\w*|termino)\b.{0,40}\b(?:obra|faena)\b/],
    ["recargo", "haber", /\brecargo\b/],
    ["otraIndemnizacion", "haber", /\bindemniz\w*\s+(?:(?:voluntaria|pactada|convencional|adicional|contractual)\b|a todo evento)/],
    ["horasExtra", "haber", /\bhoras?\s+extra(?:ordinarias?)?\b/],
    ["comisiones", "haber", /\bcomision(?:es)?\b/],
    ["bonos", "haber", /\b(?:bono(?:s)?|gratificacion(?:es)?)\b/],
    ["sueldo", "haber", /\b(?:remuneracion(?:es)?|sueldo(?:s)?|dias trabajados)\b/],
    ["impuesto", "descuento", /\bimpuesto\b/],
    ["cotizaciones", "descuento", /\b(?:cotizacion(?:es)?|afp|fonasa|isapre)\b/],
    ["otrosDescuentos", "descuento", /\b(?:descuento(?:s)?|anticipo(?:s)?|retencion(?:es)?|prestamo(?:s)?)\b/],
  ];
  const normalizar = s => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
  const prefijoLista = /^\s*(?:[a-z]\)|\d{1,2}\s*(?:[.)]\s*-?|-))\s*/i;
  const importeSolo = /^\s*[=:\-($]*\s*(?:CLP\s*)?\$?\s*\d[\d.,]*\s*(?:pesos)?[).\-\s]*$/i;
  const unidadNoMonetaria = /^\s*(?:%|d[ií]as?\b|mes(?:es)?\b|a[nñ]os?\b|horas?\b)/i;

  function importes(linea) {
    const encontrados = [];
    // Leer el token entero antes de validarlo impide aceptar como CLP la parte
    // entera de una UF, un RUT, una fecha o un monto decimal dañado por el OCR.
    const numeros = /(?:(?:CLP\s*\$?|\$)\s*[−-]?\s*)?\d+(?:[.,]\d+)*/gi;
    for (const m of linea.matchAll(numeros)) {
      const inicio = m.index;
      const fin = inicio + m[0].length;
      const moneda = /\$|CLP/i.test(m[0]);
      if (!moneda && (/[\d\p{L}/-]$/u.test(linea.slice(0, inicio)) ||
          /^[\p{L}\d/]|^-[\dkK]/u.test(linea.slice(fin)))) continue;
      const numero = m[0].replace(/^(?:CLP\s*)?\$?\s*[−-]?\s*/i, "");
      if (!moneda && unidadNoMonetaria.test(linea.slice(fin))) continue;
      // Los valores en una columna CLP pueden venir sin el signo de pesos.
      // Un dígito aislado también puede ser la numeración de una cláusula.
      if (!moneda && !numero.includes(".") && numero.length < 3 &&
          !(numero === "0" && /^[\s.)-]*$/.test(linea.slice(fin)))) continue;
      if (!moneda && !numero.includes(".") && !/^[\s.)-]*$/.test(linea.slice(fin))) continue;
      const entero = /^(?:\d+|\d{1,3}(?:\.\d{3})+)(?:,0{1,2})?$/.test(numero) &&
        !/^[\p{L}\d]/u.test(linea.slice(fin));
      const valor = entero ? Number(numero.split(",")[0].replaceAll(".", "")) : NaN;
      encontrados.push({ inicio, fin, moneda, negativo: /[−-]/.test(m[0]), monto: Number.isSafeInteger(valor) ? valor : null });
    }
    return encontrados;
  }

  function clasificar(etiqueta, contexto) {
    const s = normalizar(etiqueta).replace(prefijoLista, "").trim();
    const sinCargo = /\b(?:base (?:de |del |para )?(?:calculo|indemniz|remuner)|remuneracion (?:base|mensual)|sueldo base|valor (?:del? |por )?dia|valor (?:de la )?uf|ultima remuneracion)\b/;
    const subtotal = /\bsub[ -]?total\b|\btotal\s+(?:de\s+)?(?:haberes|descuentos|indemnizaciones|imponible|tributable|no imponible|bruto|remuneraciones)\b/;
    const liquido = /\b(?:liquido(?:\s+(?:total|final|a (?:pagar|recibir)))?|total (?:final|a (?:pagar|recibir)|(?:del? )?finiquito)|(?:monto|suma) total (?:a pagar|del finiquito))\b/;
    if (subtotal.test(s)) return { tipo: "ignorar" };
    if (liquido.test(s) || /^(?:el )?monto de\b.{0,70}\bes pagado\b/.test(s) ||
        /segun la liquidacion que se senala a continuacion|\bbanco\b.{0,75}\bla suma de\b/.test(s)) return { tipo: "liquido" };
    if (/^total\s*[:=|.\-$\d\s]*$/.test(s)) return { tipo: "revisar" };
    if (sinCargo.test(s) && !/\b(?:pendiente|adeudad[oa]|impag[oa])s?\b/.test(s)) return { tipo: "ignorar" };
    if (/^(?:(?:n[°º.]?|numero|cantidad)\s*(?:de\s*)?)?dias\s+(?:de\s+)?(?:feriado|vacaci)/.test(s)) return { tipo: "ignorar" };
    const regla = reglas.find(([, , patron]) => patron.test(s));
    if (contexto === "base" && !/\b(?:indemniz\w*|pagar|pendiente|descuento)\b/.test(s)) return { tipo: "ignorar" };
    if (!regla) return { tipo: "revisar" };
    const [destino, tipo] = regla;
    if ((contexto === "descuento" || /^descuento\b/.test(s)) && tipo === "haber") return { tipo: "revisar" };
    return { tipo, destino };
  }

  function nuevoContexto(linea, actual) {
    const s = normalizar(linea).replace(/^\s*\d+[.):-]?\s*/, "").trim().replace(/[:.]$/, "");
    if (/^(?:detalle (?:de |del? )?)?base (?:de |para el )?calculo$/.test(s)) return "base";
    if (/\bfecha (?:de )?ingreso\b/.test(s) && /\b(?:remuneracion|sueldo) base\b/.test(s)) return "base";
    if (/^(?:sub)?total (?:de )?haberes\b/.test(s)) return null;
    if (/^(?:detalle de |total )?descuentos(?: legales| voluntarios)?$/.test(s)) return "descuento";
    if (/^(?:detalle de |pago de )?(?:haberes|indemnizaciones|remuneraciones|beneficios|partidas|liquidacion)(?: imponibles| no imponibles)?$/.test(s)) return "haber";
    return actual;
  }

  function interpretar(linea, pagina, contexto) {
    const tokens = importes(linea);
    const n = normalizar(linea);
    // PDF.js puede unir dos columnas con un espacio. No juntar los grupos ni
    // escoger el último como si fuese el monto. Un resultado tras '=' es aparte.
    const igual = linea.lastIndexOf("=");
    const expresion = igual >= 0 && tokens.some(t => t.inicio > igual) ? linea.slice(igual + 1) : linea;
    const separado = /\d\s+\d/u.test(expresion);
    if (separado && clasificar(linea, contexto).tipo !== "ignorar" &&
        (reglas.some(([, , patron]) => patron.test(n)) || /\b(?:total|liquido)\b|\$|\bclp\b/i.test(n))) {
      const nombre = linea.split(/\d[\d.,]*\s+\d/u)[0].replace(prefijoLista, "").replace(/[\s:=$]+$/, "");
      return { pagina, texto: linea, nombre: nombre || "Importe por identificar",
        tipo: "revisar", monto: null, motivo: "gruposNumericos" };
    }
    if (!tokens.length) {
      if (/\$/.test(linea) && reglas.some(([, , patron]) => patron.test(n))) {
        return { pagina, texto: linea, nombre: linea.replace(prefijoLista, "").split("$")[0].trim(), monto: null, tipo: "revisar" };
      }
      return null;
    }
    if (/^(?:fecha|pagina|decreto|resolucion|articulo)\b/.test(n) && !tokens.some(t => t.moneda)) return null;
    if (/\b(?:rut|r\.u\.t\.|cedula|cuenta corriente|cuenta bancaria|telefono)\b/.test(n) &&
        !tokens.some(t => t.moneda)) return null;
    const clasificacion = clasificar(linea, contexto);
    const ultimo = tokens[tokens.length - 1];
    // Una expresión "días × valor unitario = total" tiene un resultado explícito.
    const resultadoExplicito = /=\s*$/.test(linea.slice(0, ultimo.inicio));
    const elegido = tokens.length === 1 || resultadoExplicito ? ultimo : null;
    if (clasificacion.tipo === "revisar" && !tokens.some(t => t.moneda) &&
        !/[A-Za-zÁÉÍÓÚÑáéíóúñ]/.test(linea.slice(0, tokens[0].inicio))) return null;
    let nombre = linea.slice(0, tokens[0].inicio).replace(prefijoLista, "").replace(/[\s:=|($–-]+$/, "").trim();
    nombre = nombre || "Importe por identificar";
    const fila = { pagina, texto: linea, nombre, monto: elegido?.monto ?? null, ...clasificacion };
    const signoNegativo = elegido && (elegido.negativo || /[−-]\s*$/.test(linea.slice(0, elegido.inicio)) ||
      /\(\s*$/.test(linea.slice(0, elegido.inicio)) && /^\s*\)/.test(linea.slice(elegido.fin)));
    if (fila.tipo !== "ignorar" && (fila.monto === null || /\b(?:UF|UTM|UTA|USD|EUR|US\$)(?:\b|\s)/i.test(linea) ||
        (signoNegativo && fila.tipo !== "descuento"))) {
      fila.tipo = "revisar";
      fila.monto = null;
      delete fila.destino;
    }
    return fila;
  }

  function extraer(paginas) {
    const filas = [];
    const avisos = [];
    const vistos = new Set();
    paginas.forEach((lineas, indice) => {
      const limpias = lineas.map(s => s.replace(/\u00a0/g, " ").trim()).filter(Boolean);
      let contexto = null;
      for (let i = 0; i < limpias.length; i++) {
        let linea = limpias[i];
        const inicio = i;
        contexto = nuevoContexto(linea, contexto);
        // En planillas angostas el monto queda a la altura de «Indemnización» y
        // el nombre de esa misma celda continúa debajo (p. ej. «Años de / Servicio»).
        const tituloIndem = /^(indemnizaci[oó]n)\s*[:=]?\s*(.*)$/i.exec(linea);
        if (tituloIndem) {
          const montoEnFila = importeSolo.test(tituloIndem[2]);
          const montoSiguiente = !tituloIndem[2] && importeSolo.test(limpias[i + 1] ?? "");
          if (montoEnFila || montoSiguiente) {
            const indiceMonto = montoEnFila ? i : i + 1;
            const fragmentos = [];
            let j = indiceMonto + 1;
            const esFragmento = /^(?:(?:vacaciones|feriado|pendientes?|proporcional|anual|anos?|de|servicios?|sustitutiva|aviso|previo|mes|voluntaria|pactada|exenta|afecta)\s*)+$/;
            while (j < limpias.length && esFragmento.test(normalizar(limpias[j])) &&
                   !importeSolo.test(limpias[j + 1] ?? "")) {
              fragmentos.push(limpias[j++]);
            }
            if (fragmentos.length) {
              const importe = montoEnFila ? tituloIndem[2] : limpias[indiceMonto];
              linea = [tituloIndem[1], ...fragmentos, importe].join(" ");
              i = j - 1;
            }
          }
        }
        const siguiente = limpias[i + 1] ?? "";
        const montoSeparado = /\d\s+\d/u.test(siguiente) && importeSolo.test(siguiente.replace(/(\d)\s+(?=\d)/gu, "$1"));
        if ((importeSolo.test(siguiente) || montoSeparado) && !importes(linea).length &&
            clasificar(linea, contexto).tipo !== "revisar") {
          linea += " " + limpias[++i];
        }
        const fila = interpretar(linea, indice + 1, contexto);
        if (!fila) continue;
        if (fila.motivo === "gruposNumericos") {
          avisos.push(`Página ${indice + 1}: hay cifras separadas por espacios. Comprueba si son miles o columnas distintas y transcribe el importe.`);
        }
        if (i !== inicio) fila.texto = limpias.slice(inicio, i + 1).join(" · ");
        if (["haber", "descuento"].includes(fila.tipo)) {
          const llave = normalizar(linea).replace(/\s+/g, " ");
          if (vistos.has(llave)) {
            fila.tipo = "revisar";
            delete fila.destino;
            avisos.push(`Página ${indice + 1}: hay una línea repetida. Comprueba si corresponde a otro pago.`);
          }
          vistos.add(llave);
        }
        filas.push(fila);
      }
    });
    // La propuesta tiene un solo líquido. Nunca acumular los totales de páginas.
    const liquidos = filas.filter(f => f.tipo === "liquido");
    const totalesSimples = filas.filter(f => f.tipo === "revisar" && normalizar(f.nombre) === "total" && f.monto !== null);
    if (!liquidos.length && totalesSimples.length === 1) {
      const total = totalesSimples[0];
      const partidas = filas.filter(f => f.tipo === "haber" || f.tipo === "descuento");
      const suma = partidas.reduce((suma, f) => suma + (f.tipo === "haber" ? f.monto : -f.monto), 0);
      if (filas[filas.length - 1] === total && partidas.length && suma === total.monto) total.tipo = "liquido";
    }
    if (liquidos.length > 1) {
      const coinciden = liquidos.every(f => f.monto === liquidos[0].monto);
      liquidos.forEach((f, i) => { f.tipo = coinciden ? (i ? "ignorar" : "liquido") : "revisar"; });
      if (!coinciden) avisos.push("Aparecen distintos líquidos. Identifica manualmente el total final de la propuesta.");
    }
    if (!filas.length) avisos.push("No se identificaron conceptos con importes en pesos.");
    return { filas, avisos };
  }
  return { extraer };
})();

if (typeof module !== "undefined" && module.exports) module.exports = ExtractorFiniquito;

// Generado por scripts/compile_catala_web.py
const Recargo168 = (() => {
const BCN_URLS = Object.freeze({
  codigoCivil: "https://www.bcn.cl/leychile/navegar?idNorma=172986",
  codigoProcesalPenal: "https://www.bcn.cl/leychile/navegar?idNorma=176595",
  cpc: "https://www.bcn.cl/leychile/navegar?idNorma=22740",
  ley19880: "https://www.bcn.cl/leychile/navegar?idNorma=210676",
  codigoTributario: "https://www.bcn.cl/leychile/navegar?idNorma=6374",
  ley21325: "https://www.bcn.cl/leychile/navegar?idNorma=1158549",
  dl824: "https://www.bcn.cl/leychile/navegar?idNorma=6368",
  codigoTrabajo: "https://www.bcn.cl/leychile/navegar?idNorma=207436",
  ley20983: "https://www.bcn.cl/leychile/navegar?idNorma=1098384",
});
const CAUSALES_FINIQUITO = Object.freeze({
  art161Necesidades: { label: "Art. 161 (Necesidades de la empresa)", recargo: 30 },
  art159: { label: "Art. 159 (Causal objetiva injustificada)", recargo: 50 },
  sinCausal: { label: "Despido sin invocación de causal", recargo: 50 },
  art160Injustificado: { label: "Art. 160 (Indebido / injustificado)", recargo: 80 },
  art160GraveSinMotivo: { label: "Art. 160 N° 1, 5 o 6 sin motivo plausible", recargo: 100 },
  renuncia: { label: "Renuncia voluntaria / mutuo acuerdo (sin indemnización Art. 163)", recargo: 0 },
});

function aniosComputablesArt163(aniosCompletos, mesesFraccion, conTope11Anios = true, diasAdicionales = false) {
  if (aniosCompletos === 0) return 0;
  const base = mesesFraccion > 6 || (mesesFraccion === 6 && diasAdicionales) ? aniosCompletos + 1 : aniosCompletos;
  return conTope11Anios ? Math.min(base, 11) : base;
}

function sueldoBaseTope90UFCent(sueldoCentUF) {
  return Math.min(sueldoCentUF, 9000);
}

function calcularFiniquito({
  sueldoUF,
  aniosCompletos,
  mesesFraccion = 0,
  causal = "art161Necesidades",
  conAvisoPrevio = true,
  diasAdicionales = false,
  conTope11Anios = true,
  despidoDeclaradoInjustificado = false,
  valorUFCLP = 38500,
}) {
  if (!Number.isFinite(sueldoUF) || sueldoUF < 0) {
    throw new Error("El sueldo en UF debe ser >= 0");
  }
  if (!Number.isInteger(aniosCompletos) || aniosCompletos < 0) {
    throw new Error("Años completos debe ser un entero >= 0");
  }
  if (!Number.isInteger(mesesFraccion) || mesesFraccion < 0 || mesesFraccion > 11) {
    throw new Error("Meses fracción debe ser un entero entre 0 y 11");
  }
  const infoCausal = CAUSALES_FINIQUITO[causal];
  if (!Object.hasOwn(CAUSALES_FINIQUITO, causal)) throw new Error(`Causal desconocida: ${causal}`);

  if (![conAvisoPrevio, conTope11Anios, despidoDeclaradoInjustificado, diasAdicionales].every(v => typeof v === "boolean")) {
    throw new Error("Revise los supuestos de la simulación.");
  }
  if (despidoDeclaradoInjustificado ? causal === "renuncia" : !["renuncia", "art161Necesidades"].includes(causal)) {
    throw new Error("Fuera de alcance. Para esta causal de despido seleccione la simulación del art. 168. En renuncia desactívela.");
  }
  const escenario = despidoDeclaradoInjustificado ? "simulacion_art168" : "base";
  const sueldoCent = Math.round(sueldoUF * 100);
  if (!Number.isSafeInteger(sueldoCent) || sueldoCent / 100 !== sueldoUF) throw new Error("Use como máximo dos decimales de UF.");
  const sueldoTopeCent = sueldoBaseTope90UFCent(sueldoCent);
  const esRenuncia = causal === "renuncia";

  const aniosComputables = esRenuncia ? 0 : aniosComputablesArt163(aniosCompletos, mesesFraccion, conTope11Anios, diasAdicionales);
  const indemnizacionAniosCent = sueldoTopeCent * aniosComputables;
  const avisoPrevioCent = esRenuncia || conAvisoPrevio ? 0 : sueldoTopeCent;

  const recargoPorc = (!esRenuncia && despidoDeclaradoInjustificado) ? infoCausal.recargo : 0;
  const recargoExacto = indemnizacionAniosCent * recargoPorc;
  const totalExacto = (indemnizacionAniosCent + avisoPrevioCent) * 100 + recargoExacto;
  if (!Number.isSafeInteger(totalExacto)) throw new Error("El subtotal excede el rango admitido.");
  const recargoUF = recargoExacto / 10000;

  const toUF = (c) => Number((c / 100).toFixed(2));
  const totalUF = totalExacto / 10000;

  const pasos = [
    despidoDeclaradoInjustificado
      ? "Simulación condicionada a que el tribunal declare aplicable el recargo del art. 168. No acredita sentencia."
      : "Escenario base sin recargo judicial. No se evalúa la procedencia del despido.",
    `Última remuneración mensual: ${sueldoUF.toFixed(2)} UF → base con tope Art. 172 (90 UF): ${toUF(sueldoTopeCent).toFixed(2)} UF.`,
    esRenuncia
      ? "Causal de renuncia/mutuo acuerdo: no devenga indemnización por años de servicio ni aviso previo."
      : `Antigüedad: ${aniosCompletos} año(s) y ${mesesFraccion} mes(es)${diasAdicionales ? " y días adicionales" : " exactos"} → ${aniosComputables} año(s) computables (Art. 163; tope 11 años=${conTope11Anios ? "sí" : "no"}).`,
    `Indemnización por años de servicio (Art. 163): ${toUF(indemnizacionAniosCent).toFixed(2)} UF.`,
    `Sustitutiva del aviso previo (Art. 162/163): ${toUF(avisoPrevioCent).toFixed(2)} UF.`,
    `Recargo judicial Art. 168 (${recargoPorc}% — ${infoCausal.label}): ${recargoUF.toFixed(4)} UF.`,
    `Subtotal de indemnizaciones: ${totalUF.toFixed(4)} UF ($${Math.round(totalUF * valorUFCLP).toLocaleString("es-CL")} CLP).`,
  ];

  const alcance = "El subtotal incluye años de servicio, aviso previo y eventual recargo judicial. Las remuneraciones pendientes, el feriado legal o proporcional, los pactos individuales o colectivos y los descuentos se revisan por separado.";
  const advertencias = [alcance];
  if (sueldoCent > 9000) {
    advertencias.push("Se aplicó el tope legal de 90 UF a la remuneración base (Art. 172 inc. final Código del Trabajo).");
  }
  if (!esRenuncia && conTope11Anios && (mesesFraccion > 6 || (mesesFraccion === 6 && diasAdicionales) ? aniosCompletos + 1 : aniosCompletos) > 11) {
    advertencias.push("Se aplicó el tope legal de 11 años / 330 días de remuneración (Art. 163 inc. 2°).");
  }

  return {
    sueldo_base_tope_uf: toUF(sueldoTopeCent),
    anios_computables: aniosComputables,
    indemnizacion_anios_uf: toUF(indemnizacionAniosCent),
    aviso_previo_uf: toUF(avisoPrevioCent),
    recargo_porcentaje: recargoPorc,
    recargo_uf: recargoUF,
    escenario,
    dias_adicionales: diasAdicionales,
    sin_aviso: !conAvisoPrevio,
    recargo_diezmilesimas_uf: recargoExacto,
    subtotal_diezmilesimas_uf: totalExacto,
    subtotal_indemnizaciones_uf: totalUF,
    subtotal_indemnizaciones_clp: Math.round(totalUF * valorUFCLP),
    alcance,
    // Alias históricos del subtotal.
    total_uf: totalUF,
    total_clp: Math.round(totalUF * valorUFCLP),
    certificado: {
      titulo: "Desglose del subtotal de indemnizaciones",
      normaPrincipal: "Código del Trabajo Arts. 162, 163, 168 y 172",
      bcnUrl: BCN_URLS.codigoTrabajo,
      referencias: [
        { label: "Código del Trabajo (Arts. 162, 163, 168, 172)", url: BCN_URLS.codigoTrabajo },
        { label: "Dirección del Trabajo: pagos pendientes en una renuncia", url: "https://www.dt.gob.cl/portal/1628/w3-article-120673.html" },
      ],
      justificacion_interna: `Cálculo en UF: base ${toUF(sueldoTopeCent).toFixed(2)} UF × ${aniosComputables} años + aviso ${toUF(avisoPrevioCent).toFixed(2)} UF + recargo ${recargoPorc}% (${recargoUF.toFixed(4)} UF) = ${totalUF.toFixed(4)} UF.`,
      eleccion_hermeneutica: `Se aplica el requisito de >= 1 año completo (Art. 163 inc. 1° CT), tope de 90 UF (Art. 172), tope de 11 años=${conTope11Anios ? "sí" : "no"} y recargo Art. 168 solo sobre años de servicio.`,
      cuestiones_criticas_walton: [
        "¿El despido fue declarado efectivamente injustificado, indebido o improcedente por sentencia firme (Art. 168 CT)?",
        "¿El trabajador fue contratado antes del 14-ago-1981 (exento del tope de 11 años, Art. 7° transitorio CT)?",
        "¿Procede descontar el aporte del empleador al Seguro de Cesantía (Art. 13 Ley N° 19.728) o existen feriados/reservas pendientes?",
      ],
      pasos,
      advertencias,
    },
  };
}
return calcularFiniquito;
})();
if (typeof module !== "undefined") module.exports = Recargo168;

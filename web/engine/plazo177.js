"use strict";

// Adaptador sin red para fechas civiles chilenas. UTC evita saltos de horario de verano.
// Las pruebas de paridad comparan esta implementación con el CLI de Lean.
const Plazo177 = (() => {
  const calendario = typeof module === "undefined" ? Feriados177 : require("./feriados177.js");
  const zonas = new Map([
    ["nacional", "nacional"], ["arica", "regionalArica"],
    ["chillan", "chillanYChillanViejo"], ["chillan-viejo", "chillanYChillanViejo"],
    ["resto-nuble", "nacional"],
  ]);
  function validar(iso) {
    const dia = new Date(iso + "T00:00:00Z");
    if (!/^\d{4}-\d{2}-\d{2}$/.test(iso) || !Number.isFinite(dia.getTime()) ||
        dia.toISOString().slice(0, 10) !== iso || iso.startsWith("0000")) {
      throw new Error("Revisa las fechas ingresadas.");
    }
    return dia;
  }

  function calendarioLaboral(separacion, region) {
    const ambito = zonas.get(region);
    if (!ambito) throw new Error("Selecciona el calendario aplicable.");
    const festivos = new Set([...calendario.nacional, ...calendario[ambito]]);
    const dia = validar(separacion);
    const habiles = [], excluidos = [];
    if (separacion < "2020-01-01") throw new Error("Calendario fuera de cobertura (2020–2030).");
    while (habiles.length < 10) {
      dia.setUTCDate(dia.getUTCDate() + 1);
      if (dia.getUTCFullYear() > 2030) throw new Error("Calendario fuera de cobertura (2020–2030).");
      const iso = dia.toISOString().slice(0, 10);
      if (dia.getUTCDay() === 0 || festivos.has(iso)) excluidos.push(iso);
      else habiles.push(iso);
    }
    return { vence: habiles[9], habiles, excluidos };
  }

  function evaluar(evidencia, separacion, corte, vence) {
    if (!evidencia || evidencia.tipo === "desconocida") return "abierto";
    const { tipo, fecha } = evidencia;
    validar(fecha);
    if (fecha < separacion || fecha > corte) throw new Error("La fecha del antecedente debe estar entre la separación y el corte.");
    if (tipo === "consta") return fecha <= vence ? "si" : "abierto";
    if (tipo === "ausente") return corte > vence && fecha >= vence ? "no" : "abierto";
    throw new Error("Revisa el tipo de antecedente.");
  }

  function revisar({ presencial, separacion, corte, region = "nacional", otorgamiento, disponibilidad }) {
    if (presencial !== true) throw new Error("Falta confirmar que corresponde la vía presencial ordinaria sin cuotas.");
    validar(corte);
    const fechas = calendarioLaboral(separacion, region);
    if (corte < separacion) throw new Error("La fecha de corte debe ser igual o posterior a la separación.");
    const a = evaluar(otorgamiento, separacion, corte, fechas.vence);
    const b = evaluar(disponibilidad, separacion, corte, fechas.vence);
    const fase = a === "si" && b === "si" ? "acreditado"
      : corte <= fechas.vence ? "pendiente"
      : a === "no" || b === "no" ? "omisionAcreditada" : "faltaEvidencia";
    return { ...fechas, fase, otorgamiento: a, disponibilidad: b, regla: "CT-177-inc1-presencial-v1" };
  }
  return { revisar };
})();
if (typeof module !== "undefined") module.exports = Plazo177;

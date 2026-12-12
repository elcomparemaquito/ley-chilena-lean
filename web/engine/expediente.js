"use strict";
// CL-1. Implementación local independiente. El navegador no ejecuta Lean.
const Expediente = (() => {
  const cal = typeof module === "undefined" ? Feriados177 : require("./feriados177.js");
  const zonas = new Map([["nacional","nacional"], ["arica","regionalArica"],
    ["chillan","chillanYChillanViejo"], ["chillan-viejo","chillanYChillanViejo"],
    ["resto-nuble","nacional"]]);
  const calcular = typeof module === "undefined" ? Recargo168 : require("./recargo168.js");
  const actos = new Map([["LAB-168",["fallo"]], ["ADM-59",["ingreso"]], ["TAX-123",["ingreso"]],
    ["LAB-177",["otorgamiento","disponibilidad"]], ["CON-21",["reclamo"]]]);
  const iso = d => d.toISOString().slice(0,10);
  function fecha(s) {
    if (typeof s !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(s) || s.startsWith("0000")) return false;
    const d = new Date(s + "T00:00:00Z");
    return Number.isFinite(d.valueOf()) && iso(d) === s;
  }

  function calendario(pregunta, inicio, region, n) {
    const d = new Date(inicio + "T00:00:00Z");
    if (pregunta === "CON-21") {
      const ultimo = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + n + 1, 0));
      ultimo.setUTCDate(Math.min(ultimo.getUTCDate(), d.getUTCDate()));
      return { vence: iso(ultimo), dias: [] };
    }
    const feriados = new Set([...cal.nacional, ...cal[zonas.get(region)]]);
    const dias = [];
    for (let cuenta = 0; cuenta < n;) {
      d.setUTCDate(d.getUTCDate()+1);
      const dia = iso(d);
      const razon = feriados.has(dia) ? "Feriado" : d.getUTCDay() === 0 ? "Domingo"
        : d.getUTCDay() === 6 && pregunta !== "LAB-177" ? "Sábado" : "";
      if (!razon) cuenta++;
      dias.push({ dia, razon, cuenta });
    }
    return { vence: iso(d), dias };
  }

  function aporte(r, h) {
    if (!r.confirmado) return "sinConfirmar";
    if (r.tipo === "consta") return r.fecha <= h.vence ? "acreditado" : "tardio";
    if (h.corte <= h.vence) return "pendiente";
    return r.fecha >= h.vence ? "excluido" : "parcial";
  }

  function simulacion(h, s) {
    const {sueldoCentUF,anios,meses,diasAdicionales,sinAviso}=s;
    h.supuestos={sueldoCentUF,anios,meses,diasAdicionales,sinAviso};
    const calcularCaso=flag=>calcular({sueldoUF:sueldoCentUF/100,aniosCompletos:anios,mesesFraccion:meses,
      diasAdicionales,conAvisoPrevio:!sinAviso,despidoDeclaradoInjustificado:flag}).subtotal_diezmilesimas_uf;
    const base=calcularCaso(false), conRecargo=calcularCaso(true);
    h.escenarios={base,simulacion:conRecargo,diferencia:conRecargo-base,unidad:"0.0001 UF"};
    h.aportes=h.antecedentes.map(r=>r.confirmado?r.tipo:"sinConfirmar");
    const a=h.aportes.includes("acoge"), b=h.aportes.includes("rechaza");
    h.estado=a&&b?"conflicto":a?"acreditado":b?"excluido":"insuficiente";
    h.actos=[{acto:"fallo",resultado:h.estado}];
    return h;
  }

  function revisar(x) {
    if (!x || !["pregunta","formato","inicio","compra","via","corte","region"]
      .every(k => typeof x[k] === "string") || !Array.isArray(x.antecedentes)) return {error:"estructura"};
    const {formato,pregunta,via,inicio,compra,corte,region} = x;
    const visibles = x.antecedentes.filter(r => !(fecha(corte) && fecha(r?.conocido) && r.conocido > corte));
    if (!visibles.every(r => r && ["fecha","conocido","tipo","acto"].every(k => typeof r[k] === "string")
        && ["fuente","pagina","origen"].every(k => Number.isInteger(r[k]) && r[k]>=0)
        && typeof r.confirmado === "boolean")) return {error:"estructura"};
    const con = pregunta === "CON-21", tax = pregunta === "TAX-123", judicial = pregunta==="LAB-168";
    const s=x.supuestos;
    if (s!=null && (!["sueldoCentUF","anios","meses"].every(k=>Number.isInteger(s[k]) && s[k]>=0)
      || !["diasAdicionales","sinAviso"].every(k=>typeof s[k]==="boolean"))) return {error:"estructura"};
    if (formato !== "CL-1") return {error:"formato"};
    if (!zonas.has(region)) return {error:"region"};
    if (!fecha(corte)) return {error:"fecha"};
    if (!actos.has(pregunta)) return {error:"pregunta"};
    if (!con && compra) return {error:"compra"};
    if (!judicial && s!=null) return {error:"supuestos"};
    if ((inicio && !fecha(inicio)) || (compra && !fecha(compra))) return {error:"fecha"};
    const h = {formato,pregunta,via,inicio,compra,corte,region,estado:"sinVersion",
      vence:"", cantidad:0, actos:[], antecedentes:[], aportes:[], supuestos:null, escenarios:null};
    if (via === "incierta") return {...h,estado:"viaIncierta"};
    if (via === "excluida") return {...h,estado:"fuera"};
    if (via === "art124" && pregunta === "ADM-59") return {...h,estado:"preferirEspecial"};
    if (via !== (tax ? "art124" : "ordinaria")) return {error:"via"};
    if (!inicio) return {...h,estado:"faltaInicio"};
    if (inicio > corte) return {error:"cronologia"};
    if (con && !compra) return {...h,estado:"faltaCompra"};
    if (compra > inicio) return {error:"cronologia"};
    if ((con ? compra < "2022-01-01" : inicio < "2026-01-01") || corte > "2026-12-12") return h;
    if (judicial) {
      if (!s || !s.sueldoCentUF || s.sueldoCentUF>99999999 || s.anios>99 || s.meses>11) return {error:"supuestos"};
    } else {
      h.cantidad = con ? (compra < "2022-03-24" ? 3 : 6) : tax ? 30 : pregunta === "LAB-177" ? 10 : 5;
      h.vence = calendario(pregunta,inicio,region,h.cantidad).vence;
    }
    const tipos=judicial?["acoge","rechaza"]:["consta","ausente"];
    for (const {acto,tipo,fecha:dia,conocido,fuente,pagina,origen,confirmado} of visibles) {
      if (!fecha(conocido)) return {error:"fecha"};
      if (conocido > corte) continue;
      if (!actos.get(pregunta).includes(acto) || !tipos.includes(tipo)) return {error:"acto"};
      if ([fuente,pagina,origen].some(i=>i<1||i>9999)) return {error:"referencia"};
      if (!fecha(dia)) return {error:"fecha"};
      if (dia < inicio || dia > conocido) return {error:"cronologia"};
      h.antecedentes.push({acto,tipo,fecha:dia,conocido,fuente,pagina,origen,confirmado});
    }
    if (judicial) return simulacion(h,s);
    h.aportes = h.antecedentes.map(r=>aporte(r,h));
    for (const acto of actos.get(pregunta)) {
      const registros = h.antecedentes.filter(r=>r.acto===acto && r.confirmado);
      const primera = registros.filter(r=>r.tipo==="consta").map(r=>r.fecha).sort()[0];
      const ultima = registros.filter(r=>r.tipo==="ausente").map(r=>r.fecha).sort().pop();
      // Una ausencia parcial puede contradecir el hecho aunque no cubra el vencimiento.
      const conflicto = primera && ultima && primera <= ultima;
      const si = primera && primera <= h.vence;
      const no = ultima && ultima >= h.vence && corte > h.vence;
      h.actos.push({acto, resultado: conflicto ? "conflicto" : si ? "acreditado" : no ? "excluido" : "insuficiente"});
    }
    const estados = h.actos.map(a=>a.resultado);
    h.estado = estados.includes("conflicto") ? "conflicto" : estados.includes("excluido") ? "excluido"
      : estados.includes("insuficiente") ? (corte <= h.vence ? "pendiente" : "insuficiente") : "acreditado";
    return h;
  }
  return { revisar, calendario, aporte, fecha };
})();
if (typeof module !== "undefined") module.exports = Expediente;

"use strict";
// Adaptador ADM-1. El procedimiento es una premisa declarada al corte.
// La decisión sobre eficacia procede de la lectura humana de una constancia.
const InicioAdministrativo = (() => {
  const {fecha,revisar}=typeof module==="undefined" ? Expediente : require("./expediente.js");

  function resolver(x) {
    if (x?.formato!=="ADM-1" || x.caso?.pregunta!=="ADM-59" || x.caso.inicio!=="") return {error:"adaptador"};
    const {caso,procedimiento,notificacion:a}=x;
    const {corte}=caso;
    if (typeof corte!=="string" || typeof procedimiento!=="string" || a===undefined) return {error:"estructura"};
    if (!fecha(corte) || (procedimiento && !fecha(procedimiento))) return {error:"fecha"};
    if (procedimiento>corte) return {error:"cronologia"};
    const regimen=!procedimiento ? "incierto" : procedimiento<"2026-07-01" ? "anterior" : "reformado";
    let inicio="", notificacion=null;
    if (a!==null) {
      if (typeof a.conocido!=="string") return {error:"estructura"};
      if (!fecha(a.conocido)) return {error:"fecha"};
      if (a.conocido<=corte) {
        const {tipo,fecha:dia,conocido,fuente,pagina,origen}=a;
        const ids=[fuente,pagina,origen];
        if (typeof dia!=="string" || typeof tipo!=="string" ||
            ids.some(i=>!Number.isInteger(i)||i<0)) return {error:"estructura"};
        if (!["impreso","pendiente","eficaz"].includes(tipo)) return {error:"tipo"};
        if (ids.some(i=>i<1||i>9999)) return {error:"referencia"};
        if (!fecha(dia)) return {error:"fecha"};
        if (dia>conocido || (tipo==="eficaz" && dia<procedimiento)) return {error:"cronologia"};
        notificacion={tipo,fecha:dia,conocido,fuente,pagina,origen};
        if (tipo==="eficaz" && procedimiento) inicio=dia;
      }
    }
    const hallazgo=revisar({...caso,inicio});
    if (hallazgo.error) return hallazgo;
    return {controlInicio:{formato:"ADM-1",procedimiento,regimen,notificacion},hallazgo};
  }
  return {resolver};
})();
if (typeof module!=="undefined") module.exports=InicioAdministrativo;

import { strict as assert } from "node:assert";
import extra from "../../web/engine/extraer-finiquito.js";

const etiquetas=[
  ["Feriado proporcional","haber","feriado"],
  ["Remuneración pendiente","haber","sueldo"],
  ["Indemnización por años de servicio","haber","anios"],
  ["Descuento por anticipo","descuento","otrosDescuentos"],
  ["Total líquido a pagar","liquido",null],
];
const totales={controles:0,ambiguas:0};
for (const [nombre,tipo,destino] of etiquetas) {
  for (const n of [1200,12500,353257,900000,1000000,1234567]) {
    const s=String(n).replace(/\B(?=(\d{3})+(?!\d))/g,".");
    for (const v of [String(n),s,"$ "+s,"$ "+s+".-","CLP "+s]) {
      const {filas}=extra.extraer([[nombre+" "+v]]);
      assert.deepEqual(filas.map(f=>[f.tipo,f.destino??null,f.monto]),[[tipo,destino,n]]);
      totales.controles++;
    }
    for (const sep of [" ","\u00a0","\u202f"]) for (const prefix of ["","$ "]) {
      const {filas,avisos}=extra.extraer([[nombre+" "+prefix+s.replaceAll(".",sep)]]);
      assert.deepEqual(filas.map(f=>[f.tipo,f.monto,f.destino]),[["revisar",null,undefined]]);
      assert.ok(avisos.length>0);
      totales.ambiguas++;
    }
  }
}
console.log(JSON.stringify(totales));

import assert from "node:assert/strict";
import test from "node:test";
import extractor from "../engine/extraer-finiquito.js";

const { extraer } = extractor;
function importados(filas) {
  return filas.filter(f => ["haber", "descuento", "liquido"].includes(f.tipo))
    .map(({ tipo, destino, monto }) => [tipo, destino ?? null, monto]);
}

test("el papel DT repite el líquido al inicio y en el recibo, sin duplicar sus partidas", () => {
  const { filas } = extraer([[
    "$220.000, según la liquidación que se señala a continuación:",
    "Remuneración pendiente $180.000", "Feriado proporcional $60.000",
    "Descuento por anticipo $20.000", "Banco...................), la suma de $ 220.000",
  ]]);
  assert.deepEqual(importados(filas), [
    ["liquido", null, 220000], ["haber", "sueldo", 180000],
    ["haber", "feriado", 60000], ["descuento", "otrosDescuentos", 20000],
  ]);
  assert.equal(filas.at(-1).tipo, "ignorar");
});

test("Mi DT separa días y pesos, usa los detalles en lugar de los subtotales", () => {
  const { filas } = extraer([[
    "Indemnizaciones", "N° de días de vacaciones (feriado anual y proporcional) 5,5",
    "Indemnización por vacaciones (feriado anual y proporcional) $165.000",
    "Total Indemnizaciones $165.000", "Remuneraciones imponibles",
    "Remuneración del último mes trabajado pendiente $300.000", "Horas extraordinarias $30.000",
    "Total Remuneraciones, Asignaciones y Beneficios imponibles $330.000",
    "Descuentos", "Cotizaciones de seguridad social $45.000", "Total descuentos $45.000",
    "Total líquido a pagar $450.000",
  ]]);
  assert.deepEqual(importados(filas), [
    ["haber", "feriado", 165000], ["haber", "sueldo", 300000], ["haber", "horasExtra", 30000],
    ["descuento", "cotizaciones", 45000], ["liquido", null, 450000],
  ]);
});

test("tabla COREDUC omite los componentes de la base aunque uno se llame Bonos", () => {
  const { filas } = extraer([[
    "Datos de cálculo Haberes", "Fecha Ingreso 01/04/2021 Remuneración Base $850.000",
    "Horas de contrato 40 Leyes $0", "Años de servicio 3 Asignaciones $50.000",
    "Bonos $0", "Total haberes $900.000", "Indemnización por años $2.700.000", "Total a pagar: $ 2.700.000",
  ]]);
  assert.deepEqual(importados(filas), [["haber", "anios", 2700000], ["liquido", null, 2700000]]);
});

test("cuadro del caso público MMDH de abril de 2025 conserva ceros y reconoce el total final", () => {
  const { filas } = extraer([[
    "Indemnización por Años de Servicio: $ 0", "Indemnización Sustitutiva Mes de Aviso: $ 0",
    "Vacaciones Pendientes : $ 353.257", "Indemnización Voluntaria: $ 0", "Total: $ 353.257",
  ]]);
  assert.deepEqual(importados(filas), [
    ["haber", "anios", 0], ["haber", "aviso", 0], ["haber", "feriado", 353257],
    ["haber", "otraIndemnizacion", 0], ["liquido", null, 353257],
  ]);
});

test("conserva la evidencia y la página al unir etiqueta e importe en líneas consecutivas", () => {
  const { filas } = extraer([["Página 1"], ["Feriado proporcional:", "$ 12.500.-"]]);
  assert.equal(filas.length, 1);
  assert.equal(filas[0].pagina, 2);
  assert.match(filas[0].texto, /Feriado proporcional:.*12\.500/);
  assert.deepEqual(importados(filas), [["haber", "feriado", 12500]]);
});

test("respaldo en celdas angostas conserva rótulos que continúan debajo del importe", () => {
  const { filas } = extraer([[
    "Indemnización", "$ 353.257", "Vacaciones", "Pendientes",
    "Indemnización", "0", "Voluntaria", "Exenta", "Indemnización", "0", "Voluntaria", "Afecta",
    "Indemnización", "0", "Años De", "Servicio", "Mes De Aviso", "0", "Total A Pagar", "$ 353.257",
  ]]);
  assert.deepEqual(importados(filas), [
    ["haber", "feriado", 353257], ["haber", "otraIndemnizacion", 0], ["haber", "otraIndemnizacion", 0],
    ["haber", "anios", 0], ["haber", "aviso", 0], ["liquido", null, 353257],
  ]);
  assert.match(filas[1].nombre, /Voluntaria Exenta/);
  assert.match(filas[1].texto, /0 · Voluntaria/);
});

test("una operación marcada con igual usa el resultado y no el precio unitario", () => {
  const { filas } = extraer([["c) Feriado Proporcional 17,08 días x $ 22.160,47 = $ 378.501.-"]]);
  assert.deepEqual(importados(filas), [["haber", "feriado", 378501]]);
});

test("importes múltiples, ilegibles y en moneda extranjera requieren corrección", () => {
  const { filas } = extraer([[
    "Bonos $10.000 $20.000", "Feriado proporcional 4 UF = $ 149.000",
    "Comisiones $ 13.98a", "Aviso previo $2O0", "Vacaciones pendientes $ O",
    "Remuneración -$ 1.000", "Bonos $ 9007199254740992",
  ]]);
  assert.equal(filas.length, 7);
  for (const fila of filas) {
    assert.equal(fila.tipo, "revisar");
    assert.equal(fila.monto, null);
  }
  assert.deepEqual(importados(extraer([["Descuento AFC -$ 25.100", "Anticipo $ -10.000"]]).filas),
    [["descuento", "afc", 25100], ["descuento", "otrosDescuentos", 10000]]);
});

test("una línea de pago repetida o líquidos incompatibles nunca se suman automáticamente", () => {
  const { filas, avisos } = extraer([["Comisiones $ 50.000", "Total líquido $ 50.000"],
    ["Comisiones $ 50.000", "Total a pagar $ 45.000"]]);
  assert.deepEqual(importados(filas), [["haber", "comisiones", 50000]]);
  assert.equal(filas.filter(f => f.tipo === "revisar").length, 3);
  assert.equal(avisos.length, 2);
  assert.equal(extraer([["Bonos $ 10.000", "Total $ 9.000"]]).filas.at(-1).tipo, "revisar");
});

test("los millares con espacios no producen importes truncados ni totales falsamente concordantes", () => {
  for (const sep of [" ", "\u00a0", "\u202f", "   ", "\t"]) {
    for (const monto of ["353 257", "$ 35 7", "1 000 000", "CLP 1 200", "1 234 567", "12 34"]) {
      const importe = monto.replaceAll(" ", sep);
      const { filas, avisos } = extraer([["Feriado proporcional " + importe, "Total líquido a pagar " + importe]]);
      assert.equal(filas.length, 2);
      assert.ok(filas.every(f => f.tipo === "revisar" && f.monto === null && !f.destino));
      assert.match(avisos.join(" "), /columnas/);
    }
  }
});

test("una base separada no invalida un producto explícito y el total fragmentado sí requiere revisión", () => {
  const { filas } = extraer([["Feriado proporcional 5 días × 12 500 = $62.500", "Total a pagar = $ 62 500"]]);
  assert.deepEqual(importados(filas), [["haber", "feriado", 62500]]);
  assert.equal(filas.at(-1).tipo, "revisar");
});

test("una celda inferior fragmentada mantiene referencia y exige transcripción", () => {
  for (const lineas of [["Feriado proporcional", "353 257"], ["Feriado proporcional 353 257 ="]]) {
    const {filas} = extraer([lineas]);
    assert.equal(filas.length, 1);
    assert.equal(filas[0].motivo, "gruposNumericos");
    assert.equal(filas[0].monto, null);
    assert.match(filas[0].texto, /Feriado proporcional.*353 257/);
  }
});

test("identificadores y fechas por sí solos no producen una partida", () => {
  const { filas, avisos } = extraer([["RUT 12.345.678-9", "30/04/2025", "Fecha de ingreso 01.05.2024", "Fecha 30 de abril de 2025"]]);
  assert.deepEqual(filas, []);
  assert.equal(avisos.length, 1);
});

import assert from "node:assert/strict";
import test from "node:test";
import revisor from "../engine/revisor-finiquito.js";

const { revisar, estimarFeriadoFijo } = revisor;

test("una transcripción parcial conserva los montos conocidos y deja abierta la cuadratura", () => {
  const revision = revisar({
    partidas: [
      { nombre: "Sueldo", tipo: "haber", propuesta: "180000", respaldo: 180000 },
      { nombre: "Comisión", tipo: "haber", propuesta: "", respaldo: 15000 },
      { nombre: "Anticipo", tipo: "descuento", propuesta: 20000, respaldo: 20000 },
    ],
    liquidoDeclarado: 160000,
  });
  assert.equal(revision.haberes, 180000);
  assert.equal(revision.descuentos, 20000);
  assert.equal(revision.neto, 160000);
  assert.equal(revision.descuadre, null);
  assert.equal(revision.resultados[1].estado, "sinTranscribir");
  assert.equal(revision.resultados[1].diferencia, null);
});

test("distingue una partida ausente de un cero declarado y de un respaldo pendiente", () => {
  const revision = revisar({
    transcripcionCompleta: true,
    partidas: [
      { nombre: "Comisión", tipo: "haber", propuesta: "", respaldo: 5000 },
      { nombre: "Bono", tipo: "haber", propuesta: "0", respaldo: 5000 },
      { nombre: "Horas extra", tipo: "haber", propuesta: 0, respaldo: 0 },
      { nombre: "Anticipo", tipo: "descuento", propuesta: 5000, respaldo: " " },
      { nombre: "Otro", tipo: "descuento", propuesta: "", respaldo: "" },
    ],
  });
  assert.deepEqual(
    revision.resultados.map(({ estado, ofertado, referencia, diferencia }) => [estado, ofertado, referencia, diferencia]),
    [
      ["omitido", null, 5000, -5000],
      ["diferencia", 0, 5000, -5000],
      ["coincide", 0, 0, 0],
      ["sinRespaldo", 5000, null, null],
      ["sinRespaldo", null, null, null],
    ],
  );
});

test("la diferencia lleva el signo del efecto de cada partida en el líquido", () => {
  const revision = revisar({
    transcripcionCompleta: true,
    partidas: [
      { nombre: "Sueldo", tipo: "haber", propuesta: 90000, respaldo: 80000 },
      { nombre: "Vacaciones", tipo: "haber", propuesta: 60000, respaldo: 75000 },
      { nombre: "Bono", tipo: "haber", propuesta: null, respaldo: 8000 },
      { nombre: "Anticipo", tipo: "descuento", propuesta: 10000, respaldo: 6000 },
      { nombre: "Impuesto", tipo: "descuento", propuesta: 3000, respaldo: 4000 },
      { nombre: "Retención", tipo: "descuento", propuesta: null, respaldo: 5500 },
    ],
  });
  assert.deepEqual(
    revision.resultados.map(({ estado, diferencia }) => [estado, diferencia]),
    [
      ["diferencia", 10000], ["diferencia", -15000], ["omitido", -8000],
      ["diferencia", -4000], ["diferencia", 1000], ["omitido", 5500],
    ],
  );
});

test("el líquido de la propuesta puede cuadrar aunque falte dinero en una partida", () => {
  const partidas = [
    { nombre: "Sueldo", tipo: "haber", propuesta: 180000, respaldo: 180000 },
    { nombre: "Vacaciones", tipo: "haber", propuesta: 60000, respaldo: 75000 },
    { nombre: "Anticipo", tipo: "descuento", propuesta: 20000, respaldo: null },
  ];
  const revision = revisar({ partidas, transcripcionCompleta: true, liquidoDeclarado: 220000 });
  assert.equal(revision.haberes, 240000);
  assert.equal(revision.descuentos, 20000);
  assert.equal(revision.neto, 220000);
  assert.equal(revision.descuadre, 0);
  assert.equal(revision.resultados[1].diferencia, -15000);
  assert.equal(revision.resultados[2].estado, "sinRespaldo");
  assert.equal(revisar({ partidas, transcripcionCompleta: true }).descuadre, null);
});

test("el descuadre conserva su signo incluso cuando el líquido declarado es cero", () => {
  const partidas = [{ nombre: "Bono", tipo: "haber", propuesta: 5000, respaldo: 5000 }];
  for (const [liquidoDeclarado, esperado] of [[7000, -2000], [4000, 1000], [0, 5000]]) {
    const revision = revisar({ partidas, transcripcionCompleta: true, liquidoDeclarado });
    assert.equal(revision.resultados[0].estado, "coincide");
    assert.equal(revision.descuadre, esperado);
  }
});

test("el feriado fijo conserva la fracción de día y redondea al peso al final", () => {
  // Redondear primero 100001 / 30 y luego multiplicar por 1,875 daría 6249.
  assert.equal(estimarFeriadoFijo("$ 100.001", "1,875"), 6250);
  assert.equal(estimarFeriadoFijo(100001, 1.875), 6250);
  assert.equal(estimarFeriadoFijo(300, "0,0500"), 1);
  assert.equal(estimarFeriadoFijo(300, "0,0499"), 0);
  assert.equal(estimarFeriadoFijo(300, 0), 0);
});

test("rechaza pesos negativos, fraccionarios, mal formados o fuera del rango seguro", () => {
  const partida = { nombre: "Sueldo", tipo: "haber", propuesta: 1000, respaldo: 1000 };
  assert.equal(revisar({ partidas: [{ ...partida, propuesta: "$12.000" }] }).haberes, 12000);
  for (const invalido of [-1, 0.5, "12.00", "1e3", true, NaN, Infinity, Number.MAX_SAFE_INTEGER + 1]) {
    assert.throws(() => revisar({ partidas: [{ ...partida, propuesta: invalido }] }), /pesos enteros/);
    assert.throws(() => revisar({ partidas: [{ ...partida, respaldo: invalido }] }), /pesos enteros/);
    assert.throws(() => revisar({ partidas: [partida], liquidoDeclarado: invalido }), /pesos enteros/);
  }
  assert.throws(() => revisar({ partidas: [partida, { ...partida, propuesta: Number.MAX_SAFE_INTEGER }] }), /rango/);
  assert.throws(() => revisar({ partidas: [{ ...partida, tipo: "descuento", propuesta: Number.MAX_SAFE_INTEGER }], transcripcionCompleta: true, liquidoDeclarado: 2 }), /rango/);
});

test("el cálculo auxiliar valida la base y la precisión de los días del feriado", () => {
  for (const dias of ["", null, -1, "1,00001", "una semana"]) {
    assert.throws(() => estimarFeriadoFijo(750000, dias), /días indemnizables/);
  }
  for (const base of [0, null, -10, "750,00"]) {
    assert.throws(() => estimarFeriadoFijo(base, 1), /base mensual|pesos enteros/);
  }
});

test("un respaldo en cero no convierte la ausencia en una partida explícita", () => {
  const r = revisar({ partidas: [{ nombre: "Aviso", tipo: "haber", propuesta: null, respaldo: 0 }], transcripcionCompleta: true });
  assert.equal(r.resultados[0].estado, "ausenteConCero");
});

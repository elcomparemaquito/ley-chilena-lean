import assert from "node:assert/strict";
import test from "node:test";
import {
  BCN_URLS,
  CATALA_SOURCES,
  FERIADOS_CHILE,
  aniosComputablesArt163,
  calcularFiniquito,
  calcularPlazoChileno,
  simularIGC,
} from "../engine/calculadoras.js";

test("Engine embeds feriados_chile.json, Catala sources metadata, and valid BCN_URLS", () => {
  assert.ok(FERIADOS_CHILE.length >= 200);
  assert.ok(CATALA_SOURCES.length >= 3);
  assert.equal(BCN_URLS.ley20983, "https://www.bcn.cl/leychile/navegar?idNorma=1098384");
  for (const url of Object.values(BCN_URLS)) {
    assert.match(url, /^https:\/\/www\.bcn\.cl\/leychile\/navegar\?idNorma=\d+$/);
  }
});

test("Plazos: admin 5 dias desde 2026-12-08 (feriado 8 dic) vence 2026-12-15", () => {
  const res = calcularPlazoChileno({
    desde: "2026-12-08",
    regimen: "admin",
    dias: 5,
    notificacion: "directa",
    region: "nacional",
  });
  assert.equal(res.fecha_vencimiento, "2026-12-15");
  assert.equal(res.sabados_saltados, 1);
  assert.equal(res.domingos_saltados, 1);
  assert.equal(res.certificado.bcnUrl, "https://www.bcn.cl/leychile/navegar?idNorma=210676");
  assert.ok(res.certificado.pasos.length >= 4);
  assert.ok(res.certificado.justificacion_interna.length > 0);
  assert.ok(res.certificado.eleccion_hermeneutica.length > 0);
  assert.ok(res.certificado.cuestiones_criticas_walton.length >= 2);
});

test("Plazos: judicial CPC Art. 66 considera sabado habil", () => {
  const res = calcularPlazoChileno({
    desde: "2026-12-08",
    regimen: "judicial",
    dias: 5,
    notificacion: "directa",
    region: "nacional",
  });
  assert.equal(res.sabados_saltados, 0);
  assert.equal(res.fecha_vencimiento, "2026-12-14");
});

test("Plazos: feriados regionales Arica (7 jun) y Nuble (20 ago) coinciden con Lean 4", () => {
  const nuble = calcularPlazoChileno({
    desde: "2022-06-08",
    regimen: "judicial",
    dias: 60,
    notificacion: "directa",
    region: "nuble",
  });
  assert.equal(nuble.fecha_vencimiento, "2022-08-23");

  const arica = calcularPlazoChileno({
    desde: "2024-03-28",
    regimen: "tributario",
    dias: 90,
    notificacion: "carta-sii",
    region: "arica",
  });
  assert.equal(arica.fecha_vencimiento, "2024-08-14");
});

test("IGC: 100 UTA con 2 socios coincide exactamente con Lean 4 (12.60 vs 4.52 UTA)", () => {
  const res = simularIGC({ uta: 100, socios: 2 });
  assert.equal(res.impuesto_individual_uta, 12.6);
  assert.equal(res.impuesto_split_uta, 4.52);
  assert.equal(res.ahorro_uta, 8.08);
  assert.equal(res.tasa_marginal_porcentaje, 30.4);
  assert.ok(res.certificado.advertencias.some((w) => w.includes("NGA")));
});

test("IGC: Art. 52 bis letra b) aplica 40% sobre 150 UTA y credito 5% en otras rentas", () => {
  const general = simularIGC({ uta: 200, socios: 1, esAutoridadArt52Bis: false });
  const autoridad = simularIGC({
    uta: 200,
    socios: 1,
    esAutoridadArt52Bis: true,
    rentaFuncionPublicaUTA: 200,
  });
  assert.equal(autoridad.regimen, "Art. 52 bis letra b)");
  assert.equal(autoridad.tasa_marginal_porcentaje, 40);
  assert.ok(autoridad.impuesto_individual_uta > general.impuesto_individual_uta);

  const conOtras = simularIGC({
    uta: 400,
    socios: 1,
    esAutoridadArt52Bis: true,
    rentaFuncionPublicaUTA: 200,
  });
  const sinOtrasCredito = simularIGC({
    uta: 400,
    socios: 1,
    esAutoridadArt52Bis: true,
    rentaFuncionPublicaUTA: 400,
  });
  // 200 UTA otras rentas -> exceso 50 UTA * 5% = 2.50 UTA de credito
  assert.equal(Number((sinOtrasCredito.impuesto_individual_uta - conOtrasCredito(sinOtrasCredito, conOtras)).toFixed(2)), 2.5);
});

function conOtrasCredito(sinCred, conCred) {
  return conCred.impuesto_individual_uta;
}

test("Finiquito: 120 UF, 14 anios, Art. 161 sin aviso previo = 1377.00 UF exactos", () => {
  const res = calcularFiniquito({
    sueldoUF: 120,
    aniosCompletos: 14,
    mesesFraccion: 0,
    causal: "art161Necesidades",
    conAvisoPrevio: false,
    conTope11Anios: true,
  });
  assert.equal(res.sueldo_base_tope_uf, 90);
  assert.equal(res.anios_computables, 11);
  assert.equal(res.indemnizacion_anios_uf, 990);
  assert.equal(res.aviso_previo_uf, 90);
  assert.equal(res.recargo_porcentaje, 30);
  assert.equal(res.recargo_uf, 297);
  assert.equal(res.total_uf, 1377);
  assert.equal(res.certificado.bcnUrl, "https://www.bcn.cl/leychile/navegar?idNorma=207436");
});

test("Finiquito: Art. 163 inc. 1 requiere >= 1 anio completo (0 anios 7 meses -> 0; 1 anio 7 meses -> 2)", () => {
  assert.equal(aniosComputablesArt163(0, 7, true), 0);
  assert.equal(aniosComputablesArt163(1, 7, true), 2);
  const renuncia = calcularFiniquito({
    sueldoUF: 50,
    aniosCompletos: 5,
    causal: "renuncia",
  });
  assert.equal(renuncia.total_uf, 0);
});

// Generado por scripts/compile_catala_web.py
const TRAMOS_ART52 = Object.freeze([
  { desdeMilliUTA: 0, hastaMilliUTA: 13500, tasaDiezmilesimos: 0 },
  { desdeMilliUTA: 13500, hastaMilliUTA: 30000, tasaDiezmilesimos: 400 },
  { desdeMilliUTA: 30000, hastaMilliUTA: 50000, tasaDiezmilesimos: 800 },
  { desdeMilliUTA: 50000, hastaMilliUTA: 70000, tasaDiezmilesimos: 1350 },
  { desdeMilliUTA: 70000, hastaMilliUTA: 90000, tasaDiezmilesimos: 2300 },
  { desdeMilliUTA: 90000, hastaMilliUTA: 120000, tasaDiezmilesimos: 3040 },
  { desdeMilliUTA: 120000, hastaMilliUTA: 310000, tasaDiezmilesimos: 3500 },
  { desdeMilliUTA: 310000, hastaMilliUTA: null, tasaDiezmilesimos: 4000 },
]);

function calcularIGCEscalaExacta(rentaMilliUTA, tramos = TRAMOS_ART52) {
  let totalDiezMilesimos = 0;
  for (const t of tramos) {
    if (rentaMilliUTA <= t.desdeMilliUTA) continue;
    const tope = t.hastaMilliUTA === null ? rentaMilliUTA : Math.min(rentaMilliUTA, t.hastaMilliUTA);
    const baseTramo = tope - t.desdeMilliUTA;
    totalDiezMilesimos += baseTramo * t.tasaDiezmilesimos;
  }
  return totalDiezMilesimos;
}

function tasaMarginalIGC(rentaMilliUTA, tramos = TRAMOS_ART52) {
  for (const t of tramos) {
    if (t.hastaMilliUTA === null || rentaMilliUTA <= t.hastaMilliUTA) {
      return t.tasaDiezmilesimos;
    }
  }
  return 4000;
}

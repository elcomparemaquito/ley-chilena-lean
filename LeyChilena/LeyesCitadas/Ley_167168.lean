/-
  LeyChilena/LeyesCitadas/Ley_167168.lean
  Cuerpo normativo completo de REFORMA CONSTITUCIONAL QUE MODIFICA EL ARTICULO 30 DE LA CARTA FUNDAMENTAL, CON EL FIN DE ESTABLECER EL ESTATUTO DE LOS EX PRESIDENTES DE LA REPUBLICA (idNorma BCN: 167168).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/167168.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_167168

open LeyChilena.Kernel

/-- Referencia oficial BCN para REFORMA CONSTITUCIONAL QUE MODIFICA EL ARTICULO 30 DE LA CARTA FUNDAMENTAL, CON EL FIN DE ESTABLECER EL ESTATUTO DE LOS EX PRESIDENTES DE LA REPUBLICA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 167168
    nombreNorma := "REFORMA CONSTITUCIONAL QUE MODIFICA EL ARTICULO 30 DE LA CARTA FUNDAMENTAL, CON EL FIN DE ESTABLECER EL ESTATUTO DE LOS EX PRESIDENTES DE LA REPUBLICA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "''Artículo único.- Agréganse los siguientes incisos al artículo 30 de la Constitución Política de la República: ''El que haya desempeñado este cargo por el perí", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de REFORMA CONSTITUCIONAL QUE MODIFICA EL ARTICULO 30 DE LA CARTA FUNDAMENTAL, CON EL FIN DE ESTABLECER EL ESTATUTO DE LOS EX PRESIDENTES DE LA REPUBLICA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REFORMA CONSTITUCIONAL QUE MODIFICA EL ARTICULO 30 DE LA CARTA FUNDAMENTAL, CON EL FIN DE ESTABLECER EL ESTATUTO DE LOS EX PRESIDENTES DE LA REPUBLICA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 167168 := rfl

end LeyChilena.LeyesCitadas.Ley_167168

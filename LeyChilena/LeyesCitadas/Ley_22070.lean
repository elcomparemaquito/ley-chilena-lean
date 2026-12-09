/-
  LeyChilena/LeyesCitadas/Ley_22070.lean
  Cuerpo normativo completo de CRUCERO ESMERALDA (idNorma BCN: 22070).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/22070.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_22070

open LeyChilena.Kernel

/-- Referencia oficial BCN para CRUCERO ESMERALDA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 22070
    nombreNorma := "CRUCERO ESMERALDA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "UNICO", tituloLibro := "", estado := .vigente, resumen := "ARTICULO UNICO. Autorízase al Presidente de la República para vender el crucero Esmeralda, de la Marina de Guerra Nacional, por la suma de doscientas veinte mil", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de CRUCERO ESMERALDA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para CRUCERO ESMERALDA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 22070 := rfl

end LeyChilena.LeyesCitadas.Ley_22070

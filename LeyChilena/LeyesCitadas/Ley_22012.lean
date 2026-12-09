/-
  LeyChilena/LeyesCitadas/Ley_22012.lean
  Cuerpo normativo completo de SUPLEMENTOS (idNorma BCN: 22012).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/22012.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_22012

open LeyChilena.Kernel

/-- Referencia oficial BCN para SUPLEMENTOS. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 22012
    nombreNorma := "SUPLEMENTOS"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "UNICO", tituloLibro := "", estado := .vigente, resumen := "ARTICULO UNICO. Concédense los siguientes suplementos a los ítems i partidas del presupuesto del Ministerio de Marina que a continuacion se espresan: Tres mil c", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de SUPLEMENTOS. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para SUPLEMENTOS. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 22012 := rfl

end LeyChilena.LeyesCitadas.Ley_22012

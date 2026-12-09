/-
  LeyChilena/LeyesCitadas/Ley_21917.lean
  Cuerpo normativo completo de EMPRESTITOS MUNICIPALES (idNorma BCN: 21917).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/21917.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_21917

open LeyChilena.Kernel

/-- Referencia oficial BCN para EMPRESTITOS MUNICIPALES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 21917
    nombreNorma := "EMPRESTITOS MUNICIPALES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "UNICO", tituloLibro := "", estado := .vigente, resumen := "ARTICULO UNICO. Autorízase a las Municipalidades que a continuacion se espresan para levantar empréstitos hasta por las cantidades que en seguida se indican, co", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de EMPRESTITOS MUNICIPALES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para EMPRESTITOS MUNICIPALES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 21917 := rfl

end LeyChilena.LeyesCitadas.Ley_21917

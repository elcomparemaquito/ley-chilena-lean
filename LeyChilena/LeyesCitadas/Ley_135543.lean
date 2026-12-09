/-
  LeyChilena/LeyesCitadas/Ley_135543.lean
  Cuerpo normativo completo de Norma 135543 (idNorma BCN: 135543).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/135543.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_135543

open LeyChilena.Kernel

/-- Referencia oficial BCN para Norma 135543. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 135543
    nombreNorma := "Norma 135543"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- En atencion a los servicios prestados durante la época de la Independencia por el teniente coronel graduado, don Manuel Gregorio Quiroga, conc", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de Norma 135543. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para Norma 135543. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 135543 := rfl

end LeyChilena.LeyesCitadas.Ley_135543

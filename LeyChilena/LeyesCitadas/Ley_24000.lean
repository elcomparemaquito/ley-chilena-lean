/-
  LeyChilena/LeyesCitadas/Ley_24000.lean
  Cuerpo normativo completo de Lei núm. 3,476, que concede fondos para enviar una;Embajada al Brasil. (idNorma BCN: 24000).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/24000.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_24000

open LeyChilena.Kernel

/-- Referencia oficial BCN para Lei núm. 3,476, que concede fondos para enviar una;Embajada al Brasil.. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 24000
    nombreNorma := "Lei núm. 3,476, que concede fondos para enviar una;Embajada al Brasil."
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "Artículo único.- Autorízase al Presidente de la República para invertir hasta la suma de doscientos mil pesos ($ 200,000) en cubrir los gastos que demande el en", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de Lei núm. 3,476, que concede fondos para enviar una;Embajada al Brasil.. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para Lei núm. 3,476, que concede fondos para enviar una;Embajada al Brasil.. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 24000 := rfl

end LeyChilena.LeyesCitadas.Ley_24000

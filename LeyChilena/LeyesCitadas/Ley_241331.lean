/-
  LeyChilena/LeyesCitadas/Ley_241331.lean
  Cuerpo normativo completo de REFORMA CONSTITUCIONAL QUE INTRODUCE DIVERSAS MODIFICACIONES A LA CONSTITUCION POLITICA DE LA REPUBLICA (idNorma BCN: 241331).
  Total: 2 artículos (vigentes: 2, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/241331.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_241331

open LeyChilena.Kernel

/-- Referencia oficial BCN para REFORMA CONSTITUCIONAL QUE INTRODUCE DIVERSAS MODIFICACIONES A LA CONSTITUCION POLITICA DE LA REPUBLICA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 241331
    nombreNorma := "REFORMA CONSTITUCIONAL QUE INTRODUCE DIVERSAS MODIFICACIONES A LA CONSTITUCION POLITICA DE LA REPUBLICA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º: Introdúcense las siguientes modificaciones a la Constitución Política de la República: 1. Sustitúyese el artículo 3.º, por el siguiente: \"Artículo", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º. Autorízase al Presidente de la República para que, mediante decreto supremo, pueda dictar un texto refundido, coordinado y sistematizado de la Cons", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de REFORMA CONSTITUCIONAL QUE INTRODUCE DIVERSAS MODIFICACIONES A LA CONSTITUCION POLITICA DE LA REPUBLICA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REFORMA CONSTITUCIONAL QUE INTRODUCE DIVERSAS MODIFICACIONES A LA CONSTITUCION POLITICA DE LA REPUBLICA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 241331 := rfl

end LeyChilena.LeyesCitadas.Ley_241331

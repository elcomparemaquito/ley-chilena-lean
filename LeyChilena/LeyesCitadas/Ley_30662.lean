/-
  LeyChilena/LeyesCitadas/Ley_30662.lean
  Cuerpo normativo completo de MODIFICA ARTICULO 25 DE LA CONSTITUCION POLITICA DE
LA REPUBLICA (idNorma BCN: 30662).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/30662.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_30662

open LeyChilena.Kernel

/-- Referencia oficial BCN para MODIFICA ARTICULO 25 DE LA CONSTITUCION POLITICA DE
LA REPUBLICA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 30662
    nombreNorma := "MODIFICA ARTICULO 25 DE LA CONSTITUCION POLITICA DE LA REPUBLICA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Sustitúyese, en el inciso segundo del artículo 25 de la Constitución Política de la República, la expresión \"ocho\" por \"seis\".\".", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de MODIFICA ARTICULO 25 DE LA CONSTITUCION POLITICA DE
LA REPUBLICA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para MODIFICA ARTICULO 25 DE LA CONSTITUCION POLITICA DE
LA REPUBLICA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 30662 := rfl

end LeyChilena.LeyesCitadas.Ley_30662

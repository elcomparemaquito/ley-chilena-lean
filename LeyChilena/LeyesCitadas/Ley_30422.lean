/-
  LeyChilena/LeyesCitadas/Ley_30422.lean
  Cuerpo normativo completo de MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA (idNorma BCN: 30422).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/30422.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_30422

open LeyChilena.Kernel

/-- Referencia oficial BCN para MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 30422
    nombreNorma := "MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense las siguientes modificaciones a la Constitución Política de la República: 1.- Sustitúyese el inciso tercero del artículo 9° por e", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 30422 := rfl

end LeyChilena.LeyesCitadas.Ley_30422

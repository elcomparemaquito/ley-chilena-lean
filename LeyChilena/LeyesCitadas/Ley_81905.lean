/-
  LeyChilena/LeyesCitadas/Ley_81905.lean
  Cuerpo normativo completo de REFORMA CONSTITUCIONAL RELATIVA AL PODER JUDICIAL (idNorma BCN: 81905).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/81905.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_81905

open LeyChilena.Kernel

/-- Referencia oficial BCN para REFORMA CONSTITUCIONAL RELATIVA AL PODER JUDICIAL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 81905
    nombreNorma := "REFORMA CONSTITUCIONAL RELATIVA AL PODER JUDICIAL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense en la Constitución Política de la República las siguientes modificaciones: 1.- Sustitúyese el número 14º del artículo 32, por el", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de REFORMA CONSTITUCIONAL RELATIVA AL PODER JUDICIAL. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REFORMA CONSTITUCIONAL RELATIVA AL PODER JUDICIAL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 81905 := rfl

end LeyChilena.LeyesCitadas.Ley_81905

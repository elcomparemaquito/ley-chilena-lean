/-
  LeyChilena/LeyesCitadas/Ley_76752.lean
  Cuerpo normativo completo de REFORMA CONSTITUCIONAL SOBRE ADMINISTRACION COMUNAL (idNorma BCN: 76752).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/76752.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_76752

open LeyChilena.Kernel

/-- Referencia oficial BCN para REFORMA CONSTITUCIONAL SOBRE ADMINISTRACION COMUNAL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 76752
    nombreNorma := "REFORMA CONSTITUCIONAL SOBRE ADMINISTRACION COMUNAL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense las siguientes modificaciones a la Constitución Política: 1.- Sustitúyese el número 2º, del inciso cuarto, del artículo 62, por e", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de REFORMA CONSTITUCIONAL SOBRE ADMINISTRACION COMUNAL. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REFORMA CONSTITUCIONAL SOBRE ADMINISTRACION COMUNAL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 76752 := rfl

end LeyChilena.LeyesCitadas.Ley_76752

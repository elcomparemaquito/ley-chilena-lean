/-
  LeyChilena/LeyesCitadas/Ley_30839.lean
  Cuerpo normativo completo de MODIFICA EL D.F.L. N° 458, DE 1975, LEY GENERAL DE
URBANISMO Y CONSTRUCCIONES, ESTABLECIENDO NORMAS
RELATIVAS A LA CALIDAD DE LA CONSTRUCCION (idNorma BCN: 30839).
  Total: 2 artículos (vigentes: 1, derogados: 0, transitorios: 1).
  Generado automáticamente desde `data/corpus/30839.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_30839

open LeyChilena.Kernel

/-- Referencia oficial BCN para MODIFICA EL D.F.L. N° 458, DE 1975, LEY GENERAL DE
URBANISMO Y CONSTRUCCIONES, ESTABLECIENDO NORMAS
RELATIVAS A LA CALIDAD DE LA CONSTRUCCION. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 30839
    nombreNorma := "MODIFICA EL D.F.L. N° 458, DE 1975, LEY GENERAL DE URBANISMO Y CONSTRUCCIONES, ESTABLECIENDO NORMAS RELATIVAS A LA CALIDAD DE LA CONSTRUCCION"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense las siguientes modificaciones en el decreto con fuerza de ley N° 458, de 1975, Ley General de Urbanismo y Construcciones: 1) Reem", citasNormas := [458, 18287] },
  { numero := "transitorio", tituloLibro := "", estado := .transitorio, resumen := "Artículo transitorio.- La presente ley comenzará a regir noventa días después de su publicación. Las modificaciones que se introducen por esta ley al decreto co", citasNormas := [458] }
]

/-- Arreglo completo de los 2 artículos de MODIFICA EL D.F.L. N° 458, DE 1975, LEY GENERAL DE
URBANISMO Y CONSTRUCCIONES, ESTABLECIENDO NORMAS
RELATIVAS A LA CALIDAD DE LA CONSTRUCCION. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para MODIFICA EL D.F.L. N° 458, DE 1975, LEY GENERAL DE
URBANISMO Y CONSTRUCCIONES, ESTABLECIENDO NORMAS
RELATIVAS A LA CALIDAD DE LA CONSTRUCCION. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 30839 := rfl

end LeyChilena.LeyesCitadas.Ley_30839

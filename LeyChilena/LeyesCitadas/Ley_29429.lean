/-
  LeyChilena/LeyesCitadas/Ley_29429.lean
  Cuerpo normativo completo de DECLARA QUE LAS ACTAS QUE INDICA TENDRAN EL MERITO
QUE SEÑALA, PARA LOS EFECTOS DE LA LEGITIMACION DE UN
HIJO O EL RECONOCIMIENTO DE HIJO NATURAL (idNorma BCN: 29429).
  Total: 2 artículos (vigentes: 0, derogados: 2, transitorios: 0).
  Generado automáticamente desde `data/corpus/29429.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_29429

open LeyChilena.Kernel

/-- Referencia oficial BCN para DECLARA QUE LAS ACTAS QUE INDICA TENDRAN EL MERITO
QUE SEÑALA, PARA LOS EFECTOS DE LA LEGITIMACION DE UN
HIJO O EL RECONOCIMIENTO DE HIJO NATURAL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 29429
    nombreNorma := "DECLARA QUE LAS ACTAS QUE INDICA TENDRAN EL MERITO QUE SEÑALA, PARA LOS EFECTOS DE LA LEGITIMACION DE UN HIJO O EL RECONOCIMIENTO DE HIJO NATURAL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .derogado, resumen := "Artículo 1°.- Las declaraciones que, en cualquier época, se efectúen con el objeto de legitimar a un hijo o de reconocer a un hijo natural, y que consten en un", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .derogado, resumen := "Artículo 2°.- Un reglamento señalará los resguardos que habrán de tomar los oficiales civiles a fin de cerciorarse de la identidad de las personas que efectúen", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de DECLARA QUE LAS ACTAS QUE INDICA TENDRAN EL MERITO
QUE SEÑALA, PARA LOS EFECTOS DE LA LEGITIMACION DE UN
HIJO O EL RECONOCIMIENTO DE HIJO NATURAL. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para DECLARA QUE LAS ACTAS QUE INDICA TENDRAN EL MERITO
QUE SEÑALA, PARA LOS EFECTOS DE LA LEGITIMACION DE UN
HIJO O EL RECONOCIMIENTO DE HIJO NATURAL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 29429 := rfl

end LeyChilena.LeyesCitadas.Ley_29429

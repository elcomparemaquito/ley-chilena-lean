/-
  LeyChilena/LeyesCitadas/Ley_1186023.lean
  Cuerpo normativo completo de REEMPLAZA EL ARTICULO 249 DEL CODIGO DE PROCEDIMIENTO CIVIL (idNorma BCN: 1186023).
  Total: 3 artículos (vigentes: 3, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/1186023.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1186023

open LeyChilena.Kernel

/-- Referencia oficial BCN para REEMPLAZA EL ARTICULO 249 DEL CODIGO DE PROCEDIMIENTO CIVIL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1186023
    nombreNorma := "REEMPLAZA EL ARTICULO 249 DEL CODIGO DE PROCEDIMIENTO CIVIL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "ARTÍCULO 1.o Reemplázase el artículo 249 de Código de Procedimiento Civil, por el siguiente: \"Artículo 249.- Todas las multas que este Código establece o autori", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Art. 2.o La Contraloría General de la República y las Tesorerías llevarán una cuenta especial de las multas a que se refiere la presente ley. El Reglamento dete", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Art. 3.o Esta ley regirá desde la fecha de su publicación en el Diario Oficial.", citasNormas := [] }
]

/-- Arreglo completo de los 3 artículos de REEMPLAZA EL ARTICULO 249 DEL CODIGO DE PROCEDIMIENTO CIVIL. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REEMPLAZA EL ARTICULO 249 DEL CODIGO DE PROCEDIMIENTO CIVIL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 3
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 3 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1186023 := rfl

end LeyChilena.LeyesCitadas.Ley_1186023

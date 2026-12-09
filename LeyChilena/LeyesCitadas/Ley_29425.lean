/-
  LeyChilena/LeyesCitadas/Ley_29425.lean
  Cuerpo normativo completo de CONCEDE PERSONALIDAD JURIDICA A LOS SERVICIOS DE ASISTENCIA JURIDICA QUE SE INDICAN EN LAS REGIONES QUE SE SEÑALAN (idNorma BCN: 29425).
  Total: 9 artículos (vigentes: 7, derogados: 1, transitorios: 1).
  Generado automáticamente desde `data/corpus/29425.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_29425

open LeyChilena.Kernel

/-- Referencia oficial BCN para CONCEDE PERSONALIDAD JURIDICA A LOS SERVICIOS DE ASISTENCIA JURIDICA QUE SE INDICAN EN LAS REGIONES QUE SE SEÑALAN. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 29425
    nombreNorma := "CONCEDE PERSONALIDAD JURIDICA A LOS SERVICIOS DE ASISTENCIA JURIDICA QUE SE INDICAN EN LAS REGIONES QUE SE SEÑALAN"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- Los consultorios creados en conformidad con lo dispuesto en la letra ñ) del artículo 12 de la ley N° 4.409 y reglamentados en el Título V del decr", citasNormas := [4409] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°- Dichas corporaciones gozarán de personalidad jurídica, tendrán patrimonio propio y no perseguirán fines de lucro. Su finalidad será prestar asisten", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°- Facúltase al Presidente de la República para que dentro del plazo de un año, y por decreto expedido a través del Ministerio de Justicia apruebe los", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .derogado, resumen := "Artículo 4°.- DEROGADO", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°- Derógase la letra ñ) del artículo 12 de la ley N° 4.409.", citasNormas := [4409] },
  { numero := "#6", tituloLibro := "", estado := .transitorio, resumen := "ARTICULOS TRANSITORIOS", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- Durante el período anterior a la vigencia de los estatutos de las corporaciones señaladas en el artículo 1°, la dirección superior y representació", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°- En tanto no se dicte la ley a que se refiere el N° 5 del artículo 523 del Código Orgánico de Tribunales, los requisitos, forma y aprobación de la p", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°- La subvención que el ítem 10/01/00/25/31/001 del Presupuesto vigente otorga al Colegio de Abogados para los gastos del funcionamiento de los Servic", citasNormas := [] }
]

/-- Arreglo completo de los 9 artículos de CONCEDE PERSONALIDAD JURIDICA A LOS SERVICIOS DE ASISTENCIA JURIDICA QUE SE INDICAN EN LAS REGIONES QUE SE SEÑALAN. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para CONCEDE PERSONALIDAD JURIDICA A LOS SERVICIOS DE ASISTENCIA JURIDICA QUE SE INDICAN EN LAS REGIONES QUE SE SEÑALAN. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 9
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 9 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 29425 := rfl

end LeyChilena.LeyesCitadas.Ley_29425

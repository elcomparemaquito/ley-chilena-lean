/-
  LeyChilena/LeyesCitadas/Ley_70549.lean
  Cuerpo normativo completo de ESTABLECE NORMAS SOBRE SANEAMIENTO DE VICIOS DE NULIDAD DE SOCIEDADES Y MODIFICA CODIGO DE COMERCIO Y OTROS CUERPOS LEGALES (idNorma BCN: 70549).
  Total: 16 artículos (vigentes: 16, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/70549.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_70549

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NORMAS SOBRE SANEAMIENTO DE VICIOS DE NULIDAD DE SOCIEDADES Y MODIFICA CODIGO DE COMERCIO Y OTROS CUERPOS LEGALES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 70549
    nombreNorma := "ESTABLECE NORMAS SOBRE SANEAMIENTO DE VICIOS DE NULIDAD DE SOCIEDADES Y MODIFICA CODIGO DE COMERCIO Y OTROS CUERPOS LEGALES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º.- La nulidad derivada de vicios formales, que afecte la constitución o modificación de una sociedad, puede ser saneada del modo que se señala en es", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- El saneamiento del vicio de nulidad producirá efecto retroactivo a la fecha de las escrituras públicas o de la protocolización aludidas, según cor", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Quedará saneada la nulidad a que se refiere el artículo 1º, una vez que se cumplan los siguientes requisitos: a) Que se otorgue una escritura públ", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- El extracto de la escritura de saneamiento deberá contener: a) La fecha de la escritura extractada y el nombre y domicilio del notario ante el cua", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- No obstante lo dispuesto en los artículos anteriores, el saneamiento de la nulidad originada por vicios formales, que afecte a sociedades regidas", citasNormas := [18046] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- La nulidad de la constitución o modificación de una sociedad, derivada de omisiones de que adolezca el extracto inscrito o publicado, o de contrad", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- El saneamiento que establece esta ley podrá practicarse aun después de que la nulidad haya sido hecha valer en juicio, pero antes de que quede eje", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- La alegación de que una sociedad o su modificación es nula por afectarle un vicio de carácter formal, será desestimada si no se acredita en el pro", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º.- No constituyen vicios formales de nulidad de una sociedad o de sus modificaciones y por lo tanto, no requieren ser saneados, los siguientes errore", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- No podrá alegarse en juicio la nulidad fundada en vicios formales que afecten la constitución o modificación de una sociedad, una vez que ésta se", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Introdúcense al Código de Comercio las siguientes modificaciones: a) Agréganse los siguientes artículos 355 y 355 A: \"Artículo 355. Si en la escri", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Reemplázase el artículo 3º de la ley Nº 3.918, por el siguiente: \"Artículo 3º.- Un extracto de la escritura social, o de modificación o que deje c", citasNormas := [3918] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Introdúcense en la ley Nº 18.046 las siguientes modificaciones: a) Agrégase al inciso primero del artículo 3º, en punto seguido (.), la siguiente", citasNormas := [18046] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Esta ley entrará en vigencia una vez que transcurran treinta días contados desde su publicación en el Diario Oficial.", citasNormas := [] },
  { numero := "#15", tituloLibro := "", estado := .vigente, resumen := "Artículos transitorios Artículo 1º.- Las disposiciones de esta ley sobre saneamiento se aplicarán a los actos de constitución o de reforma de sociedades, no obs", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- La insuficiencia del capital suscrito o pagado, a que se refiere el inciso segundo del artículo 11 de la ley Nº 18.046, de que padezca una socieda", citasNormas := [18046] }
]

/-- Arreglo completo de los 16 artículos de ESTABLECE NORMAS SOBRE SANEAMIENTO DE VICIOS DE NULIDAD DE SOCIEDADES Y MODIFICA CODIGO DE COMERCIO Y OTROS CUERPOS LEGALES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NORMAS SOBRE SANEAMIENTO DE VICIOS DE NULIDAD DE SOCIEDADES Y MODIFICA CODIGO DE COMERCIO Y OTROS CUERPOS LEGALES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 16
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 16 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 70549 := rfl

end LeyChilena.LeyesCitadas.Ley_70549

/-
  LeyChilena/LeyesCitadas/Ley_29544.lean
  Cuerpo normativo completo de ESTABLECE NORMAS SOBRE COMPARECENCIA EN JUICIO Y MODIFICA LOS ARTICULOS 4° DEL CODIGO DE PROCEDIMIENTO CIVIL Y 523 DEL CODIGO ORGANICO DE TRIBUNALES (idNorma BCN: 29544).
  Total: 11 artículos (vigentes: 11, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/29544.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_29544

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NORMAS SOBRE COMPARECENCIA EN JUICIO Y MODIFICA LOS ARTICULOS 4° DEL CODIGO DE PROCEDIMIENTO CIVIL Y 523 DEL CODIGO ORGANICO DE TRIBUNALES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 29544
    nombreNorma := "ESTABLECE NORMAS SOBRE COMPARECENCIA EN JUICIO Y MODIFICA LOS ARTICULOS 4° DEL CODIGO DE PROCEDIMIENTO CIVIL Y 523 DEL CODIGO ORGANICO DE TRIBUNALES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- La primera presentación de cada parte o interesado en asuntos contenciosos o no contenciosos ante cualquier tribunal de la República, sea ordinari", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- Ninguna persona, salvo en los casos de excepción contemplados en este artículo, o cuando la ley exija la intervención personal de la parte, podrá", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°.- El que sin ser abogado ejecutare cualquiera de los actos a que esta ley se refiere, incurrirá en la pena de reclusión menor en su grado mínimo a m", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°.- Ningún secretario, o jefe de la unidad administrativa a cargo de la administración de causas de un juzgado de garantía o tribunal de juicio oral e", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°.- Los procuradores del número deberán limitarse estrictamente a los términos de su mandato y no les será lícito hacer acto alguno de abogados, salvo", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°.- Los notarios, archiveros y conservadores y los empleados de estos funcionarios no podrán encargarse de ninguna clase de gestiones ante los tribuna", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7°.- Los servicios de la administración del Estado y las entidades privadas en que el Estado tenga aporte o participación mayoritarios, no podrán negar", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8°.- Las normas de la presente ley no modifican ni alteran las demás reglas contempladas en los Códigos de Procedimiento Civil, Procedimiento Penal, Or", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9°.- Sólo podrán denunciar infracciones a esta ley, las partes, los funcionarios judiciales, los abogados habilitados para el ejercicio de la profesión", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Reemplázase el artículo 4° del Código de Procedimiento Civil por el siguiente: \"Artículo 4°.- Toda persona que deba comparecer en juicio a su prop", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Suprímese en el inciso segundo del N° 4 del artículo 523 del Código Orgánico de Tribunales la oración \"con el mismo objeto, pedirá informe al Cons", citasNormas := [] }
]

/-- Arreglo completo de los 11 artículos de ESTABLECE NORMAS SOBRE COMPARECENCIA EN JUICIO Y MODIFICA LOS ARTICULOS 4° DEL CODIGO DE PROCEDIMIENTO CIVIL Y 523 DEL CODIGO ORGANICO DE TRIBUNALES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NORMAS SOBRE COMPARECENCIA EN JUICIO Y MODIFICA LOS ARTICULOS 4° DEL CODIGO DE PROCEDIMIENTO CIVIL Y 523 DEL CODIGO ORGANICO DE TRIBUNALES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 11
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 11 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 29544 := rfl

end LeyChilena.LeyesCitadas.Ley_29544

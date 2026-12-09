/-
  LeyChilena/LeyesCitadas/Ley_25411.lean
  Cuerpo normativo completo de FIJA LA PLANTA Y SUELDOS DEL PERSONAL DEL REGISTRO
CIVIL (idNorma BCN: 25411).
  Total: 18 artículos (vigentes: 18, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/25411.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_25411

open LeyChilena.Kernel

/-- Referencia oficial BCN para FIJA LA PLANTA Y SUELDOS DEL PERSONAL DEL REGISTRO
CIVIL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 25411
    nombreNorma := "FIJA LA PLANTA Y SUELDOS DEL PERSONAL DEL REGISTRO CIVIL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1.° La planta y sueldos anuales del personal del Registro Civil, serán los siguientes: Dirección General 1 Conservador que deberá ser abogado (grado 1°", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Art. 2° El personal del Registro Civil percibirá, además de los sueldos indicados, la gratificación de zona de que disfruta el personal de la Administración Púb", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Art. 3° Fíjase en un mínimo de seiscientos pesos ($ 600) anuales, y en un máximo de veinte por ciento (20%) del sueldo de Oficial Civil, el monto de la asignaci", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Art. 4° El personal que por traslado o destinación deba cambiar de ciudad de residencia, tendrá derecho a una asignación de traslado equivalente a un mes de sue", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Art. 5° El personal del Registro Civil no podrá cobrar remuneración alguna por las actuaciones que la ley le encomienda, excepto en los matrimonios a domicilio", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6° Para ingresar como empleado en los Servicios de Identificación y Registro Civil se requerirá, fuera de los requisitos exigidos por el Estatuto Admin", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Art. 7° El nombramiento, remoción y destinación del personal del Registro Civil, se hará en conformidad a las reglas del Estatuto Administrativo.", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8° El Director General del Registro Civil Nacional podrá, de oficio, ordenar que se practique la subinscripción de sentencias judiciales o de instrumen", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Art. 9° Los Oficiales del Registro Civil e Identificación que desempeñen funciones de notario, conforme a lo establecido en el artículo 86° de la ley 4.808, de", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Art. 10. Los actos y contratos que a continuación se expresan y en que intervenga el servicio del Registro Civil, pagarán el impuesto de estampillas o papel sel", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Art. 11. Los impuestos fijados en esta ley para las inscripciones o subinscripciones se pagarán en los registros originales.", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Art. 12. Se declaran exentas de todo impuesto las siguientes actuaciones en el Registro Civil: 1°) Las libretas de matrimonio que se otorguen a los contrayentes", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13. Derógase el N.o 3 del artículo 496 del Código Penal.", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Art. 14. Esta ley regirá desde la fecha de su publicación en el \"Diario Oficial\".", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1° No estarán sujetas a los impuestos establecidos en esta ley las anotaciones o subinscripciones en los registros originales que a la fecha de la vige", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Art. 2° Respecto de las escrituras públicas o sentencias judiciales otorgadas o dictadas con anterioridad a la presente ley, se contará el plazo de un año para", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Art. 3° Los empleados del Registro Civil que hubieren cesado en sus funciones con posterioridad al 1° de enero de 1939, tendrán derecho a que se les reajusten l", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Art. 4° Se faculta al Presidente de la República para refundir en un solo texto las disposiciones de la presente ley con las de la ley N° 4,808, y con el decret", citasNormas := [4, 2] }
]

/-- Arreglo completo de los 18 artículos de FIJA LA PLANTA Y SUELDOS DEL PERSONAL DEL REGISTRO
CIVIL. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para FIJA LA PLANTA Y SUELDOS DEL PERSONAL DEL REGISTRO
CIVIL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 18
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 18 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 25411 := rfl

end LeyChilena.LeyesCitadas.Ley_25411

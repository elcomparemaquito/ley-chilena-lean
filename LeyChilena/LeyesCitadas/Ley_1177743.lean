/-
  LeyChilena/LeyesCitadas/Ley_1177743.lean
  Cuerpo normativo completo de ESTABLECE NORMAS SOBRE DELITOS INFORMÁTICOS, DEROGA LA LEY N° 19.223 Y MODIFICA OTROS CUERPOS LEGALES CON EL OBJETO DE ADECUARLOS AL CONVENIO DE BUDAPEST (idNorma BCN: 1177743).
  Total: 24 artículos (vigentes: 22, derogados: 2, transitorios: 0).
  Generado automáticamente desde `data/corpus/1177743.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1177743

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NORMAS SOBRE DELITOS INFORMÁTICOS, DEROGA LA LEY N° 19.223 Y MODIFICA OTROS CUERPOS LEGALES CON EL OBJETO DE ADECUARLOS AL CONVENIO DE BUDAPEST. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1177743
    nombreNorma := "ESTABLECE NORMAS SOBRE DELITOS INFORMÁTICOS, DEROGA LA LEY N° 19.223 Y MODIFICA OTROS CUERPOS LEGALES CON EL OBJETO DE ADECUARLOS AL CONVENIO DE BUDAPEST"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- Ataque a la integridad de un sistema informático. El que obstaculice o impida el normal funcionamiento, total o parcial, de un sistema informático", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- Acceso ilícito. El que, sin autorización o excediendo la autorización que posea y superando barreras técnicas o medidas tecnológicas de seguridad,", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°.- Interceptación ilícita. El que indebidamente intercepte, interrumpa o interfiera, por medios técnicos, la transmisión no pública de información en", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°.- Ataque a la integridad de los datos informáticos. El que indebidamente altere, dañe o suprima datos informáticos, será castigado con presidio meno", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°.- Falsificación informática. El que indebidamente introduzca, altere, dañe o suprima datos informáticos con la intención de que sean tomados como au", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°.- Receptación de datos informáticos. El que conociendo su origen o no pudiendo menos que conocerlo comercialice, transfiera o almacene con el mismo", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7°.- Fraude informático. El que, causando perjuicio a otro, con la finalidad de obtener un beneficio económico para sí o para un tercero, manipule un s", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Abuso de los dispositivos. El que para la perpetración de los delitos previstos en los artículos 1° a 4° de esta ley o de las conductas señaladas", citasNormas := [20009] },
  { numero := "9", tituloLibro := "", estado := .derogado, resumen := "Artículo 9°.- Derogado.", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Circunstancias agravantes. Constituyen circunstancias agravantes de los delitos de que trata esta ley: 1) Cometer el delito abusando de una posici", citasNormas := [18700] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Sin perjuicio de las reglas contenidas en el Código Procesal Penal, las investigaciones a que dieren lugar los delitos previstos en esta ley tambi", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Cuando la investigación de los delitos contemplados en los artículos 1°, 2°, 3°, 4°, 5° y 7° de esta ley lo hiciere imprescindible y existieren fu", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Sin perjuicio de las reglas generales, caerán especialmente en comiso los instrumentos de los delitos penados en esta ley, los efectos que de ello", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Sin perjuicio de las reglas generales, los antecedentes de investigación que se encuentren en formato electrónico y estén contenidos en documentos", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Para efectos de esta ley, se entenderá por: a) Datos informáticos: Toda representación de hechos, información o conceptos expresados en cualquier", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .derogado, resumen := "Artículo 16.- Derogado.", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- Sin perjuicio de lo dispuesto en el artículo primero transitorio de esta ley, derógase la ley N° 19.223. Toda referencia legal o reglamentaria a d", citasNormas := [19223] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Modifícase el Código Procesal Penal en el siguiente sentido: 1) Agrégase el siguiente artículo 218 bis, nuevo: \"Artículo 218 bis.- Preservación pr", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- Intercálase, en el literal a) del inciso primero del artículo 27 de la ley N° 19.913, que crea la Unidad de Análisis Financiero y modifica diversa", citasNormas := [19913] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- Agrégase, en el inciso primero del artículo 36 B de la ley N° 18.168, General de Telecomunicaciones, la siguiente letra f), nueva: \"f) Los que vul", citasNormas := [18168] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Modifícase la ley N° 20.393, que establece la responsabilidad penal de las personas jurídicas en los delitos de lavado de activos, financiamiento", citasNormas := [20393] },
  { numero := "primero", tituloLibro := "", estado := .vigente, resumen := "Artículo primero.- Los hechos perpetrados con anterioridad a la entrada en vigor de la presente ley, así como las penas y las demás consecuencias que correspond", citasNormas := [] },
  { numero := "segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo segundo.- El artículo 18 de la presente ley comenzará a regir transcurridos seis meses desde la publicación en el Diario Oficial de un reglamento dicta", citasNormas := [] },
  { numero := "tercero", tituloLibro := "", estado := .vigente, resumen := "Artículo tercero.- Los artículos 19 y 21 comenzarán a regir transcurridos seis meses desde la publicación de la presente ley en el Diario Oficial.\".", citasNormas := [] }
]

/-- Arreglo completo de los 24 artículos de ESTABLECE NORMAS SOBRE DELITOS INFORMÁTICOS, DEROGA LA LEY N° 19.223 Y MODIFICA OTROS CUERPOS LEGALES CON EL OBJETO DE ADECUARLOS AL CONVENIO DE BUDAPEST. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NORMAS SOBRE DELITOS INFORMÁTICOS, DEROGA LA LEY N° 19.223 Y MODIFICA OTROS CUERPOS LEGALES CON EL OBJETO DE ADECUARLOS AL CONVENIO DE BUDAPEST. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 24
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 24 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1177743 := rfl

end LeyChilena.LeyesCitadas.Ley_1177743

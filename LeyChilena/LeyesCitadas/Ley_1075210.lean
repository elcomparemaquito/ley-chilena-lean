/-
  LeyChilena/LeyesCitadas/Ley_1075210.lean
  Cuerpo normativo completo de CREA EL ACUERDO DE UNIÓN CIVIL (idNorma BCN: 1075210).
  Total: 50 artículos (vigentes: 49, derogados: 1, transitorios: 0).
  Generado automáticamente desde `data/corpus/1075210.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1075210

open LeyChilena.Kernel

/-- Referencia oficial BCN para CREA EL ACUERDO DE UNIÓN CIVIL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1075210
    nombreNorma := "CREA EL ACUERDO DE UNIÓN CIVIL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1°.- El acuerdo de unión civil es un contrato celebrado entre dos personas que comparten un hogar, con el propósito de regular los efectos jurídicos d", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- El acuerdo generará para los convivientes civiles los derechos y obligaciones que establece la presente ley.", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°.- El acuerdo no podrá sujetarse a plazo, condición, modo ni gravamen alguno. Tampoco podrá prometerse su celebración.", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°.- Entre un conviviente civil y los consanguíneos de la persona con la que está unida por un acuerdo de unión civil existirá, mientras éste se encuen", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°.- El acuerdo de unión civil se celebrará en el Servicio de Registro Civil e Identificación, ante cualquier oficial, quien levantará acta de todo lo", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°.- El acta levantada por el oficial del Registro Civil, a que se refiere el artículo anterior, se inscribirá en un registro especial que llevará el S", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7°.- Para la validez de este contrato será necesario que los contrayentes sean mayores de edad y tengan la libre administración de sus bienes. No obsta", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8°.- Será necesario, además, que los contrayentes hayan consentido libre y espontáneamente en celebrarlo. Se entenderá que falta el consentimiento libr", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9°.- No podrán celebrar este contrato entre sí los ascendientes y descendientes por consanguinidad o afinidad, ni los colaterales por consanguinidad en", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- La persona que, teniendo la patria potestad de un hijo o la guarda de otra, quiera celebrar un acuerdo de unión civil, deberá sujetarse a lo presc", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .derogado, resumen := "Artículo 11.- Derogado.", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Los acuerdos de unión civil o contratos equivalentes, no constitutivos de matrimonio, que regulen la vida afectiva en común de dos personas del mi", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Los convivientes civiles que hayan celebrado el acuerdo o contrato de unión equivalente en territorio extranjero se considerarán separados de bien", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Los convivientes civiles se deberán ayuda mutua. Asimismo, estarán obligados a solventar los gastos generados por su vida en común, de conformidad", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Los convivientes civiles conservarán la propiedad, goce y administración de los bienes adquiridos a cualquier título antes de la celebración del c", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- Cada conviviente civil será heredero intestado y legitimario del otro y concurrirá en su sucesión de la misma forma y gozará de los mismos derecho", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- El conviviente civil sobreviviente podrá ser desheredado por cualquiera de las tres primeras causas de desheredamiento indicadas en el artículo 12", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Los derechos sucesorios y la condición de legitimario que esta ley otorga al conviviente civil sobreviviente sólo tendrán lugar si el acuerdo de u", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- El conviviente civil sobreviviente tendrá también el derecho de adjudicación preferente que la regla 10ª del artículo 1337 del Código Civil otorga", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- El conviviente civil tendrá legitimación activa para reclamar las indemnizaciones derivadas de los perjuicios a que hubiere lugar por el hecho ilí", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Para efectos de la presunción de paternidad, en caso de convivientes civiles de distinto sexo se estará a las normas que la regulan en el artículo", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- Deberá conocer de los asuntos a que se refiere el artículo 8º de la Ley N° 19.968, que se promuevan entre los convivientes civiles, el juez con co", citasNormas := [19968] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- Todas las inhabilidades, incompatibilidades y prohibiciones que las leyes y reglamentos establecen respecto de los cónyuges se harán extensivas, d", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Las leyes y reglamentos que hacen alusión a los convivientes, sea con esta expresión u otras que puedan entenderse referidas a ellos, serán igualm", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- Lo dispuesto en el inciso primero del artículo 450 y en el número 1º del artículo 462, ambos del Código Civil, será aplicable a los convivientes c", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- El acuerdo de unión civil terminará: a) Por muerte natural de uno de los convivientes civiles. b) Por muerte presunta de uno de los convivientes c", citasNormas := [19947] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- Si como consecuencia de haberse dedicado al cuidado de los hijos o a las labores propias del hogar común, uno de los convivientes civiles no pudo", citasNormas := [19947] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- El término del acuerdo de unión civil pondrá fin a todas las obligaciones y derechos cuya titularidad y ejercicio deriven de la vigencia del contr", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- Para los efectos del Régimen Público de Salud y del Sistema Privado de Salud, contemplado en los Libros II y III, respectivamente, del decreto con", citasNormas := [1, 2763] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Introdúcense, en el decreto ley Nº 3.500, del Ministerio del Trabajo y Previsión Social, de 1980, que establece el nuevo sistema de pensiones, las", citasNormas := [3500] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Introdúcense las siguientes modificaciones en la ley Nº 20.255, que establece la reforma previsional: i) Reemplázase la letra a) del inciso primer", citasNormas := [20255] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- Introdúcense, en el decreto con fuerza de ley N° 29, del Ministerio de Hacienda, promulgado el año 2004 y publicado el año 2005, que fija el texto", citasNormas := [29, 18834] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- Introdúcense, en la ley Nº 18.883, que aprueba el Estatuto Administrativo para Funcionarios Municipales, las siguientes enmiendas: i) Reemplázase", citasNormas := [18883] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- Efectúanse, en el Código de Procedimiento Civil, las siguientes modificaciones: i) Agrégase, en el número 4° del inciso primero del artículo 165,", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- Introdúcense las siguientes enmiendas en el Código Orgánico de Tribunales: i) Modifícase el artículo 195 del modo que sigue: a) Sustitúyese el núm", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- Agrégase, en el inciso primero del artículo 30 de la ley Nº 20.000, que sanciona el tráfico ilícito de estupefacientes y sustancias sicotrópicas,", citasNormas := [20000] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- Sustitúyese el artículo 1º de la ley Nº 20.340, que regula los actos y contratos que se pueden celebrar respecto de viviendas adquiridas con el re", citasNormas := [20340] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- Introdúcense las siguientes modificaciones en el Código Sanitario: i) Reemplázase el artículo 140, por el siguiente: \"Artículo 140.- La obligación", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Modifícase el Código Penal del modo que sigue: i) Sustitúyese el número 5° del artículo 10, por el siguiente: \"5° El que obra en defensa de la per", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- Introdúcense las siguientes enmiendas en el Código Procesal Penal: i) Intercálase, en la letra a) del artículo 108, a continuación de la voz \"cóny", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- Introdúcense las siguientes modificaciones en el Código del Trabajo: i) Intercálase, en el número 3 del artículo 20, a continuación de la expresió", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- Introdúcense las siguientes modificaciones en la ley Nº 16.271, de impuesto a las herencias, asignaciones y donaciones, cuyo texto refundido, coor", citasNormas := [16271, 1] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- Agrégase, en el inciso primero del artículo 15 de la ley Nº 18.314, que determina conductas terroristas y fija su penalidad, a continuación de la", citasNormas := [18314] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- Modifícase la ley N° 19.947, que establece nueva Ley de Matrimonio Civil, de la siguiente forma: i) Intercálase, en el artículo 5°, el siguiente n", citasNormas := [19947] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- Reemplázase el inciso segundo del artículo 226 del Código Civil, por el siguiente: \"En la elección de estas personas se preferirá a los consanguín", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- Sustitúyese el numeral 23 de la letra A, \"ACTUACIONES GRAVADAS\", del N° 1 del decreto con fuerza de ley N° 1.282, de 1975, del Ministerio de Hacie", citasNormas := [1282] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- Suprímese, en los incisos primero y cuarto del artículo 45 de la ley N° 16.744, sobre seguro social contra riesgos de accidentes del trabajo y enf", citasNormas := [16744] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- Mediante un reglamento, que llevará la firma del Ministro de Justicia, se determinará la forma en que se dará cumplimiento a lo establecido en est", citasNormas := [] },
  { numero := "primero", tituloLibro := "", estado := .vigente, resumen := "Artículo primero.- La presente ley comenzará a regir seis meses después de su publicación en el Diario Oficial.", citasNormas := [] },
  { numero := "segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo segundo.- El mayor gasto fiscal que represente la aplicación de esta ley durante el año presupuestario de su entrada en vigencia, se financiará con car", citasNormas := [] }
]

/-- Arreglo completo de los 50 artículos de CREA EL ACUERDO DE UNIÓN CIVIL. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1

/-- Instancia de `CuerpoNormativoCompleto` para CREA EL ACUERDO DE UNIÓN CIVIL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 50
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 50 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1075210 := rfl

end LeyChilena.LeyesCitadas.Ley_1075210

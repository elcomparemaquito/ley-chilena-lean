/-
  LeyChilena/LeyesCitadas/Ley_1195119.lean
  Cuerpo normativo completo de LEY DE DELITOS ECONÓMICOS (idNorma BCN: 1195119).
  Total: 68 artículos (vigentes: 67, derogados: 1, transitorios: 0).
  Generado automáticamente desde `data/corpus/1195119.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1195119

open LeyChilena.Kernel

/-- Referencia oficial BCN para LEY DE DELITOS ECONÓMICOS. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1195119
    nombreNorma := "LEY DE DELITOS ECONÓMICOS"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1.- Primera categoría. Para efectos de esta ley serán considerados como delitos económicos, en toda circunstancia, los hechos previstos en las siguient", citasNormas := [18045, 3538, 18840, 211, 1, 3, 20416, 20345, 251, 18046] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2.- Segunda categoría. Serán, asimismo, considerados como delitos económicos los hechos previstos en las disposiciones legales que a continuación se in", citasNormas := [19884, 3, 30, 213, 707, 18092, 20009, 20283, 18892, 19473, 4601, 20962, 17288, 651, 18168, 18690, 19342, 21459, 19223, 17322, 3500, 1, 2763, 20190, 251, 20920, 17336, 21255, 20417, 4, 19039] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3.- Tercera categoría. Serán asimismo considerados como delitos económicos los hechos previstos en las disposiciones legales que a continuación se indi", citasNormas := [19884, 3, 20283, 18892, 19300] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4.- Cuarta categoría. Receptación, lavado y blanqueo de activos. Serán también considerados delitos económicos los hechos previstos en el artículo 456", citasNormas := [19913] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5.- Doble consideración de circunstancias. La concurrencia de cualquiera de las circunstancias señaladas en los artículos 2, 3 y 4 producirá el efecto", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6.- Inaplicabilidad a micro y pequeñas empresas. Las disposiciones de los Títulos II y III no serán aplicables a los delitos considerados como económic", citasNormas := [20416, 18045] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7.- Concursos. En caso de ser aplicable el artículo 75 del Código Penal o el artículo 351 del Código Procesal Penal por la concurrencia de un delito ec", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8.- Ámbito de aplicación personal. Las disposiciones del presente Título serán aplicables a las personas responsables de los delitos económicos. Son re", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9.- Penas privativas o restrictivas de libertad o de otros derechos. Las penas privativas o restrictivas de libertad o de otros derechos que correspond", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Multa. Todo delito económico conlleva además una pena de multa, cuya cuantía y determinación se establecerá conforme a la presente ley, así como l", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Sanciones o medidas administrativas y penas. Cuando un hecho constitutivo de delito pueda, asimismo, dar lugar a una o más sanciones o medidas adm", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Régimen especial. En la determinación de la pena aplicable a un delito económico no se considerará lo dispuesto por los artículos 65 a 69 del Códi", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Atenuantes. Son circunstancias atenuantes de un delito económico las siguientes: 1.ª La culpabilidad disminuida del condenado, establecida siempre", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Atenuantes muy calificadas. Son circunstancias atenuantes muy calificadas de un delito económico las siguientes: 1.ª La culpabilidad muy disminuid", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Agravantes. Son circunstancias agravantes de un delito económico las siguientes: 1.ª La culpabilidad elevada del condenado, establecida siempre qu", citasNormas := [20416] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- Agravantes muy calificadas. Son circunstancias agravantes muy calificadas de un delito económico las siguientes: 1.ª La culpabilidad muy elevada d", citasNormas := [20416] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- Efectos de las atenuantes y agravantes. En caso de concurrir una atenuante muy calificada respecto de un marco penal que incluya una pena de presi", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Determinación judicial de la pena. Dentro de los límites de cada grado el tribunal determinará la cuantía de la pena en atención a la concurrencia", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- Régimen especial. La procedencia de penas sustitutivas a las de presidio o reclusión se determinará de conformidad con lo dispuesto en los artícul", citasNormas := [18216] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- Penas sustitutivas. La ejecución de las penas privativas o restrictivas de libertad de los delitos económicos podrá sustituirse por el tribunal qu", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Remisión condicional. La remisión condicional consiste en la sustitución del cumplimiento de la pena privativa de libertad por la discreta observa", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- Condiciones impuestas por la remisión condicional. Al aplicar la remisión condicional, el tribunal establecerá un plazo de observación que no será", citasNormas := [18216] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- Reclusión parcial en domicilio. La pena de reclusión parcial en domicilio consiste en el encierro en el domicilio del condenado. La reclusión parc", citasNormas := [18216] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Requisitos para disponer la pena de reclusión parcial en domicilio. La reclusión parcial en domicilio sólo podrá disponerse si: 1. La pena privati", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- Reclusión parcial en establecimiento especial. La pena de reclusión parcial en establecimiento especial consiste en el encierro en un lugar especi", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- Requisitos para disponer la pena de reclusión parcial en establecimiento especial. La pena de reclusión parcial en establecimiento especial sólo p", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- Determinación del número de días-multa. El número de días-multa aplicable a un delito económico será determinado a partir del grado de la pena pri", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- Determinación del valor del día-multa. El valor del día-multa corresponderá al ingreso diario promedio líquido que el condenado haya tenido en el", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- Aumento del valor en consideración al patrimonio. Si el ingreso diario promedio líquido determinado en los términos señalados en el artículo anter", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Aplicación copulativa. Junto con la imposición de las penas principales que corresponda, el tribunal deberá imponer todas las inhabilitaciones que", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Inhabilitación para el ejercicio de cargos u oficios públicos. La inhabilitación para el ejercicio de una función o cargo público produce el efect", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- Inhabilitación para el ejercicio de cargos gerenciales. La inhabilitación para el ejercicio de cargos gerenciales afecta del mismo modo la capacid", citasNormas := [3538] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- Inhabilitación para contratar con el Estado. La inhabilitación para contratar con el Estado impide al condenado contratar con cualquiera de sus ór", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- Extensión. Las inhabilitaciones previstas en este Párrafo tendrán una extensión de entre tres y diez años. La inhabilitación para contratar con el", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- Determinación judicial de la extensión de la inhabilitación. Para la determinación de la extensión de la inhabilitación el tribunal estará a lo di", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- Duración. Toda inhabilitación comenzará a producir sus efectos desde la fecha en que quede ejecutoriada la sentencia que la impusiere, y su duraci", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- Rehabilitación. Todo sentenciado a inhabilitación para el ejercicio de una función o cargo público o para el ejercicio de cargos gerenciales tendr", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- Reincidencia. En los casos en que se hubiere concedido la rehabilitación conforme al artículo precedente y el beneficiado perpetrare un nuevo deli", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Abono. El tiempo por el cual el condenado hubiere sufrido una privación de derechos distinta de la privación de libertad impuesta como medida caut", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- Comiso con condena previa. Toda condena por delito económico conlleva el comiso de las ganancias.", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- Comiso sin condena previa. Se impondrá asimismo el comiso de las ganancias obtenidas a través de un hecho ilícito que corresponda a un delito econ", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- Medidas cautelares solicitadas por el Ministerio Público. El Ministerio Público podrá solicitar al juez competente las medidas que sean necesarias", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- Medidas cautelares solicitadas por otras autoridades. El Consejo de Defensa del Estado y las autoridades del Estado facultadas por ley para denunc", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- Proporcionalidad. En caso de recaer sobre bienes de una empresa, el comiso y las medidas a que se refiere el artículo 42 se harán efectivos de pre", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- Prescripción. La acción para obtener el comiso de ganancias conforme a este Título prescribirá en el plazo de cuatro años, contado desde que hubie", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- Acción civil. La acción para obtener indemnización de perjuicios de la víctima de un delito económico, o de un hecho ilícito que corresponde a un", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- Excepciones al ejercicio de la acción civil. Cualquiera sea el procedimiento en que se ejerza la acción en cuestión, se dará traslado al Consejo d", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- Modificaciones al Código Penal. Introdúcense las siguientes modificaciones en el Código Penal: 1. Sustitúyese el artículo 24 bis, por el siguiente", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- Modificaciones al Código Procesal Penal. Introdúcense las siguientes modificaciones en el Código Procesal Penal: 1. Sustitúyese el artículo 468 bi", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50.- Modificaciones a la ley N° 20.393. Introdúcense las siguientes modificaciones en la ley N° 20.393, que Establece la responsabilidad penal de las p", citasNormas := [20393, 18314, 17798] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51.- Modificaciones a la ley N° 18.046. Introdúcense las siguientes modificaciones en la ley N° 18.046, sobre Sociedades Anónimas: 1. Sustitúyese el ar", citasNormas := [18046] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52.- Modificaciones a la ley N° 18.045. Introdúcense las siguientes modificaciones en la ley N° 18.045, de Mercado de Valores: 1. Sustitúyense los artí", citasNormas := [18045, 18046] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53.- Modificaciones al decreto ley N° 3.500 de 1980. Introdúcense las siguientes modificaciones en el decreto ley N° 3.500, de 1980, que Establece Nuev", citasNormas := [3500, 18045, 20712] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54.- Modificaciones a la ley N° 20.712. Introdúcense las siguientes modificaciones en el artículo 22 contenido en el artículo primero de la ley N° 20.7", citasNormas := [20712, 18045] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55.- Modificaciones a la Ley N° 17.322. Introdúcese el siguiente artículo 13 bis en la ley N° 17.322, sobre Normas para la cobranza judicial de cotizac", citasNormas := [17322] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56.- Modificaciones a la ley N° 19.913. Sustitúyese la letra a) del inciso primero del artículo 27 de la ley N° 19.913, que Crea la Unidad de Análisis", citasNormas := [19913, 20000, 18314, 17798, 18045, 3, 30, 213, 17336, 18840, 19223, 20009, 18892, 19473, 20962] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57.- Modificaciones a la ley N° 20.417. Incorpóranse los siguientes artículos 37 bis y 37 ter en el artículo segundo de la ley N° 20.417, que crea el M", citasNormas := [20417] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58.- Modificaciones a la ley N° 20.009. Introdúcense las siguientes modificaciones en el artículo 7 de la ley N° 20.009, que Establece un régimen de li", citasNormas := [20009] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- Modificaciones al decreto ley Nº 211, de 1973. Introdúcense las siguientes modificaciones en el decreto ley Nº 211, de 1973, cuyo texto refundido,", citasNormas := [211, 1] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60.- Vigencia. Las disposiciones de la presente ley entrarán en vigor el día de su publicación en el Diario Oficial, salvo las excepciones siguientes:", citasNormas := [20393, 21563, 20720] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- Reglamento para la supervisión de la persona jurídica. El Presidente de la República dictará el reglamento a que se refiere el artículo 17 quáter", citasNormas := [20393] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62.- Monitoreo telemático. Mientras no se encuentre en funciones el control telemático a que se refiere el inciso tercero del artículo 23, el tribunal", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Artículo 63.- Atenuantes por reglas de cooperación. Mientras no se dicte una ley que regule exhaustivamente la cooperación eficaz respecto de delitos económicos", citasNormas := [3538, 21459, 211] },
  { numero := "64", tituloLibro := "", estado := .derogado, resumen := "Artículo 64.- Derogado.", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Artículo 65.- Responsabilidad de las personas jurídicas por el delito de colusión. Mientras la ley no coordine la concurrencia de las distintas penas, sanciones", citasNormas := [211] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Artículo 66.- Aplicación temporal. Los hechos perpetrados con anterioridad a la entrada en vigor de la presente ley, las penas y las demás consecuencias que cor", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Artículo 67.- Prohibición de fraccionamiento. Para determinar si la aplicación de la presente ley resulta más favorable se deberá considerar todas las normas qu", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68.- Tiempo del hecho. Para efectos de lo dispuesto en el artículo 66, el delito se entiende perpetrado en el momento o durante el lapso en el cual se", citasNormas := [] }
]

/-- Arreglo completo de los 68 artículos de LEY DE DELITOS ECONÓMICOS. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1

/-- Instancia de `CuerpoNormativoCompleto` para LEY DE DELITOS ECONÓMICOS. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 68
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 68 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1195119 := rfl

end LeyChilena.LeyesCitadas.Ley_1195119

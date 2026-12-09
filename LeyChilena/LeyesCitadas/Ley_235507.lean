/-
  LeyChilena/LeyesCitadas/Ley_235507.lean
  Cuerpo normativo completo de SUSTITUYE LA LEY Nº 19.366, QUE SANCIONA EL TRAFICO ILICITO DE ESTUPEFACIENTES Y SUSTANCIAS SICOTROPICAS (idNorma BCN: 235507).
  Total: 84 artículos (vigentes: 82, derogados: 1, transitorios: 1).
  Generado automáticamente desde `data/corpus/235507.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_235507

open LeyChilena.Kernel

/-- Referencia oficial BCN para SUSTITUYE LA LEY Nº 19.366, QUE SANCIONA EL TRAFICO ILICITO DE ESTUPEFACIENTES Y SUSTANCIAS SICOTROPICAS. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 235507
    nombreNorma := "SUSTITUYE LA LEY Nº 19.366, QUE SANCIONA EL TRAFICO ILICITO DE ESTUPEFACIENTES Y SUSTANCIAS SICOTROPICAS"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- Los que elaboren, fabriquen, transformen, preparen o extraigan sustancias o drogas estupefacientes o sicotrópicas productoras de dependencia físic", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- La producción, fabricación, elaboración, distribución, transporte, comercialización, importación, exportación, posesión o tenencia de precursores", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Las penas establecidas en el artículo 1º se aplicarán también a quienes trafiquen, bajo cualquier título, con las sustancias a que dicha disposici", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- El que, sin la competente autorización posea, transporte, guarde o porte consigo pequeñas cantidades de sustancias o drogas estupefacientes o sico", citasNormas := [20000, 19366] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5.- El que sin el consentimiento de la persona afectada le administre a ésta alguna de las sustancias referidas en el artículo 1° y el inciso final del", citasNormas := [] },
  { numero := "5 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 5 bis.- El que suministre a menores de dieciocho años de edad, a cualquier título, productos que contengan solventes o gases inhalantes capaces de prov", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- El médico cirujano, odontólogo o médico veterinario que recete alguna de las sustancias señaladas en el artículo 1° y el inciso final del artículo", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- El que, encontrándose autorizado para suministrar a cualquier título las sustancias o drogas a que se refieren el artículo 1° y el inciso final de", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- El que, careciendo de la debida autorización, siembre, plante, cultive o coseche especies vegetales del género cannabis u otras productoras de sus", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º.- La autorización a que se refiere el artículo anterior será otorgada por el Servicio Agrícola y Ganadero. No podrá otorgarse dicha autorización a l", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- El que, estando autorizado para efectuar las siembras, plantaciones, cultivos o cosechas a que se refiere el artículo anterior, desvíe o destine a", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- El propietario, poseedor, mero tenedor o administrador a cualquier título de bienes raíces o muebles que, aun sin concierto previo, los facilite a", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Quien se encuentre, a cualquier título, a cargo de un establecimiento de comercio, cine, hotel, restaurante, bar, centro de baile o música, recint", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- El funcionario público que, en razón de su cargo, tome conocimiento de alguno de los delitos contemplados en esta ley y omita denunciarlo al Minis", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- El personal militar a que se refiere el artículo 6º del Código de Justicia Militar, con excepción de los conscriptos, el de la Policía de Investig", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Los oficiales y el personal de Gente de Mar de dotación de buques de la marina mercante, de naves especiales y de artefactos navales que, a bordo", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- Los que se asociaren u organizaren con el objeto de cometer alguno de los delitos contemplados en esta ley serán sancionados, por este solo hecho,", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- La conspiración para cometer los delitos contemplados en esta ley será sancionada con la pena asignada al delito respectivo, rebajada en un grado.", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Los delitos de que trata esta ley se sancionarán como consumados desde que haya principio de ejecución.", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- Tratándose de los delitos anteriormente descritos, la pena deberá ser aumentada en un grado si concurre alguna de las circunstancias siguientes: a", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- En los delitos contemplados en esta ley no procederá la atenuante de responsabilidad penal contenida en el número 7 del artículo 11 del Código Pen", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Para determinar si existe reincidencia en los delitos castigados en esta ley, se considerarán las sentencias firmes dictadas en un Estado extranje", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .derogado, resumen := "Artículo 22.- Derogado.", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- El Ministerio Público podrá autorizar que los envíos ilícitos o sospechosos de las sustancias a que se refieren los artículos 1º y 2º, o las susta", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Las medidas de retención e incautación de correspondencia, obtención de copias de comunicaciones o transmisiones, interceptación de comunicaciones", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- El Ministerio Público podrá autorizar a funcionarios policiales para que se desempeñen como agentes encubiertos o agentes reveladores y, a propues", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- El Ministerio Público podrá efectuar indagaciones y actuaciones en el extranjero dirigidas a recoger antecedentes acerca de hechos constitutivos d", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- El Ministerio Público podrá solicitar al juez de garantía que decrete las siguientes medidas cautelares, sin comunicación previa al afectado, ante", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- Los notarios, conservadores y archiveros deberán entregar al Ministerio Público, en forma expedita y rápida, los informes, documentos, copias de i", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- El que se resista o se niegue injustificadamente a entregar al Ministerio Público los informes, documentos y demás antecedentes que se le solicite", citasNormas := [] },
  { numero := "29 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 29 bis.- Los exámenes establecidos en el artículo 197 del Código Procesal Penal serán también procedentes cuando, en una diligencia de control de ident", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Sin perjuicio de las reglas generales sobre protección a los testigos contempladas en el Código Procesal Penal, en cualquier etapa del procedimien", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Dispuesta que sea la medida de protección de la identidad a que se refiere el artículo anterior, el tribunal, sin audiencia de los intervinientes,", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- Las declaraciones del cooperador eficaz, de los agentes encubiertos, agentes reveladores, informantes, y, en general, de testigos y peritos, cuand", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- De oficio o a petición del interesado, durante el desarrollo del juicio, o incluso una vez que éste hubiere finalizado, si las circunstancias de p", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- Las medidas de protección antes descritas podrán ir acompañadas, en caso de ser necesario, de otras medidas complementarias, tales como la provisi", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- El tribunal podrá autorizar a estas personas para cambiar de identidad, con posterioridad al juicio, en caso de ser necesario para su seguridad. L", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- Cuando se trate de la investigación de los delitos a que se refiere esta ley, si el Ministerio Público estimare que existe riesgo para la segurida", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- La violación del secreto de la investigación y de la identidad de las personas a que se refieren los artículos precedentes será castigada con pres", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- Sin perjuicio de lo dispuesto en el artículo 36, la investigación de los delitos a que se refiere esta ley será siempre secreta para los terceros", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Tratándose de la investigación de los delitos establecidos en esta ley, el plazo contemplado en el inciso segundo del artículo 132 del Código Proc", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- Los bienes muebles e inmuebles, instrumentos, objetos de cualquier clase y los efectos incautados de los delitos a que se refiere esta ley y de qu", citasNormas := [17798] },
  { numero := "40 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 40 bis.- A solicitud del Ministerio Público o del Servicio Nacional para la Prevención y Rehabilitación del Consumo de Drogas y Alcohol, el juez de gar", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- Sin perjuicio de lo dispuesto en el artículo 23, las sustancias y especies a que se refieren los artículos 1º, 2º, 5 bis y 8º y, en su caso, las m", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- Los funcionarios responsables del retardo en el cumplimiento de las obligaciones impuestas en el artículo anterior serán sancionados con una multa", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- El Servicio de Salud deberá remitir al Ministerio Público, en el más breve plazo, el que no podrá exceder de treinta días, un protocolo del anális", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- Cuando las sustancias estupefacientes o sicotrópicas incautadas, las plantas o materias primas, con excepción de los precursores y sustancias quím", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- Sin perjuicio de las reglas generales, caerán especialmente en comiso los bienes raíces; los muebles, tales como vehículos motorizados terrestres,", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- Los bienes decomisados en conformidad a esta ley serán enajenados en subasta pública por la Dirección General del Crédito Prendario, la que podrá,", citasNormas := [17798, 19366] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- El Ministerio Público, directamente y sin sujeción a lo dispuesto en los incisos primero y segundo del artículo 76 del Código de Procedimiento Civ", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- Los delitos de esta ley serán susceptibles de extradición, tanto activa como pasiva, aun en ausencia de reciprocidad o de tratado sobre la materia", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- El Ministro de Justicia podrá disponer, de acuerdo con los tratados internacionales vigentes sobre la materia o sobre la base del principio de rec", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50.- Los que consumieren alguna de las drogas o sustancias estupefacientes o sicotrópicas de que hace mención el artículo 1º, en lugares públicos o abi", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51.- Si la falta de que hace mención el artículo anterior se cometiere en un lugar de detención, recinto militar o policial por personas ajenas a él o", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52.- Si el sentenciado no pagare la multa impuesta en virtud de la letra a) del artículo 50, el tribunal podrá aplicar, por vía de sustitución, la pena", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53.- Las disposiciones de este Título se aplicarán también al menor de dieciocho años, el que será puesto a disposición del juez de menores correspondi", citasNormas := [16618] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54.- Las faltas a que aluden los artículos 50 y 51 serán de conocimiento del juez de garantía, de acuerdo a las reglas generales establecidas en el Tít", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55.- Las personas naturales o jurídicas que produzcan, fabriquen, preparen, importen o exporten, transporten, distribuyan, comercialicen, almacenen o e", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56.- Para inscribirse en el registro se deberán presentar antecedentes que permitan la plena individualización de la persona interesada y del domicilio", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57.- Las personas que se encuentren registradas en conformidad al artículo 55 deberán mantener un inventario de las existencias de las sustancias a que", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58.- El reglamento determinará el listado de precursores y sustancias químicas esenciales catalogadas como susceptibles de ser utilizadas para la fabri", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- La infracción a las obligaciones de registrarse, de mantener inventario y relación de movimientos e informar sobre los mismos cuando la autoridad", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60.- Las personas que se encuentren registradas en conformidad al artículo 55 deberán informar inmediatamente a las autoridades competentes cualquier o", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- Los abogados que se desempeñen como funcionarios o empleados contratados a cualquier título en los servicios de la Administración del Estado o en", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62.- No se aplicará ninguna de las penas sustitutivas contempladas en la ley Nº 18.216 a la persona que haya sido condenada con anterioridad por alguno", citasNormas := [18216, 19366] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Artículo 63.- Un reglamento señalará las sustancias, productos que contengan solventes o gases inhalantes y especies vegetales a que se refieren los artículos 1", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "Artículo 64.- Sin perjuicio de lo dispuesto en el artículo 1º transitorio, derógase la ley Nº 19.366. Toda referencia legal o reglamentaria a dicha ley debe ent", citasNormas := [19366] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Artículo 65.- Para los efectos de lo establecido en el Nº 3 del artículo 6º del Código Orgánico de Tribunales, en cuanto al sometimiento a la jurisdicción chile", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Artículo 66.- Derógase el artículo 299 bis del Código de Justicia Militar.", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Artículo 67.- Suprímese, en el artículo 193 del Código Aeronáutico, la frase \"o de drogas estupefacientes o sicotrópicas\" y la coma (,) que la sigue.", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68.- Introdúcense las siguientes modificaciones en la ley Nº 18.575, Orgánica Constitucional de Bases Generales de la Administración del Estado, cuyo t", citasNormas := [18575, 1, 19628] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "Artículo 69.- Introdúcense las siguientes modificaciones en la ley Nº 19.175, Orgánica Constitucional de Gobierno y Administración Regional, cuyo texto refundid", citasNormas := [19175] },
  { numero := "70", tituloLibro := "", estado := .vigente, resumen := "Artículo 70.- Introdúcese el siguiente inciso segundo en el artículo 73 de la ley Nº 18.695, Orgánica Constitucional de Municipalidades, cuyo texto refundido, c", citasNormas := [18695, 1] },
  { numero := "71", tituloLibro := "", estado := .vigente, resumen := "Artículo 71.- Agrégase en el artículo 10 de la ley Nº 17.997, Orgánica Constitucional del Tribunal Constitucional, el siguiente inciso final: \"En forma previa a", citasNormas := [17997] },
  { numero := "72", tituloLibro := "", estado := .vigente, resumen := "Artículo 72.- Agrégase en el artículo 2º de la ley Nº 18.460, Orgánica Constitucional sobre el Tribunal Calificador de Elecciones, el siguiente inciso final: \"E", citasNormas := [18460] },
  { numero := "73", tituloLibro := "", estado := .vigente, resumen := "Artículo 73.- Introdúcense las siguientes modificaciones en la ley Nº 19.640, Orgánica Constitucional del Ministerio Público: 1.- Intercálase el siguiente artíc", citasNormas := [19640, 19628] },
  { numero := "74", tituloLibro := "", estado := .vigente, resumen := "Artículo 74.- Introdúcense las siguientes modificaciones en la ley Nº 18.840, Orgánica Constitucional del Banco Central de Chile: a) Intercálase el siguiente ar", citasNormas := [18840, 19628] },
  { numero := "75", tituloLibro := "", estado := .vigente, resumen := "Artículo 75.- Introdúcense las siguientes modificaciones en el Código Orgánico de Tribunales: 1.- Intercálase el siguiente artículo 100, nuevo: \"Artículo 100.-", citasNormas := [19628] },
  { numero := "76", tituloLibro := "", estado := .vigente, resumen := "Artículo 76.- El mayor gasto fiscal que represente la aplicación de esta ley se financiará con cargo al presupuesto del Ministerio del Interior.", citasNormas := [] },
  { numero := "#80", tituloLibro := "", estado := .transitorio, resumen := "Artículos transitorios", citasNormas := [] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- Esta ley sólo se aplicará a los hechos delictivos cometidos con posterioridad a su entrada en vigencia. En consecuencia, la ley Nº 19.366, el artí", citasNormas := [19366] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- En tanto no se dicte el reglamento a que se refiere el artículo 63, regirá el actual.", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- En la Región Metropolitana de Santiago, mientras no se implemente el Ministerio Público, ni entre a regir el Código Procesal Penal establecido en", citasNormas := [19696, 19366, 19806] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Facúltase al Ministerio de Bienes Nacionales para que, dentro de un plazo de ciento veinte días, contados desde la publicación de esta ley, proced", citasNormas := [19366] }
]

/-- Arreglo completo de los 84 artículos de SUSTITUYE LA LEY Nº 19.366, QUE SANCIONA EL TRAFICO ILICITO DE ESTUPEFACIENTES Y SUSTANCIAS SICOTROPICAS. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2

/-- Instancia de `CuerpoNormativoCompleto` para SUSTITUYE LA LEY Nº 19.366, QUE SANCIONA EL TRAFICO ILICITO DE ESTUPEFACIENTES Y SUSTANCIAS SICOTROPICAS. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 84
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 84 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 235507 := rfl

end LeyChilena.LeyesCitadas.Ley_235507

/-
  LeyChilena/LeyesCitadas/Ley_30406.lean
  Cuerpo normativo completo de ESTABLECE NORMAS APLICABLES A LOS PRIVILEGIOS INDUSTRIALES Y PROTECCION DE LOS DERECHOS DE PROPIEDAD INDUSTRIAL (idNorma BCN: 30406).
  Total: 151 artículos (vigentes: 149, derogados: 2, transitorios: 0).
  Generado automáticamente desde `data/corpus/30406.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_30406

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NORMAS APLICABLES A LOS PRIVILEGIOS INDUSTRIALES Y PROTECCION DE LOS DERECHOS DE PROPIEDAD INDUSTRIAL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 30406
    nombreNorma := "ESTABLECE NORMAS APLICABLES A LOS PRIVILEGIOS INDUSTRIALES Y PROTECCION DE LOS DERECHOS DE PROPIEDAD INDUSTRIAL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- En estos procedimientos las partes podrán hacer uso de todos los medios de prueba habituales en este tipo de materias, y de los señalados en el Có", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Las notificaciones se practicarán en la forma que disponga el reglamento.", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Los poderes relativos a la propiedad industrial podrán otorgarse por escritura pública o por instrumento privado firmado ante notario o ante un Of", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- Las normas relativas a la existencia, alcance y ejercicio de los derechos de propiedad industrial, se regirán por la presente ley. Los derechos co", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- Cualquier persona natural o jurídica, nacional o extranjera, podrá gozar de los derechos de la propiedad industrial que garantiza la Constitución", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- La tramitación de las solicitudes, el otorgamiento de los títulos y demás servicios relativos a la propiedad industrial competen al Departamento d", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Presentada y aceptada a tramitación una solicitud de registro, será obligatoria la publicación de un extracto de ésta en el Diario Oficial, en la", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- Cualquier interesado podrá formular ante el Departamento oposición a la solicitud de marca, patente de invención, modelo de utilidad, dibujo y dis", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- Vencidos los plazos señalados en el artículo anterior, el Jefe del Departamento ordenará la práctica de un informe pericial respecto de las solici", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- Ordenado el informe pericial, éste deberá evacuarse dentro del plazo de 60 días, contado desde la aceptación del cargo. Este plazo podrá ampliarse", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Decretado el examen pericial, el solicitante deberá acreditar, dentro de los 60 días siguientes, el pago del arancel correspondiente. En caso de n", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º.- En los procedimientos en que se hubiera deducido oposición, se dará al solicitante traslado de ella, para que haga valer sus derechos, por el plaz", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Si hubiera hechos sustanciales, pertinentes y controvertidos, se recibirá la causa a prueba por el término de 45 días, excepto para el caso de mar", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Los plazos de días establecidos en esta ley y sus normas reglamentarias, son fatales y de días hábiles. Para estos efectos, el día sábado se consi", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Los derechos de propiedad industrial son transmisibles por causa de muerte y podrán ser objeto de toda clase de actos jurídicos, los que deberán c", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- En los procedimientos a que se refiere este Párrafo, la prueba se apreciará según las reglas de la sana crítica.", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- Los juicios de oposición, los de nulidad de registro o de transferencias, los de caducidad, así como cualquiera reclamación relativa a su validez", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis A.- Dentro de quince días contados desde la fecha de su notificación, tanto en primera como en segunda instancia, podrán corregirse, de oficio o", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis B.- En contra de las resoluciones dictadas en primera instancia por el Jefe del Departamento, haya o no mediado oposición, procederá el recurso", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis C.- El Tribunal de Propiedad Industrial, en adelante el Tribunal, es un órgano jurisdiccional especial e independiente, sujeto a la superintende", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis D.- El Tribunal funcionará ordinariamente en dos salas y extraordinariamente, en tres. Cada sala deberá ser integrada, a lo menos, por dos miemb", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis E.- La remuneración mensual de los integrantes del Tribunal será la suma de cincuenta unidades tributarias mensuales, para los miembros titulare", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis F.- Los miembros del Tribunal estarán afectos a las causales de implicancia y recusación establecidas en los artículos 195 y 196 del Código Orgá", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis G.- Los miembros del Tribunal de Propiedad Industrial cesarán en sus funciones por las siguientes causas: a) Término del período legal de su des", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis H.- El Tribunal contará con una dotación garantizada de un Secretario Abogado, dos Relatores Abogados y cuatro funcionarios administrativos, los", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis I.- El Secretario, los Relatores y los funcionarios administrativos, en caso de ser necesario, podrán ser subrogados o suplidos por funcionarios", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis J.- El Secretario Abogado será la autoridad directa del personal destinado al Tribunal para efectos administrativos, sin perjuicio de otras func", citasNormas := [] },
  { numero := "17 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 bis K.- Antes de asumir sus funciones, los integrantes del Tribunal, Secretario y Relatores prestarán juramento o promesa de guardar la Constitución", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- La concesión de patentes de invención, de modelos de utilidad, de dibujos y diseños industriales y de esquemas de trazado o topografías de circuit", citasNormas := [] },
  { numero := "18 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 18 bis A.- Los solicitantes de los derechos a que hace referencia el artículo anterior, que carezcan de medios económicos, podrán acceder al registro s", citasNormas := [] },
  { numero := "18 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 18 bis B.- La inscripción de marcas comerciales, indicaciones geográficas y denominaciones de origen, estarán afectas al pago de un derecho equivalente", citasNormas := [] },
  { numero := "18 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 18 bis C.- La presentación de apelaciones estará afecta al pago de un derecho equivalente a dos unidades tributarias mensuales. A la presentación deber", citasNormas := [] },
  { numero := "18 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 18 bis D.- La inscripción de las transferencias de dominio, licencias de uso, prendas y cambios de nombre y cualquier otro tipo de gravámenes que pueda", citasNormas := [] },
  { numero := "18 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 18 bis E.- Los derechos establecidos en los artículos anteriores, serán a beneficio fiscal, debiendo acreditarse su pago dentro de los 60 días contados", citasNormas := [] },
  { numero := "18 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 18 bis F.- Los registros de marcas comerciales que distingan servicios y se encuentran limitados a una o más provincias, se entenderán extensivos a tod", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- Bajo la denominación de marca comercial, se comprende todo signo que sea susceptible de representación gráfica capaz de distinguir en el mercado p", citasNormas := [] },
  { numero := "19 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 19 bis A.- La nulidad o caducidad por no pago de los derechos de renovación producirán los mismos efectos respecto de las frases de propaganda adscrita", citasNormas := [] },
  { numero := "19 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 19 bis B.- Las frases de propaganda no se podrán ceder o transferir, salvo que se cedan o transfieran con el registro principal al cual se adscriben.", citasNormas := [] },
  { numero := "19 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 19 bis C.- Los registros de marcas que contengan signos, figuras, cifras, colores, vocablos prefijos, sufijos, raíces o segmentos de uso común o que pu", citasNormas := [] },
  { numero := "19 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 19 bis D.- La marca confiere a su titular el derecho exclusivo y excluyente de utilizarla en el tráfico económico en la forma que se le ha conferido y", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "19 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 19 bis E.- El derecho que confiere el registro de la marca no faculta a su titular para prohibir a terceros el uso de la misma respecto de los producto", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- No podrán registrarse como marcas: a) Los escudos, las banderas u otros emblemas, las denominaciones o siglas de cualquier Estado, de las organiza", citasNormas := [] },
  { numero := "20 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 20 bis.- En el caso de que una marca haya sido solicitada previamente en el extranjero, el interesado tendrá prioridad por el plazo de seis meses conta", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- El registro de marcas comerciales se llevará en el Departamento y las solicitudes de inscripción se presentarán ajustándose a las prescripciones y", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- Presentada una solicitud, el Conservador de Marcas verificará que se haya cumplido con las formalidades exigidas para la validez de la presentació", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- Cada marca sólo podrá solicitarse para productos o servicios específicos y determinados, con la indicación de la o las clases del Clasificador Int", citasNormas := [] },
  { numero := "23 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 23 bis A.- Para los efectos del pago de derechos, la solicitud o inscripción de una marca para productos y servicios se tendrá como una solicitud o reg", citasNormas := [] },
  { numero := "23 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 23 bis B.- Los registros de marcas que distinguen productos, servicios y establecimientos industriales tendrán validez para todo el territorio de la Re", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- El registro de una marca tendrá una duración de diez años, contados desde la fecha de su inscripción en el registro respectivo. El titular tendrá", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- Toda marca inscrita y que se use en el comercio deberá llevar en forma visible las palabras \"Marca Registrada\" o las iniciales \"M.R.\" o letra \"R\"", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- Procede la declaración de nulidad del registro de marcas comerciales cuando se ha infringido alguna de las prohibiciones establecidas en el artícu", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- La acción de nulidad del registro de una marca prescribirá en el término de 5 años, contado desde la fecha del registro. La referida acción de nul", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- Serán condenados a pagar una multa a beneficio fiscal de 25 a 1.000 unidades tributarias mensuales: a) Los que maliciosamente usen, con fines come", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- Los condenados de acuerdo al artículo anterior serán obligados al pago de las costas y de los daños y perjuicios causados al dueño de la marca. Lo", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Cuando una marca no registrada estuviera usándose por dos o más personas a la vez, el que la inscribiera no podrá perseguir la responsabilidad de", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Se entiende por invención toda solución a un problema de la técnica que origine un quehacer industrial. La invención podrá ser un producto o un pr", citasNormas := [] },
  { numero := "31 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 31 bis.- En el ejercicio de las acciones civiles sobre infracción en materia de patentes de procedimiento, el juez estará facultado para ordenar que el", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- Las patentes podrán obtenerse para todas las invenciones, sean de productos o de procedimientos, en todos los campos de la tecnología, siempre que", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- Una invención se considera nueva, cuando no existe con anterioridad en el estado de la técnica. El estado de la técnica comprenderá todo lo que ha", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- En caso que una patente haya sido solicitada previamente, en el extranjero, el interesado tendrá prioridad por el plazo de un año, contado desde l", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- Se considera que una invención tiene nivel inventivo, si para una persona normalmente versada en la materia técnica correspondiente, ella no resul", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- Se considera que una invención es susceptible de aplicación industrial cuando su objeto pueda, en principio, ser producido o utilizado en cualquie", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- No se considera invención y quedarán excluidos de la protección por patente de esta ley: a) Los descubrimientos, las teorías científicas y los mét", citasNormas := [19342] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- No son patentables las invenciones cuya explotación comercial deba impedirse necesariamente para proteger el orden público, la seguridad del Estad", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Las patentes de invención se concederán por un periodo no renovable de 20 años, contado desde la fecha de presentación de la solicitud.", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .derogado, resumen := "Artículo 40.- DEROGADO", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .derogado, resumen := "Artículo 41.- DEROGADO", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- No serán consideradas para efectos de determinar la novedad de la invención, las divulgaciones efectuadas dentro de los seis meses anteriores a la", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- Con la solicitud de patente deberán acompañarse los siguientes documentos: - Un resumen del invento. - Una memoria descriptiva del invento. - Plie", citasNormas := [] },
  { numero := "43 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 43 bis.- El resumen tendrá una finalidad exclusivamente técnica y no podrá ser considerado para ningún otro fin, ni siquiera para la determinación del", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- Las declaraciones de novedad, propiedad y utilidad de la invención, corresponden al interesado, quien las hará bajo su responsabilidad. La concesi", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- Ingresada la solicitud al Departamento, se practicará un examen preliminar, destinado a verificar que se hayan acompañado los documentos señalados", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- Los peticionarios de patentes ya solicitadas en el extranjero deberán presentar el resultado de la búsqueda y examen practicado por la oficina ext", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- La totalidad de los antecedentes de la patente solicitada se mantendrán en el Departamento a disposición del público, después de la publicación a", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- Una vez aprobada la concesión y después de acreditarse el pago de los derechos correspondientes se concederá la patente al interesado y se emitirá", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- El dueño de una patente de invención gozará de exclusividad para producir, vender o comercializar, en cualquier forma, el producto u objeto del in", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50.- Procederá la declaración de nulidad de una patente de invención por alguna de las causales siguientes: a) Cuando quien haya obtenido la patente no", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51.- Procederá pronunciarse respecto de una solicitud de licencia no voluntaria en los siguientes casos: 1) Cuando el titular de la patente haya incurr", citasNormas := [] },
  { numero := "51 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 51 bis A.- La persona que solicite una licencia no voluntaria, deberá acreditar que pidió previamente al titular de la patente una licencia contractual", citasNormas := [] },
  { numero := "51 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 51 bis B.- La solicitud para el otorgamiento de una licencia no voluntaria constituirá una demanda y deberá contener todos los requisitos del artículo", citasNormas := [19911] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "51 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 51 bis C.- La autoridad competente deberá pronunciarse sobre la solicitud de licencia no voluntaria en función de las circunstancias propias de ésta. E", citasNormas := [] },
  { numero := "51 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 51 bis D.- La licencia no voluntaria podrá ser dejada sin efecto, total o parcialmente, a reserva de los intereses legítimos del licenciatario, si las", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52.- Serán condenados a pagar una multa a beneficio fiscal de veinticinco a mil unidades tributarias mensuales: a) Los que maliciosamente fabriquen, ut", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53.- Todo objeto patentado deberá llevar la indicación del número de la patente, ya sea en el producto mismo o en el envase, y deberá anteponerse en fo", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54.- Se considerarán como modelos de utilidad los instrumentos, aparatos, herramientas, dispositivos y objetos o partes de los mismos, en los que la fo", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55.- Las disposiciones del título III, relativas a las patentes de invención, son aplicables, en cuanto corresponda, a las patentes de modelo de utilid", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56.- Un modelo de utilidad será patentable cuando sea nuevo y susceptible de aplicación industrial. No se concederá una patente cuando el modelo de uti", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57.- Las patentes de modelo de utilidad se concederán por un período no renovable de 10 años, contado desde la fecha de la solicitud.", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58.- Con la solicitud de modelo de utilidad deberán acompañarse los siguientes documentos: - Un resumen del modelo de utilidad. - Una memoria descripti", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- Todo modelo de utilidad deberá llevar en forma visible la expresión \"Modelo de Utilidad\" o las iniciales \"M.U.\", y el número del registro. Estas i", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60.- La declaración de nulidad de las patentes de modelo de utilidad procede por las mismas causales señaladas en el artículo 50.", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- Serán condenados a pagar una multa a beneficio fiscal de 25 a 1.000 unidades tributarias mensuales: a) Los que maliciosamente fabriquen, comercial", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62.- Bajo la denominación de diseño industrial se comprende toda forma tridimensional asociada o no con colores, y cualquier artículo industrial o arte", citasNormas := [] },
  { numero := "62 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 62 bis.- La protección conferida a los dibujos y diseños industriales establecida en esta ley se entenderá sin perjuicio de aquella que pueda otorgárse", citasNormas := [17336] },
  { numero := "62 ter", tituloLibro := "", estado := .vigente, resumen := "Artículo 62 ter.- No podrán registrarse como diseños o dibujos industriales aquéllos cuya apariencia está dictada enteramente por consideraciones de orden técni", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Artículo 63.- Las disposiciones del Título III, relativas a las patentes de invención, son aplicables, en cuanto corresponda, a los dibujos y diseños industrial", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "Artículo 64.- Con la solicitud de dibujo o diseño industrial deberán acompañarse los siguientes documentos: - Solicitud. - Memoria descriptiva. - Dibujo. - Prot", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Artículo 65.- El registro de un dibujo o diseño industrial se otorgará por un período no renovable de 10 años, contado desde la fecha de su solicitud.", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Artículo 66.- Todo dibujo y diseño industrial deberá llevar en forma visible la expresión \"Dibujo Industrial\" o \"Diseño Industrial\" o las iniciales \"D.I.\" y el", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Artículo 67.- Serán condenados a pagar una multa a beneficio fiscal de 25 a 1.000 unidades tributarias mensuales: a) Los que maliciosamente fabriquen, comercial", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68.- En los contratos de trabajo y prestación de servicios, cuya naturaleza sea el cumplimiento de una actividad inventiva o creativa, la facultad de s", citasNormas := [] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "Artículo 69.- El trabajador que, según su contrato de trabajo, no se encuentra obligado a realizar una función inventiva o creativa, tendrá la facultad de solic", citasNormas := [] },
  { numero := "70", tituloLibro := "", estado := .vigente, resumen := "Artículo 70.- La facultad de solicitar el respectivo registro así como los eventuales derechos de propiedad industrial derivados de la actividad inventiva y cre", citasNormas := [1263] },
  { numero := "71", tituloLibro := "", estado := .vigente, resumen := "Artículo 71.- Los derechos establecidos en beneficio del trabajador en los artículos precedentes, serán irrenunciables antes del otorgamiento de la patente, del", citasNormas := [] },
  { numero := "72", tituloLibro := "", estado := .vigente, resumen := "Artículo 72.- Todas las controversias relacionadas con la aplicación de las disposiciones de este Título serán de competencia del Tribunal de Propiedad Industri", citasNormas := [] },
  { numero := "73", tituloLibro := "", estado := .vigente, resumen := "Artículo 73.- Se entenderá por circuito integrado un producto, en su forma final o intermedia, destinado a realizar una función electrónica, en el que los eleme", citasNormas := [] },
  { numero := "74", tituloLibro := "", estado := .vigente, resumen := "Artículo 74.- Se entenderá por esquemas de trazado o topografía de circuitos integrados la disposición tridimensional de sus elementos, expresada en cualquier f", citasNormas := [] },
  { numero := "75", tituloLibro := "", estado := .vigente, resumen := "Artículo 75.- Los esquemas de trazado o topografías de circuitos integrados serán protegidos por medio de esta ley en la medida en que sean originales. Se consi", citasNormas := [] },
  { numero := "76", tituloLibro := "", estado := .vigente, resumen := "Artículo 76.- El dueño de un esquema de trazado o topografía de circuitos integrados, gozará de exclusividad para producir, vender o comercializar en cualquier", citasNormas := [] },
  { numero := "77", tituloLibro := "", estado := .vigente, resumen := "Artículo 77.- El derecho exclusivo de explotación contemplado en el artículo precedente, no se extenderá: 1.- A las reproducciones de los esquemas de trazado to", citasNormas := [] },
  { numero := "78", tituloLibro := "", estado := .vigente, resumen := "Artículo 78.- La protección de los esquemas de trazado o topografías de circuitos integrados, tendrá una duración no renovable de 10 años, contada a partir de l", citasNormas := [] },
  { numero := "79", tituloLibro := "", estado := .vigente, resumen := "Artículo 79.- El registro de los esquemas de trazado o topografías de circuitos integrados, se llevará en el Departamento de Propiedad Industrial.", citasNormas := [] },
  { numero := "80", tituloLibro := "", estado := .vigente, resumen := "Artículo 80.- Con la solicitud de esquema de trazado o topografía de circuitos integrados, deberán acompañarse los siguientes documentos: - Solicitud. - Memoria", citasNormas := [] },
  { numero := "81", tituloLibro := "", estado := .vigente, resumen := "Artículo 81.- La solicitud de registro podrá presentarse antes de iniciada la explotación comercial del esquema de trazado o topografía de circuitos integrados,", citasNormas := [] },
  { numero := "82", tituloLibro := "", estado := .vigente, resumen := "Artículo 82.- Procederá la declaración de nulidad de un esquema de trazado o topografía de circuitos integrados, por alguna de las causales siguientes: a) Cuand", citasNormas := [] },
  { numero := "83", tituloLibro := "", estado := .vigente, resumen := "Artículo 83.- Las disposiciones de los Títulos III y VI, relativas a las patentes de invención e invenciones en servicio, respectivamente, serán aplicables, en", citasNormas := [] },
  { numero := "84", tituloLibro := "", estado := .vigente, resumen := "Artículo 84.- Todo esquema de trazado o topografía de circuitos integrados, deberá llevar en forma visible una letra \"T\" en mayúscula y encerrada dentro de un c", citasNormas := [] },
  { numero := "85", tituloLibro := "", estado := .vigente, resumen := "Artículo 85.- Serán condenados a pagar una multa a beneficio fiscal de 25 a 1.000 unidades tributarias mensuales: a) Los que maliciosamente fabriquen, comercial", citasNormas := [] },
  { numero := "86", tituloLibro := "", estado := .vigente, resumen := "Artículo 86.- Se entiende por secreto empresarial todo conocimiento sobre productos o procedimientos industriales, cuyo mantenimiento en reserva proporciona a s", citasNormas := [] },
  { numero := "87", tituloLibro := "", estado := .vigente, resumen := "Artículo 87.- Constituirá violación del secreto empresarial la adquisición ilegítima del mismo, su divulgación o explotación sin autorización de su titular y la", citasNormas := [] }
]

private def bloque3 : Array ArticuloFormal := #[
  { numero := "88", tituloLibro := "", estado := .vigente, resumen := "Artículo 88.- Sin perjuicio de la responsabilidad penal que corresponda, serán aplicables a la violación del secreto empresarial las normas del Título X, relati", citasNormas := [] },
  { numero := "89", tituloLibro := "", estado := .vigente, resumen := "Artículo 89.- Cuando el Instituto de Salud Pública o el Servicio Agrícola y Ganadero requieran la presentación de datos de prueba u otros que tengan naturaleza", citasNormas := [] },
  { numero := "90", tituloLibro := "", estado := .vigente, resumen := "Artículo 90.- Se entiende por nueva entidad química aquel principio activo que no ha sido previamente incluido en registros o autorizaciones sanitarios otorgado", citasNormas := [] },
  { numero := "91", tituloLibro := "", estado := .vigente, resumen := "Artículo 91.- No procederá la protección de este Párrafo, cuando: a) El titular de los datos de prueba referidos en el artículo 89, haya incurrido en conductas", citasNormas := [] },
  { numero := "92", tituloLibro := "", estado := .vigente, resumen := "Artículo 92.- La presente ley reconoce y protege las indicaciones geográficas y denominaciones de origen de conformidad con las siguientes disposiciones: a) Se", citasNormas := [] },
  { numero := "93", tituloLibro := "", estado := .vigente, resumen := "Artículo 93.- Las indicaciones geográficas y denominaciones de origen se regularán por las normas de esta ley y por los reglamentos específicos de uso que se ap", citasNormas := [18455] },
  { numero := "94", tituloLibro := "", estado := .vigente, resumen := "Artículo 94.- El reconocimiento de una indicación geográfica o denominación de origen se hará por el Departamento, mediante la incorporación de la misma en un R", citasNormas := [] },
  { numero := "95", tituloLibro := "", estado := .vigente, resumen := "Artículo 95.- No podrán reconocerse como indicaciones geográficas o denominaciones de origen los signos o expresiones: a) Que no se conformen a las definiciones", citasNormas := [] },
  { numero := "96", tituloLibro := "", estado := .vigente, resumen := "Artículo 96.- Las indicaciones geográficas y denominaciones de origen extranjeras podrán registrarse en Chile, de conformidad con las normas de esta ley. No pod", citasNormas := [] },
  { numero := "97", tituloLibro := "", estado := .vigente, resumen := "Artículo 97.- La solicitud de reconocimiento de una indicación geográfica o denominación de origen deberá indicar: a) Nombre, domicilio, Rol Unico Tributario, s", citasNormas := [] },
  { numero := "98", tituloLibro := "", estado := .vigente, resumen := "Artículo 98.- Tratándose de solicitudes de indicaciones geográficas o denominaciones de origen chilenas, relativas a productos silvoagropecuarios y agroindustri", citasNormas := [] },
  { numero := "99", tituloLibro := "", estado := .vigente, resumen := "Artículo 99.- La resolución que conceda el registro de una indicación geográfica o denominación de origen señalará: a) La indicación geográfica o denominación d", citasNormas := [] },
  { numero := "100", tituloLibro := "", estado := .vigente, resumen := "Artículo 100.- El registro de una indicación geográfica o denominación de origen tendrá duración indefinida. El registro podrá ser modificado en cualquier tiemp", citasNormas := [] },
  { numero := "101", tituloLibro := "", estado := .vigente, resumen := "Artículo 101.- Cualquier interesado podrá impetrar la declaración de nulidad del Registro de una indicación geográfica o denominación de origen, cuando se haya", citasNormas := [] },
  { numero := "102", tituloLibro := "", estado := .vigente, resumen := "Artículo 102.- En cuanto corresponda, las normas de los Títulos I y II y las disposiciones reglamentarias relativas a las marcas comerciales, serán aplicables a", citasNormas := [] },
  { numero := "103", tituloLibro := "", estado := .vigente, resumen := "Artículo 103.- Todos los productores, fabricantes o artesanos que desempeñan su actividad dentro de la zona geográfica delimitada, inclusive aquellos que no est", citasNormas := [] },
  { numero := "104", tituloLibro := "", estado := .vigente, resumen := "Artículo 104.- Las acciones civiles relativas al derecho de usar una indicación geográfica o denominación de origen registrada, y las destinadas a impedir el us", citasNormas := [] },
  { numero := "105", tituloLibro := "", estado := .vigente, resumen := "Artículo 105.- Serán condenados a pagar una multa a beneficio fiscal de 25 a 1.000 unidades tributarias mensuales: a) Los que maliciosamente designen un product", citasNormas := [] },
  { numero := "106", tituloLibro := "", estado := .vigente, resumen := "Artículo 106.- El titular cuyo derecho de propiedad industrial sea lesionado podrá demandar civilmente: a) La cesación de los actos que violen el derecho proteg", citasNormas := [] },
  { numero := "107", tituloLibro := "", estado := .vigente, resumen := "Artículo 107.- Las acciones civiles establecidas en el artículo 106 se tramitarán conforme al procedimiento sumario y corresponderán a cualquiera que tenga inte", citasNormas := [] },
  { numero := "108", tituloLibro := "", estado := .vigente, resumen := "Artículo 108.- La indemnización de perjuicios podrá determinarse, a elección del demandante, de conformidad con las reglas generales o de acuerdo con una de las", citasNormas := [] },
  { numero := "109", tituloLibro := "", estado := .vigente, resumen := "Artículo 109.- Sin perjuicio de las otras acciones contempladas en este Título, no responderán por daños y perjuicios las personas que hubieran comercializado p", citasNormas := [] },
  { numero := "110", tituloLibro := "", estado := .vigente, resumen := "Artículo 110.- El juez de la causa estará facultado para ordenar, en la sentencia, que el infractor proporcione las informaciones que posea sobre las personas q", citasNormas := [] },
  { numero := "111", tituloLibro := "", estado := .vigente, resumen := "Artículo 111.- En estos procesos, el juez apreciará la prueba según las reglas de la sana crítica.", citasNormas := [] },
  { numero := "112", tituloLibro := "", estado := .vigente, resumen := "Artículo 112.- Las medidas precautorias procederán en todos los asuntos que digan relación con infracciones a los derechos de propiedad industrial. Sin perjuici", citasNormas := [] },
  { numero := "113", tituloLibro := "", estado := .vigente, resumen := "Artículo 113.- Podrán solicitarse como medidas prejudiciales, las precautorias de que trata el Párrafo 2º del Título X de esta ley y las medidas contempladas en", citasNormas := [] },
  { numero := "Final", tituloLibro := "", estado := .vigente, resumen := "Artículo Final Artículo 114.- Derógase el decreto ley N° 958, de 1931, sobre Propiedad Industrial; los artículos 16 y 17 de la ley N° 18.591; el artículo 38 de", citasNormas := [958, 18591, 18681, 18935] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- No obstante lo dispuesto en el inciso segundo del artículo 39 de esta ley, sólo podrá solicitarse patente de invención sobre los medicamentos de t", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- A los plazos que se encontraren iniciados y a las resoluciones que se hubieren notificado con antelación a la vigencia de esta ley, les serán apli", citasNormas := [958] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°.- Las solicitudes de patentes de invención y modelos industriales que se encuentren en trámite y no contravengan la presente ley, continuarán su tra", citasNormas := [958] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°.- Esta ley empezará a regir el día en que se publique en el Diario Oficial el reglamento que de ella debe dictar el Presidente de la República, lo q", citasNormas := [] }
]

/-- Arreglo completo de los 151 artículos de ESTABLECE NORMAS APLICABLES A LOS PRIVILEGIOS INDUSTRIALES Y PROTECCION DE LOS DERECHOS DE PROPIEDAD INDUSTRIAL. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2 ++ bloque3

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NORMAS APLICABLES A LOS PRIVILEGIOS INDUSTRIALES Y PROTECCION DE LOS DERECHOS DE PROPIEDAD INDUSTRIAL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 151
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 151 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 30406 := rfl

end LeyChilena.LeyesCitadas.Ley_30406

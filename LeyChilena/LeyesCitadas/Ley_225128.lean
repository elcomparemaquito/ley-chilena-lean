/-
  LeyChilena/LeyesCitadas/Ley_225128.lean
  Cuerpo normativo completo de ESTABLECE NUEVA LEY DE MATRIMONIO CIVIL (idNorma BCN: 225128).
  Total: 111 artículos (vigentes: 100, derogados: 10, transitorios: 1).
  Generado automáticamente desde `data/corpus/225128.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_225128

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NUEVA LEY DE MATRIMONIO CIVIL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 225128
    nombreNorma := "ESTABLECE NUEVA LEY DE MATRIMONIO CIVIL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo primero.- Sustitúyese la Ley de Matrimonio Civil, de 10 de enero de 1884, por la siguiente: \"LEY DE MATRIMONIO CIVIL", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- La familia es el núcleo fundamental de la sociedad. El matrimonio es la base principal de la familia. La presente ley regula los requisitos para c", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- La facultad de contraer matrimonio es un derecho esencial inherente a la persona humana, si se tiene edad para ello. El matrimonio que se celebre", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Las materias de familia reguladas por esta ley deberán ser resueltas cuidando proteger siempre el interés superior de los hijos y del cónyuge más", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- La celebración del matrimonio exige que ambos contrayentes sean legalmente capaces, que hayan consentido libre y espontáneamente en contraerlo y q", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- No podrán contraer matrimonio: 1º Los que se hallaren ligados por vínculo matrimonial no disuelto; 2° Los que se hallaren ligados por un acuerdo d", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- No podrán contraer matrimonio entre sí los ascendientes y descendientes por consanguinidad o por afinidad, ni los colaterales por consanguinidad e", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- El cónyuge sobreviviente no podrá contraer matrimonio con el imputado contra quien se hubiere formalizado investigación por el homicidio de su cón", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Falta el consentimiento libre y espontáneo en los siguientes casos: 1º Si ha habido error acerca de la identidad de la persona del otro contrayent", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º.- Los que quisieren contraer matrimonio lo comunicarán por escrito, oralmente o por medio de lenguaje de señas, ante cualquier Oficial del Registro", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Al momento de comunicar los interesados su intención de celebrar el matrimonio, el Oficial del Registro Civil deberá proporcionarles información s", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Los cursos de preparación para el matrimonio, a que se refiere el artículo anterior, tendrán como objetivo promover la libertad y seriedad del con", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Se acompañará a la manifestación una constancia fehaciente del consentimiento para el matrimonio, dado por quien corresponda, si fuere necesario s", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Las personas pertenecientes a una etnia indígena, según el artículo 2º de la ley Nº 19.253, podrán solicitar que la manifestación, la información", citasNormas := [19253] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- En el momento de presentarse o hacerse la manifestación, los interesados rendirán información de dos testigos por lo menos, sobre el hecho de no t", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Inmediatamente después de rendida la información y dentro de los noventa días siguientes, deberá procederse a la celebración del matrimonio. Trans", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- No podrán ser testigos en las diligencias previas ni en la celebración del matrimonio: 1º Los menores de 18 años; 2º Los que se hallaren en interd", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- El matrimonio se celebrará ante el oficial del Registro Civil que intervino en la realización de las diligencias de manifestación e información. L", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- En el día de la celebración y delante de los contrayentes y testigos, el Oficial del Registro Civil dará lectura a la información mencionada en el", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- El Oficial del Registro Civil levantará acta de todo lo obrado, la que será firmada por él, por los testigos y por los cónyuges, si supieren y pud", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- Los matrimonios celebrados ante entidades religiosas que gocen de personalidad jurídica de derecho público producirán los mismos efectos que el ma", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Si los cónyuges se separaren de hecho, podrán, de común acuerdo, regular sus relaciones mutuas, especialmente los alimentos que se deban y las mat", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- El acuerdo que conste por escrito en alguno de los siguientes instrumentos otorgará fecha cierta al cese de la convivencia: a) escritura pública,", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- A falta de acuerdo, cualquiera de los cónyuges podrá solicitar que el procedimiento judicial que se sustancie para reglar las relaciones mutuas, c", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Las materias de conocimiento conjunto a que se refiere el artículo precedente se ajustarán al mismo procedimiento establecido para el juicio en el", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- El cese de la convivencia tendrá también fecha cierta a partir de la notificación de la demanda, en el caso del artículo 23. Asimismo, habrá fecha", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- La separación judicial podrá ser demandada por uno de los cónyuges si mediare falta imputable al otro, siempre que constituya una violación grave", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- Sin perjuicio de lo anterior, cualquiera de los cónyuges podrá solicitar al tribunal que declare la separación, cuando hubiere cesado la convivenc", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- La acción de separación es irrenunciable.", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- La separación podrá solicitarse también en el procedimiento a que dé lugar alguna de las acciones a que se refiere el artículo 23, o una denuncia", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Tratándose de cónyuges casados bajo el régimen de sociedad conyugal, cualquiera de ellos podrá solicitar al tribunal la adopción de las medidas pr", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Al declarar la separación, el juez deberá resolver todas y cada una de las materias que se señalan en el artículo 21, a menos que ya se encontrare", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- La separación judicial produce sus efectos desde la fecha en que queda ejecutoriada la sentencia que la decreta. Sin perjuicio de ello, la sentenc", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- La separación judicial deja subsistentes todos los derechos y obligaciones personales que existen entre los cónyuges, con excepción de aquellos cu", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- Por la separación judicial termina la sociedad conyugal o el régimen de participación en los gananciales que hubiere existido entre los cónyuges,", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- El derecho de los cónyuges a sucederse entre sí no se altera por la separación judicial. Se exceptúa el caso de aquél que hubiere dado lugar a la", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- No se alterará la filiación ya determinada ni los deberes y responsabilidades de los padres separados en relación con sus hijos. El juez adoptará", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- El hijo concebido una vez declarada la separación judicial de los cónyuges no goza de la presunción de paternidad establecida en el artículo 184 d", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- La reanudación de la vida en común de los cónyuges, con ánimo de permanencia, pone fin al procedimiento destinado a declarar la separación judicia", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Decretada la separación judicial en virtud del artículo 26, la reanudación de la vida en común sólo será oponible a terceros cuando se revoque jud", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- La reanudación de la vida en común, luego de la separación judicial, no revive la sociedad conyugal ni la participación en los gananciales, pero l", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- La reanudación de la vida en común no impide que los cónyuges puedan volver a solicitar la separación, si ésta se funda en hechos posteriores a la", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- El matrimonio termina: 1º Por la muerte de uno de los cónyuges; 2º Por la muerte presunta, cumplidos que sean los plazos señalados en el artículo", citasNormas := [21120] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- El matrimonio termina por la muerte presunta de uno de los cónyuges, cuando hayan transcurrido diez años desde la fecha de las últimas noticias, f", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- El matrimonio sólo podrá ser declarado nulo por alguna de las siguientes causales, que deben haber existido al tiempo de su celebración: a) Cuando", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- Es nulo el matrimonio que no se celebre ante el número de testigos hábiles determinados en el artículo 17.", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- La titularidad de la acción de nulidad del matrimonio corresponde a cualesquiera de los presuntos cónyuges, salvo las siguientes excepciones: a) L", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- La acción de nulidad del matrimonio sólo podrá intentarse mientras vivan ambos cónyuges, salvo los casos mencionados en las letras c) y d) del art", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- La acción de nulidad de matrimonio no prescribe por tiempo, salvo las siguientes excepciones: a) Suprimido. b) En los casos previstos en el artícu", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- Cuando, deducida la acción de nulidad fundada en la existencia de un matrimonio anterior, se adujere también la nulidad de este matrimonio, se res", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50.- La nulidad produce sus efectos desde la fecha en que queda ejecutoriada la sentencia que la declara, retrotrayéndose las partes al estado en que s", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51.- El matrimonio nulo que ha sido celebrado o ratificado ante el oficial del Registro Civil produce los mismos efectos civiles que el válido respecto", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52.- Se presume que los cónyuges han contraído matrimonio de buena fe y con justa causa de error, salvo que en el juicio de nulidad se probare lo contr", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53.- El divorcio pone término al matrimonio, pero no afectará en modo alguno la filiación ya determinada ni los derechos y obligaciones que emanan de e", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54.- El divorcio podrá ser demandado por uno de los cónyuges, por falta imputable al otro, siempre que constituya una violación grave de los deberes y", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55.- Sin perjuicio de lo anterior, el divorcio será decretado por el juez si ambos cónyuges lo solicitan de común acuerdo y acreditan que ha cesado su", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56.- La acción de divorcio pertenece exclusivamente a los cónyuges. Cualquiera de ellos podrá demandarlo, salvo cuando se invoque la causal contemplada", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57.- La acción de divorcio es irrenunciable y no se extingue por el mero transcurso del tiempo.", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58.- El interdicto por disipación es hábil para ejercer por sí mismo la acción de divorcio, sin perjuicio de su derecho a actuar por intermedio de repr", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- El divorcio producirá efectos entre los cónyuges desde que quede ejecutoriada la sentencia que lo declare. Sin perjuicio de ello, la sentencia eje", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60.- El divorcio pone fin a las obligaciones y derechos de carácter patrimonial cuya titularidad y ejercicio se funda en la existencia del matrimonio,", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- Si, como consecuencia de haberse dedicado al cuidado de los hijos o a las labores propias del hogar común, uno de los cónyuges no pudo desarrollar", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62.- Para determinar la existencia del menoscabo económico y la cuantía de la compensación, se considerará, especialmente, la duración del matrimonio y", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Artículo 63.- La compensación económica y su monto y forma de pago, en su caso, serán convenidos por los cónyuges, si fueren mayores de edad, mediante acuerdo q", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "Artículo 64.- A falta de acuerdo, corresponderá al juez determinar la procedencia de la compensación económica y fijar su monto. Si no se solicitare en la deman", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Artículo 65.- En la sentencia, además, el juez determinará la forma de pago de la compensación, para lo cual podrá establecer las siguientes modalidades: 1.- En", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Artículo 66.- Si el deudor no tuviere bienes suficientes para solucionar el monto de la compensación mediante las modalidades a que se refiere el artículo anter", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Artículo 67.- Solicitada la separación, sea que la demanda se presente directamente o de conformidad al artículo 29, o el divorcio, el juez, durante la audienci", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68.- Si el divorcio fuere solicitado de común acuerdo por ambos cónyuges, las partes podrán asistir a la audiencia a que se refiere el artículo anterio", citasNormas := [] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "Artículo 69.- En la audiencia preparatoria, el juez instará a las partes a conciliación y les propondrá personalmente bases de arreglo, procurando ajustar las e", citasNormas := [] },
  { numero := "70", tituloLibro := "", estado := .vigente, resumen := "Artículo 70.- Si las partes no alcanzaren acuerdo, el juez deberá pronunciarse sobre las medidas que se adoptarán en forma provisional, respecto de las materias", citasNormas := [] },
  { numero := "71", tituloLibro := "", estado := .derogado, resumen := "Artículo 71.- SUPRIMIDO", citasNormas := [] },
  { numero := "72", tituloLibro := "", estado := .derogado, resumen := "Artículo 72.- SUPRIMIDO", citasNormas := [] },
  { numero := "73", tituloLibro := "", estado := .derogado, resumen := "Artículo 73.- SUPRIMIDO", citasNormas := [] },
  { numero := "74", tituloLibro := "", estado := .derogado, resumen := "Artículo 74.- SUPRIMIDO", citasNormas := [] },
  { numero := "75", tituloLibro := "", estado := .derogado, resumen := "Artículo 75.- SUPRIMIDO", citasNormas := [] },
  { numero := "76", tituloLibro := "", estado := .derogado, resumen := "Artículo 76.- SUPRIMIDO", citasNormas := [] },
  { numero := "77", tituloLibro := "", estado := .derogado, resumen := "Artículo 77.- SUPRIMIDO", citasNormas := [] },
  { numero := "78", tituloLibro := "", estado := .derogado, resumen := "Artículo 78.- SUPRIMIDO", citasNormas := [] },
  { numero := "79", tituloLibro := "", estado := .derogado, resumen := "Artículo 79.- SUPRIMIDO", citasNormas := [] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "80", tituloLibro := "", estado := .vigente, resumen := "Artículo 80.- Los requisitos de forma y fondo del matrimonio serán los que establezca la ley del lugar de su celebración. Así, el matrimonio celebrado en país e", citasNormas := [] },
  { numero := "81", tituloLibro := "", estado := .vigente, resumen := "Artículo 81.- Los efectos de los matrimonios celebrados en Chile se regirán por la ley chilena, aunque los contrayentes sean extranjeros y no residan en Chile.", citasNormas := [] },
  { numero := "82", tituloLibro := "", estado := .vigente, resumen := "Artículo 82.- El cónyuge domiciliado en Chile podrá exigir alimentos del otro cónyuge ante los tribunales chilenos y de conformidad con la ley chilena. Del mism", citasNormas := [] },
  { numero := "83", tituloLibro := "", estado := .vigente, resumen := "Artículo 83.- El divorcio estará sujeto a la ley aplicable a la relación matrimonial al momento de interponerse la acción. Las sentencias de divorcio y nulidad", citasNormas := [] },
  { numero := "84", tituloLibro := "", estado := .vigente, resumen := "Artículo 84.- La ley que rija el divorcio y la nulidad del matrimonio se aplicará también a sus efectos.", citasNormas := [] },
  { numero := "85", tituloLibro := "", estado := .vigente, resumen := "Artículo 85.- La tramitación de la separación judicial, de la nulidad de matrimonio y del divorcio se regirá por lo dispuesto en este Capítulo y en las demás le", citasNormas := [] },
  { numero := "86", tituloLibro := "", estado := .vigente, resumen := "Artículo 86.- El proceso será reservado, a menos que el juez, fundadamente y a petición expresa de los cónyuges, resuelva lo contrario.", citasNormas := [] },
  { numero := "87", tituloLibro := "", estado := .vigente, resumen := "Artículo 87.- Será competente para conocer de las acciones de separación, nulidad o divorcio, el juzgado con competencia en materias de familia, del domicilio d", citasNormas := [] },
  { numero := "88", tituloLibro := "", estado := .vigente, resumen := "Artículo 88.- Los juicios de separación, nulidad o divorcio se tramitarán conforme al procedimiento que señale, para tal efecto, la ley sobre juzgados de famili", citasNormas := [] },
  { numero := "89", tituloLibro := "", estado := .vigente, resumen := "Artículo 89.- Las acciones que tengan por objetivo regular el régimen de alimentos, el cuidado personal de los hijos o la relación directa y regular que mantend", citasNormas := [] },
  { numero := "90", tituloLibro := "", estado := .vigente, resumen := "Artículo 90.- En el llamado a conciliación a que se refiere el artículo 67, se incluirán las materias señaladas en el inciso segundo de dicha disposición, aun c", citasNormas := [] },
  { numero := "91", tituloLibro := "", estado := .vigente, resumen := "Artículo 91.- Cuando se haya interpuesto solicitud de divorcio, en cualquier momento en que el juez advierta antecedentes que revelen que el matrimonio podría e", citasNormas := [] },
  { numero := "92", tituloLibro := "", estado := .derogado, resumen := "Artículo 92.- DEROGADO", citasNormas := [] },
  { numero := "segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo segundo.- Deróganse el Título XVII del Libro III del Código de Procedimiento Civil, y los artículos 753 a 757 que lo componen.", citasNormas := [] },
  { numero := "tercero", tituloLibro := "", estado := .vigente, resumen := "Artículo tercero.- Introdúcense las siguientes modificaciones en el Código Civil: 1) Deróganse los artículos 120 y 121. 2) Suprímese el artículo 122. 3) Reemplá", citasNormas := [] },
  { numero := "cuarto", tituloLibro := "", estado := .vigente, resumen := "Artículo cuarto.- Introdúcense las siguientes modificaciones en la ley Nº 4.808, sobre Registro Civil: 1) Modifícase el artículo 4º en el siguiente sentido: a)", citasNormas := [4808] },
  { numero := "quinto", tituloLibro := "", estado := .vigente, resumen := "Artículo quinto.- Introdúcense las siguientes modificaciones en la ley Nº 19.620, sobre adopción de menores: 1) Agrégase al artículo 20, el siguiente inciso qui", citasNormas := [19620] },
  { numero := "sexto", tituloLibro := "", estado := .vigente, resumen := "Artículo sexto.- Agrégase el siguiente artículo 48 ter, en la ley Nº 16.618, de Menores: \"Artículo 48 ter.- Cuando se deduzca una demanda de alimentos a favor d", citasNormas := [16618] },
  { numero := "s", tituloLibro := "", estado := .vigente, resumen := "Artículo séptimo.- Introdúcense las siguientes modificaciones en el Código Penal: 1) Sustitúyese el artículo 383 por el siguiente: \"Artículo 383.- El que engaña", citasNormas := [] },
  { numero := "octavo", tituloLibro := "", estado := .vigente, resumen := "Artículo octavo.- Introdúcense las siguientes modificaciones en el Código Orgánico de Tribunales: 1) Sustitúyese el número 2º del artículo 130 por el siguiente:", citasNormas := [] },
  { numero := "noveno", tituloLibro := "", estado := .vigente, resumen := "Artículo noveno.- Agrégase al artículo 2º del decreto ley Nº 3346, de 1978, Ley Orgánica del Ministerio de Justicia, la siguiente letra t), nueva: \"t) Administr", citasNormas := [3346] },
  { numero := "final", tituloLibro := "", estado := .vigente, resumen := "Artículo final.- Esta ley entrará en vigencia seis meses después de su publicación en el Diario Oficial. En esa fecha quedará derogada la actual Ley de Matrimon", citasNormas := [] },
  { numero := "#103", tituloLibro := "", estado := .transitorio, resumen := "ARTICULOS TRANSITORIOS", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- Mientras no se encuentren instalados los juzgados de familia, no se aplicará lo dispuesto en los artículos 87 y 88 de esta ley, regulándose la com", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Los matrimonios celebrados con anterioridad a la entrada en vigencia de esta ley se regirán por ella en lo relativo a la separación judicial, la n", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Los juicios de nulidad de matrimonio ya iniciados al momento de entrar en vigencia la presente ley continuarán sustanciándose conforme al procedim", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Los juicios por divorcio perpetuo o temporal ya iniciados con anterioridad a la vigencia de la presente ley continuarán tramitándose como juicios", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- La prosecución de los juicios a que se refieren los artículos 3º y 4º precedentes no impedirá que, una vez terminados por sentencia ejecutoriada,", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- Las personas que con anterioridad a la vigencia de la presente ley se hayan divorciado, temporal o perpetuamente, por sentencia ejecutoriada, tend", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- Las incapacidades referidas a los imputados que se establecen en los artículos 7º y 78 de la Ley de Matrimonio Civil se entenderán hechas a los pr", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Dentro de los seis meses siguientes a la fecha de publicación de esta ley se expedirán, por intermedio del Ministerio de Justicia, las normas regl", citasNormas := [] }
]

/-- Arreglo completo de los 111 artículos de ESTABLECE NUEVA LEY DE MATRIMONIO CIVIL. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NUEVA LEY DE MATRIMONIO CIVIL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 111
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 111 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 225128 := rfl

end LeyChilena.LeyesCitadas.Ley_225128

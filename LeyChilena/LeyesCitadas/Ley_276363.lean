/-
  LeyChilena/LeyesCitadas/Ley_276363.lean
  Cuerpo normativo completo de Ley 20.285 (Acceso a la Información Pública) (idNorma BCN: 276363).
  Total: 64 artículos (vigentes: 63, derogados: 0, transitorios: 1).
  Generado automáticamente desde `data/corpus/276363.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_276363

open LeyChilena.Kernel

/-- Referencia oficial BCN para Ley 20.285 (Acceso a la Información Pública). -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 276363
    nombreNorma := "Ley 20.285 (Acceso a la Información Pública)"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "primero", tituloLibro := "", estado := .vigente, resumen := "Artículo primero.- Apruébase la siguiente ley de transparencia de la función pública y de acceso a la información de la Administración del Estado:", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- La presente ley regula el principio de transparencia de la función pública, el derecho de acceso a la información de los órganos de la Administrac", citasNormas := [19880] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- Las disposiciones de esta ley serán aplicables a los ministerios, las intendencias, las gobernaciones, los gobiernos regionales, las municipalidad", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°.- La función pública se ejerce con transparencia, de modo que permita y promueva el conocimiento de los procedimientos, contenidos y decisiones que", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°.- Las autoridades, cualquiera que sea la denominación con que las designen la Constitución y las leyes, y los funcionarios de la Administración del", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°.- En virtud del principio de transparencia de la función pública, los actos y resoluciones de los órganos de la Administración del Estado, sus funda", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°.- Los actos y documentos que han sido objeto de publicación en el Diario Oficial y aquellos que digan relación con las funciones, competencias y res", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7°.- Los órganos de la Administración del Estado señalados en el artículo 2°, deberán mantener a disposición permanente del público, a través de sus si", citasNormas := [19862] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8°.- Cualquier persona podrá presentar un reclamo ante el Consejo si alguno de los organismos de la Administración no informa lo prescrito en el artícu", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9°.- Las reparticiones encargadas del control interno de los órganos u organismos de la Administración, tendrán la obligación de velar por la observanc", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Toda persona tiene derecho a solicitar y recibir información de cualquier órgano de la Administración del Estado, en la forma y condiciones que es", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- El derecho de acceso a la información de los órganos de la Administración del Estado reconoce, entre otros, los siguientes principios: a) Principi", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- La solicitud de acceso a la información será formulada por escrito o por sitios electrónicos y deberá contener: a) Nombre, apellidos y dirección d", citasNormas := [19880] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- En caso que el órgano de la Administración requerido no sea competente para ocuparse de la solicitud de información o no posea los documentos soli", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- La autoridad o jefatura o jefe superior del órgano o servicio de la Administración del Estado, requerido, deberá pronunciarse sobre la solicitud,", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Cuando la información solicitada esté permanentemente a disposición del público, o lo esté en medios impresos tales como libros, compendios, folle", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- La autoridad o jefatura o jefe superior del órgano o servicio de la Administración del Estado, requerido, estará obligado a proporcionar la inform", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- La información solicitada se entregará en la forma y por el medio que el requirente haya señalado, siempre que ello no importe un costo excesivo o", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Sólo se podrá exigir el pago de los costos directos de reproducción y de los demás valores que una ley expresamente autorice cobrar por la entrega", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- La entrega de copia de los actos y documentos se hará por parte del órgano requerido sin imponer condiciones de uso o restricciones a su empleo, s", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- Cuando la solicitud de acceso se refiera a documentos o antecedentes que contengan información que pueda afectar los derechos de terceros, la auto", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Las únicas causales de secreto o reserva en cuya virtud se podrá denegar total o parcialmente el acceso a la información, son las siguientes: 1. C", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- Los actos que una ley de quórum calificado declare secretos o reservados mantendrán ese carácter hasta que otra ley de la misma jerarquía deje sin", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- Los órganos de la Administración del Estado deberán mantener un índice actualizado de los actos y documentos calificados como secretos o reservado", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Vencido el plazo previsto en el artículo 14 para la entrega de la documentación requerida, o denegada la petición, el requirente tendrá derecho a", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- El Consejo notificará la reclamación al órgano de la Administración del Estado correspondiente y al tercero involucrado, si lo hubiere, mediante c", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- Cuando la resolución del Consejo que falle el reclamo declare que la información que lo motivó es secreta o reservada, también tendrán dicho carác", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- La resolución del reclamo se dictará dentro de quinto día hábil de vencido el plazo a que se refiere el artículo 25, sea que se hayan o no present", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- En contra de la resolución del Consejo que deniegue el acceso a la información, procederá el reclamo de ilegalidad ante la Corte de Apelaciones de", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- En caso que la resolución reclamada hubiere otorgado el acceso a la información denegada por un órgano de la Administración del Estado, la interpo", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- La Corte de Apelaciones dispondrá que el reclamo de ilegalidad sea notificado por cédula al Consejo y al tercero interesado, en su caso, quienes d", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Créase el Consejo para la Transparencia, como una corporación autónoma de derecho público, con personalidad jurídica y patrimonio propio. El domic", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- El Consejo tiene por objeto promover la transparencia de la función pública, fiscalizar el cumplimiento de las normas sobre transparencia y public", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- El Consejo tendrá las siguientes funciones y atribuciones: a) Fiscalizar el cumplimiento de las disposiciones de esta ley y aplicar las sanciones", citasNormas := [19628] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- Para el ejercicio de sus atribuciones, el Consejo podrá solicitar la colaboración de los distintos órganos del Estado. Podrá, asimismo, recibir to", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- Todos los actos y resoluciones del Consejo, así como sus fundamentos y los procedimientos que se utilicen, serán públicos, exceptuando aquella inf", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- La dirección y administración superiores del Consejo corresponderán a un Consejo Directivo integrado por cuatro consejeros designados por el Presi", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- No podrán ser designados consejeros los diputados y los senadores, los miembros del Tribunal Constitucional, los Ministros de la Corte Suprema, co", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- Los consejeros serán removidos por la Corte Suprema, a requerimiento del Presidente de la República, de la Cámara de Diputados mediante acuerdo ad", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Los consejeros, a excepción de aquél que desempeñe el cargo de Presidente del Consejo, percibirán una dieta equivalente a 15 unidades de fomento p", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- El Consejo Directivo adoptará sus decisiones por la mayoría de sus miembros y, en caso de empate, resolverá su Presidente. El quórum mínimo para s", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- Los estatutos del Consejo establecerán sus normas de funcionamiento. Los estatutos y sus modificaciones serán propuestos al Presidente de la Repúb", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- El Director del Consejo será su representante legal, y le corresponderán especialmente las siguientes funciones: a) Cumplir y hacer cumplir los ac", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- Las personas que presten servicios en el Consejo se regirán por el Código del Trabajo. Sin perjuicio de lo anterior, serán aplicables a este perso", citasNormas := [18575, 1263] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- El patrimonio del Consejo estará formado por: a) Los recursos que contemple anualmente la Ley de Presupuestos de la Nación. b) Los bienes muebles", citasNormas := [16271] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- La autoridad o jefatura o jefe superior del órgano o servicio de la Administración del Estado, requerido, que hubiere denegado infundadamente el a", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- La no entrega oportuna de la información en la forma decretada, una vez que ha sido ordenada por resolución a firme, será sancionada con multa de", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- El incumplimiento injustificado de las normas sobre transparencia activa se sancionará con multa de 20% a 50% de las remuneraciones del infractor.", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- Las sanciones previstas en este Título, deberán ser publicadas en los sitios electrónicos del Consejo y del respectivo órgano o servicio, dentro d", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- Las sanciones previstas en este título serán aplicadas por el Consejo, previa instrucción de una investigación sumaria o sumario administrativo, a", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- De conformidad a la disposición cuarta transitoria de la Constitución Política, se entenderá que cumplen con la exigencia de quórum calificado, lo", citasNormas := [20050] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- La primera designación de consejeros del Consejo para la Transparencia, se hará a los sesenta días de la entrada en vigencia de la presente ley. E", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- El mayor gasto que represente la aplicación de esta ley durante el primer año de su vigencia, se financiará mediante transferencias del ítem 50-01", citasNormas := [] },
  { numero := "segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo segundo.- Introdúcense las siguientes modificaciones a la Ley Orgánica Constitucional sobre Bases Generales de la Administración del Estado, cuyo texto", citasNormas := [1] },
  { numero := "tercero", tituloLibro := "", estado := .vigente, resumen := "Artículo tercero.- Reemplázase el inciso segundo del artículo 16 de la ley N° 19.880, sobre Bases de los Procedimientos Administrativos, por el siguiente: \"En c", citasNormas := [19880] },
  { numero := "cuarto", tituloLibro := "", estado := .vigente, resumen := "Artículo cuarto.- Introdúcense las siguientes modificaciones en la ley Nº 18.695, Orgánica Constitucional de Municipalidades, cuyo texto refundido, coordinado y", citasNormas := [18695, 1] },
  { numero := "quinto", tituloLibro := "", estado := .vigente, resumen := "Artículo quinto.- Modifícase la Ley de Organización y Atribuciones de la Contraloría General de la República, Nº 10.336, incorporándose en el Título X, el sigui", citasNormas := [] },
  { numero := "sexto", tituloLibro := "", estado := .vigente, resumen := "Artículo sexto.- El Congreso Nacional se rige por el principio de la transparencia en el ejercicio de la función pública consagrado en el inciso segundo del art", citasNormas := [] },
  { numero := "s", tituloLibro := "", estado := .vigente, resumen := "Artículo séptimo.- Modifícase la Ley Orgánica Constitucional del Banco Central, contenida en el ARTÍCULO PRIMERO de la ley N° 18.840, en lo siguiente: a) Incorp", citasNormas := [18840] },
  { numero := "octavo", tituloLibro := "", estado := .vigente, resumen := "Artículo octavo.- Los Tribunales que forman parte del Poder Judicial, de acuerdo a lo establecido en el artículo 5º del Código Orgánico de Tribunales, a través", citasNormas := [19940] },
  { numero := "noveno", tituloLibro := "", estado := .vigente, resumen := "Artículo noveno.- El Ministerio Público, el Tribunal Constitucional y la Justicia Electoral se rigen por el principio de transparencia en el ejercicio de la fun", citasNormas := [] },
  { numero := "d", tituloLibro := "", estado := .vigente, resumen := "Artículo décimo.- El principio de la transparencia de la función pública consagrado en el inciso segundo del artículo 8º de la Constitución Política y en los ar", citasNormas := [18046] },
  { numero := "und", tituloLibro := "", estado := .vigente, resumen := "Artículo undécimo.- Derógase el artículo 8º del decreto ley Nº 488, de 1925.", citasNormas := [488] },
  { numero := "transitorio", tituloLibro := "", estado := .transitorio, resumen := "Artículo transitorio.- La presente ley entrará en vigencia ocho meses después de publicada en el Diario Oficial, salvo el artículo 2º transitorio de la Ley de T", citasNormas := [] }
]

/-- Arreglo completo de los 64 artículos de Ley 20.285 (Acceso a la Información Pública). -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1

/-- Instancia de `CuerpoNormativoCompleto` para Ley 20.285 (Acceso a la Información Pública). -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 64
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 64 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 276363 := rfl

end LeyChilena.LeyesCitadas.Ley_276363

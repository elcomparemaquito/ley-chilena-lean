/-
  LeyChilena/LeyesCitadas/Ley_61438.lean
  Cuerpo normativo completo de ESTABLECE NORMAS SOBRE PROTECCION DE LOS DERECHOS DE LOS CONSUMIDORES (idNorma BCN: 61438).
  Total: 148 artículos (vigentes: 147, derogados: 1, transitorios: 0).
  Generado automáticamente desde `data/corpus/61438.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_61438

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NORMAS SOBRE PROTECCION DE LOS DERECHOS DE LOS CONSUMIDORES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 61438
    nombreNorma := "ESTABLECE NORMAS SOBRE PROTECCION DE LOS DERECHOS DE LOS CONSUMIDORES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- La presente ley tiene por objeto normar las relaciones entre proveedores y consumidores, establecer las infracciones en perjuicio del consumidor y", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Quedan sujetos a las disposiciones de esta ley: a) Los actos jurídicos que, de conformidad a lo preceptuado en el Código de Comercio u otras dispo", citasNormas := [19472] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º bis.- No obstante lo prescrito en el artículo anterior, las normas de esta ley no serán aplicables a las actividades de producción, fabricación, imp", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Son derechos y deberes básicos del consumidor: a) La libre elección del bien o servicio. El silencio no constituye aceptación en los actos de cons", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º bis.- El consumidor podrá poner término unilateralmente al contrato en el plazo de 10 días contados desde la recepción del producto o desde la contr", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º ter.- En el caso de prestaciones de servicios educacionales de nivel superior, proporcionadas por centros de formación técnica, institutos profesion", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Los derechos establecidos por la presente ley son irrenunciables anticipadamente por los consumidores.", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- Se entenderá por Asociación de Consumidores la organización constituida por personas naturales o jurídicas, independientes de todo interés económi", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- Las asociaciones de consumidores se regirán por lo dispuesto en esta ley, y en lo no previsto en ella por el decreto ley Nº 2.757, de 1979, del Mi", citasNormas := [2757, 20500] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- Además de las causales de disolución indicadas en el artículo 18 del decreto ley Nº 2.757, de 1979, las organizaciones de consumidores pueden ser", citasNormas := [2757] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Las organizaciones a que se refiere el presente párrafo podrán realizar las siguientes actividades: a) Difundir el conocimiento de las disposicion", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º.- Las organizaciones de que trata este párrafo en ningún caso podrán: a) Constituirse u operar con la finalidad de redistribuir sus fondos a sus mie", citasNormas := [18045] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- No podrán ser integrantes del consejo directivo de una organización de consumidores: a) El que hubiere sido condenado por delitos concursales cont", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Tampoco podrán ser integrantes del consejo directivo de una organización de consumidores quienes ejerzan cargos de elección popular ni los conseje", citasNormas := [] },
  { numero := "11 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 11 bis.- Créase un Fondo Concursable, destinado al financiamiento de iniciativas que las Asociaciones de Consumidores constituidas según lo dispuesto e", citasNormas := [] },
  { numero := "11 ter", tituloLibro := "", estado := .vigente, resumen := "Artículo 11 ter.- Se reconocerá el carácter de asociación nacional de consumidores a aquellas asociaciones que operen en ocho o más regiones del país, lo que de", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Todo proveedor de bienes o servicios estará obligado a respetar los términos, condiciones y modalidades conforme a las cuales se hubiere ofrecido", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12 A.- En los contratos celebrados por medios electrónicos, y en aquéllos en que se aceptare una oferta realizada a través de catálogos, avisos o cualq", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12 B.- Los proveedores de servicios de telecomunicaciones que realicen ofertas conjuntas deberán ofrecer individualmente cada uno de los servicios y pl", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Los proveedores no podrán negar injustificadamente la venta de bienes o la prestación de servicios comprendidos en sus respectivos giros en las co", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Cuando con conocimiento del proveedor se expendan productos con alguna deficiencia, usados o refaccionados o cuando se ofrezcan productos en cuya", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- Los sistemas de seguridad y vigilancia que, en conformidad a las leyes que los regulan, mantengan los establecimientos comerciales están especialm", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15 A.- Los proveedores que ofrezcan servicios de estacionamiento de acceso al público general, cualquiera sea el medio de pago utilizado, se regirán po", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15 B.- Los prestadores institucionales de salud, sean éstos de carácter público o privado, no podrán realizar cobro alguno por los servicios de estacio", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15 C.- A quien administre el servicio de estacionamiento en la vía pública sólo le será aplicable lo dispuesto en los números 1, 2 y 3 del artículo 15", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- No producirán efecto alguno en los contratos de adhesión las cláusulas o estipulaciones que: a) Otorguen a una de las partes la facultad de dejar", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16 A. Declarada la nulidad de una o varias cláusulas o estipulaciones de un contrato de adhesión, por aplicación de alguna de las normas del artículo 1", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16 B. El procedimiento a que se sujetará la tramitación de las acciones tendientes a obtener la declaración de nulidad de cláusulas contenidas en contr", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- Los contratos de adhesión relativos a las actividades regidas por la presente ley deberán estar escritos de modo claramente legible, con un tamaño", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 A.- Los proveedores de bienes y servicios cuyas condiciones estén expresadas en contratos de adhesión deberán informar en términos simples el cobro", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 B.- Los contratos de adhesión de servicios crediticios, de seguros y, en general, de cualquier producto financiero, elaborados por bancos e instituc", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 C.- Los contratos de adhesión de productos y servicios financieros deberán contener al inicio una hoja con un resumen estandarizado de sus principal", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 D.- Los proveedores de productos o servicios financieros pactados por contratos de adhesión deberán comunicar periódicamente, y dentro del plazo máx", citasNormas := [16250] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 E.- El consumidor afectado podrá solicitar la nulidad de una o varias cláusulas o estipulaciones que infrinjan el artículo 17 B. Esta nulidad podrá", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 F.- Los proveedores de servicios o productos financieros y de seguros al público en general, no podrán enviar productos o contratos representativos", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 G.- Los proveedores deberán informar la carga anual equivalente en toda publicidad de operaciones de crédito en que se informe una cuota o tasa de i", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 H.- Los proveedores de productos o servicios financieros no podrán ofrecer o vender productos o servicios de manera atada. Se entiende que un produc", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 I.- Cuando el consumidor haya otorgado un mandato, una autorización o cualquier otro acto jurídico para que se pague automáticamente el todo o parte", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 J.- Los proveedores de productos o servicios financieros deberán elaborar y disponer, para cada persona natural que se obliga como avalista o como f", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 K.- El incumplimiento por parte de un proveedor de lo dispuesto en los artículos 17 B a 17 J, en el artículo 17 M, y en los reglamentos dictados par", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 L.- Los proveedores de servicios o productos financieros que entreguen la información que se exige en esta ley de manera que induzca a error al cons", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17 M.- Los proveedores de productos o servicios financieros pactados por contrato de adhesión garantizados por cualquier tipo de garantía estarán oblig", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Constituye infracción a las normas de la presente ley el cobro de un precio superior al exhibido, informado o publicitado.", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- El consumidor tendrá derecho a la reposición del producto o, en su defecto, a optar por la bonificación de su valor en la compra de otro o por la", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- En los casos que a continuación se señalan, sin perjuicio de la indemnización por los daños ocasionados, el consumidor podrá optar entre la repara", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- El ejercicio de los derechos que contemplan los artículos 19 y 20 deberá hacerse efectivo ante el vendedor dentro de los tres meses siguientes a l", citasNormas := [825] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- Los productos que los proveedores, siendo éstos distribuidores o comerciantes, hubieren debido reponer a los consumidores y aquellos por los que d", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- Comete infracción a las disposiciones de la presente ley el proveedor que, en la venta de un bien o en la prestación de un servicio, actuando con", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Las infracciones a lo dispuesto en esta ley serán sancionadas con multa de hasta 300 unidades tributarias mensuales, si no tuvieren señalada una s", citasNormas := [20416] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24 A.- Tratándose de infracciones que afecten el interés colectivo o difuso de los consumidores, el tribunal graduará la multa de acuerdo a lo señalado", citasNormas := [20416] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- El que suspendiere, paralizare o no prestare, sin justificación, un servicio previamente contratado y por el cual se hubiere pagado derecho de con", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25 A.- En los casos de suspensión, paralización o no prestación injustificada de uno de los servicios señalados en el inciso segundo del artículo 25, e", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- Las acciones que persigan la responsabilidad contravencional que se sanciona por la presente ley prescribirán en el plazo de dos años, contado des", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- Las restituciones pecuniarias que las partes deban hacerse en conformidad a esta ley, serán reajustadas según la variación experimentada por el In", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- Comete infracción a las disposiciones de esta ley el que, a sabiendas o debiendo saberlo y a través de cualquier tipo de mensaje publicitario indu", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28 A.- Asimismo, comete infracción a la presente ley el que, a través de cualquier tipo de mensaje publicitario, produce confusión en los consumidores", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28 B.- Toda comunicación promocional o publicitaria enviada por correo electrónico deberá indicar la materia o asunto sobre el que versa, la identidad", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- El que estando obligado a rotular los bienes o servicios que produzca, expenda o preste, no lo hiciere, o faltare a la verdad en la rotulación, la", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Los proveedores deberán dar conocimiento al público de los precios de los bienes que expendan o de los servicios que ofrezcan, con excepción de lo", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- En las denuncias que se formulen por publicidad falsa, el tribunal competente, de oficio o previa solicitud del Servicio o del particular afectado", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- La información básica comercial de los servicios y de los productos de fabricación nacional o de procedencia extranjera, así como su identificació", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- La información que se consigne en los productos, etiquetas, envases, empaques o en la publicidad y difusión de los bienes y servicios deberá ser s", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- En los casos de publicidad falsa o engañosa, podrá el tribunal competente, de oficio o a solicitud del denunciante, exigir del respectivo medio de", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- En toda promoción u oferta se deberá informar al consumidor sobre las bases de la misma y el tiempo o plazo de su duración. No se entenderá cumpli", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- Cuando se trate de promociones en que el incentivo consista en la participación en concursos o sorteos, el anunciante deberá informar al público s", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- En toda operación de consumo en que se conceda crédito directo al consumidor, el proveedor deberá poner a disposición de éste la siguiente informa", citasNormas := [19628] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- Los intereses se aplicarán solamente sobre los saldos insolutos del crédito concedido y los pagos no podrán ser exigidos por adelantado, salvo acu", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- Cometerán infracción a la presente ley, los proveedores que cobren intereses por sobre el interés máximo convencional a que se refiere la ley Nº 1", citasNormas := [18010] },
  { numero := "39", tituloLibro := "", estado := .derogado, resumen := "Artículo 39 A.- Derogado.", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39 B.- Si se cobra extrajudicialmente créditos impagos del proveedor, el consumidor siempre podrá pagar directamente a éste el total de la deuda vencid", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39-C.- No obstante lo señalado en el epígrafe del presente párrafo 3º, se aplicará lo dispuesto en los incisos tercero y siguientes del artículo 37, y", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- En los contratos de prestación de servicios cuyo objeto sea la reparación de cualquier tipo de bienes, se entenderá implícita la obligación del pr", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- El prestador de un servicio, incluido el servicio de reparación, estará obligado a señalar por escrito en la boleta, recibo u otro documento, el p", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- Se entenderán abandonadas en favor del proveedor las especies que le sean entregadas en reparación, cuando no sean retiradas en el plazo de un año", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- El proveedor que actúe como intermediario en la prestación de un servicio responderá directamente frente al consumidor por el incumplimiento de la", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- Las disposiciones del presente párrafo sólo se aplicarán en lo no previsto por las normas especiales que regulan la provisión de determinados bien", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- Tratándose de productos cuyo uso resulte potencialmente peligroso para la salud o integridad física de los consumidores o para la seguridad de sus", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- Todo fabricante, importador o distribuidor de bienes o prestador de servicios que, con posterioridad a la introducción de ellos en el mercado, se", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- Declarada judicialmente o determinada por la autoridad competente de acuerdo a las normas especiales a que se refiere el artículo 44, la peligrosi", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- En el supuesto a que se refiere el inciso primero del artículo anterior, el proveedor de la mercancía deberá, a su costa, cambiarla a los consumid", citasNormas := [] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- El incumplimiento de las obligaciones contempladas en este párrafo sujetará al responsable a las sanciones contravencionales correspondientes y lo", citasNormas := [] },
  { numero := "49 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 49 bis.- Los fabricantes e importadores de videojuegos deberán colocar en los envases, soportes o plataformas en que comercialicen dichos productos ley", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50.- Las denuncias y acciones que derivan de esta ley se ejercerán frente a actos, omisiones o conductas que afecten el ejercicio de cualquiera de los", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 A.- Las denuncias presentadas en defensa del interés individual podrán interponerse, a elección del consumidor, ante el juzgado de policía local cor", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 B.- En lo no previsto por el procedimiento establecido en el párrafo 2° de este Título, se estará a lo dispuesto en las leyes N°s. 18.287 y 15.231 y", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 C.- La denuncia, querella o demanda ante el juzgado de policía local no requerirán de patrocinio de abogado habilitado. Las partes o interesados pod", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 D.- En aquellos casos en los que en virtud de esta ley se interponga demanda en contra de una persona jurídica, su notificación se efectuará al repr", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 E.- En aquellos casos en los que, en virtud de esta ley, se interponga ante tribunales una denuncia o demanda que carezca de fundamento plausible, e", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 F.- Si durante un procedimiento el juez que conoce del mismo tomare conocimiento de la existencia de bienes susceptibles de causar daño, ordenará su", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 G.- Las causas cuya cuantía, de acuerdo al monto de lo pedido, no exceda de diez unidades tributarias mensuales, se tramitarán conforme a las normas", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 H.- El conocimiento de la acción ejercida a título individual para obtener la debida indemnización de los perjuicios que tuvieren lugar por infracci", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50 I.- El mismo procedimiento señalado en el artículo precedente se aplicará en caso de que el consumidor escoja perseguir la responsabilidad contraven", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51.- El procedimiento señalado en este párrafo se aplicará cuando se vea afectado el interés colectivo o difuso de los consumidores. En este procedimie", citasNormas := [1, 211] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52.- El tribunal examinará la demanda, la declarará admisible y le dará tramitación, una vez que verifique la concurrencia de los siguientes elementos:", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53.- En la misma resolución en que se rechace la reposición interpuesta contra la resolución que declaró admisible la demanda y se ordene contestar o s", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53 A.- Durante el juicio y hasta la dictación de la sentencia definitiva inclusive, el juez podrá ordenar, de acuerdo a las características que les sea", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53 B.- El juez podrá llamar a conciliación cuantas veces estime necesario durante el proceso. Por su parte, el demandado podrá realizar ofertas de aven", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53 C.- En la sentencia que acoja la demanda, el juez, además de lo dispuesto en el artículo 170 del Código de Procedimiento Civil, deberá: a) Declarar", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54.- La sentencia ejecutoriada que declare la responsabilidad del o los demandados producirá efecto erga omnes, con excepción de aquellos procesos que", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 A.- Corresponderá al secretario del tribunal fijar el contenido de los avisos, procurando que su texto sea claro y comprensible para los interesados", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 B.- Los interesados podrán comparecer al juicio ejerciendo sus derechos, con el patrocinio de abogado o personalmente. Sin perjuicio de lo dispuesto", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 C.- Los interesados deberán presentarse a ejercer sus derechos establecidos en la sentencia, ante el mismo tribunal en que se tramitó el juicio, den", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 D.- La presentación que efectúe el interesado en el juicio, ejerciendo sus derechos conforme al inciso primero del artículo anterior, se limitará ún", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 E.- Vencido el plazo de noventa días establecido en el artículo 54 C, y designado el procurador común, si corresponde, se dará traslado al demandado", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 F.- El demandado deberá efectuar las reparaciones o consignar íntegramente en la cuenta corriente del tribunal el monto de las indemnizaciones, dent", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 G.- Si la sentencia no es cumplida por el demandado, la ejecución se efectuará, a través del procurador común, en un único procedimiento, por el mon", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 H.- El procedimiento a que se refiere este párrafo tiene por finalidad la obtención de una solución expedita, completa y transparente, en caso de co", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 I.- La resolución que dé inicio al procedimiento, cuando haya sido dictada en virtud de una denuncia fundada de una asociación de consumidores, orde", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 J.- El plazo máximo de duración del procedimiento será de tres meses, contado a partir del tercer día de la notificación al proveedor de la resoluci", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 K.- Notificada la resolución que dé inicio al procedimiento, el proveedor tendrá un plazo de cinco días para manifestar por escrito al Servicio su v", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 L.- La manifestación por la que el proveedor acepte someterse al procedimiento será informada en el sitio web del Servicio en el plazo de cinco días", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 M.- Durante el procedimiento, el Servicio podrá solicitar los antecedentes que sean necesarios para el cumplimiento de los fines del primero, especi", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 N.- Durante la tramitación del procedimiento, las asociaciones de consumidores que participen y los consumidores potencialmente afectados podrán for", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 Ñ.- La comparecencia de los proveedores a las audiencias que se fijen deberá realizarse por un apoderado facultado expresamente para transigir. En e", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 O.- A solicitud del proveedor, el Servicio decretará reserva de aquellos antecedentes que contengan fórmulas, estrategias o secretos comerciales, si", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 P.- En caso de llegar a un acuerdo, el Servicio dictará una resolución que establecerá los términos de éste y las obligaciones que asume cada una de", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 Q.- Para que el acuerdo contenido en la resolución dictada por el Servicio produzca efecto erga omnes, deberá ser aprobado por el juez de letras en", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 R.- La notificación de las resoluciones que este párrafo establece se efectuará por carta certificada, entendiéndose practicada al tercer día hábil", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54 S.- Un reglamento dictado por el Ministerio de Economía, Fomento y Turismo establecerá las normas que sean necesarias para la adecuada aplicación de", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55.- El Servicio Nacional del Consumidor deberá otorgar un sello SERNAC a los contratos de adhesión de bancos e instituciones financieras, establecimie", citasNormas := [251] }
]

private def bloque3 : Array ArticuloFormal := #[
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55 A.- El Servicio Nacional del Consumidor tendrá sesenta días para pronunciarse sobre una solicitud de otorgamiento de sello SERNAC, contados desde la", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55 B.- El proveedor que tenga contratos con sello SERNAC y ofrezca a los consumidores la contratación de un producto o servicio financiero de los enume", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55 C.- El sello SERNAC se podrá revocar mediante resolución exenta del Director del Servicio Nacional del Consumidor. La pérdida o revocación del sello", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55 D.- Los proveedores que promocionen o distribuyan un contrato de adhesión de un producto o servicio financiero con sello SERNAC, sin tenerlo, o que", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56.- El servicio de atención al cliente requerido para dar cumplimiento a la condición dispuesta en el número 2 del inciso primero del artículo 55 será", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 A.- El mediador y el árbitro financiero requeridos para dar cumplimiento a la condición dispuesta en el número 3 del inciso primero del artículo 55,", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 B.- Para integrar la nómina indicada en el artículo anterior, los postulantes a mediadores deberán acreditar al Servicio Nacional del Consumidor que", citasNormas := [19880] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 C.- El mediador sólo podrá realizar propuestas de acuerdo en una controversia, queja o reclamación de su competencia de acuerdo al inciso primero de", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 D.- El consumidor que no hubiere aceptado la respuesta del servicio de atención al cliente, podrá solicitar la designación de un mediador o de un ár", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 E.- El árbitro financiero se sujetará a las reglas aplicables a los árbitros de derecho con facultades de arbitrador en cuanto al procedimiento, el", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 F.- El mediador y el árbitro financiero notificarán la propuesta de acuerdo o la sentencia, según corresponda, al consumidor, al proveedor a través", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 G.- Los servicios de atención al cliente deberán comunicar a los administradores de los proveedores señalados en este Título y, en el caso de provee", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56 H.- En caso de que el proveedor no cumpla con la propuesta de acuerdo de un mediador debidamente aceptada por las partes, o con la sentencia definit", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57.- El Servicio Nacional del Consumidor (en esta ley también el \"Servicio\") será un servicio público descentralizado, con personalidad jurídica y patr", citasNormas := [3551, 19882, 1263] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58.- El Servicio Nacional del Consumidor deberá velar por el cumplimiento de las disposiciones de la presente ley y demás normas que digan relación con", citasNormas := [20416, 211, 2, 19882] },
  { numero := "58 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 58 bis.- Los jueces de letras y de policía local deberán remitir al Servicio Nacional del Consumidor copia autorizada de las sentencias definitivas que", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- El Director Nacional será el jefe superior del Servicio y tendrá su representación judicial y extrajudicial. Será nombrado por el Presidente de la", citasNormas := [18046] },
  { numero := "59 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 59 bis.- El personal del Servicio habilitado como fiscalizador tendrá el carácter de ministro de fe respecto de los hechos constitutivos de infraccione", citasNormas := [] },
  { numero := "59 ter", tituloLibro := "", estado := .vigente, resumen := "Artículo 59 ter.- Los funcionarios y demás personas que presten servicios en el Servicio Nacional del Consumidor estarán obligados a guardar reserva sobre toda", citasNormas := [19880, 29, 18834, 1, 18575] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60.- El patrimonio del Servicio Nacional del Consumidor estará formado por: a) Los bienes muebles e inmuebles, corporales e incorporales, de la ex-Dire", citasNormas := [18959] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- Las multas a que se refiere esta ley serán de beneficio fiscal.", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62.- El Ministerio de Economía, Fomento y Turismo dictará uno o más reglamentos para regular las disposiciones de esta ley. Tratándose de materias regi", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- La presente ley entrará en vigencia noventa días después de su publicación en el Diario Oficial.", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Derógase la ley Nº 18.223, con excepción de sus artículos 5º y 13, así como toda otra disposición legal contraria a lo preceptuado por la presente", citasNormas := [18223] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Las organizaciones de consumidores existentes a la fecha de entrada en vigencia de la presente ley, serán consideradas asociaciones de consumidore", citasNormas := [19250] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Las normas establecidas en el artículo 17 de la presente ley, entrarán en vigencia después de un año, contado desde su publicación en el Diario Of", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- Facúltase al Presidente de la República, para que dentro del plazo de 180 días contados desde la publicación de la presente ley, mediante un decre", citasNormas := [19496] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°.- Durante la vigencia del estado de excepción constitucional de catástrofe por calamidad pública, a propósito de la pandemia de COVID-19, declarado", citasNormas := [] }
]

/-- Arreglo completo de los 148 artículos de ESTABLECE NORMAS SOBRE PROTECCION DE LOS DERECHOS DE LOS CONSUMIDORES. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2 ++ bloque3

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NORMAS SOBRE PROTECCION DE LOS DERECHOS DE LOS CONSUMIDORES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 148
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 148 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 61438 := rfl

end LeyChilena.LeyesCitadas.Ley_61438

/-
  LeyChilena/LeyesCitadas/Ley_6369.lean
  Cuerpo normativo completo de DL 825 (Ley sobre Impuesto a las Ventas y Servicios / IVA) (idNorma BCN: 6369).
  Total: 115 artículos (vigentes: 107, derogados: 7, transitorios: 1).
  Generado automáticamente desde `data/corpus/6369.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_6369

open LeyChilena.Kernel

/-- Referencia oficial BCN para DL 825 (Ley sobre Impuesto a las Ventas y Servicios / IVA). -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 6369
    nombreNorma := "DL 825 (Ley sobre Impuesto a las Ventas y Servicios / IVA)"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°- Establécese, a beneficio fiscal, un impuesto sobre las ventas y servicios, que se regirá por las normas de la presente ley", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°- Para los efectos de esta ley, salvo que la naturaleza del texto implique otro significado, se entenderá: 1°) Por \"venta\", toda convención independi", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°- Son contribuyentes, para los efectos de esta ley, las personas naturales o jurídicas, incluyendo las comunidades y las sociedades de hecho, que rea", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3° bis. También será contribuyente del impuesto establecido en esta ley y en la forma establecida en el presente artículo, el operador de una plataform", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°- Estarán gravadas con el impuesto de esta ley las ventas de bienes corporales muebles e inmuebles ubicados en territorio nacional, independientement", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°- El impuesto establecido en esta ley gravará los servicios prestados o utilizados en el territorio nacional, sea que la remuneración correspondiente", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°- Los impuestos de la presente ley afectarán también al Fisco, instituciones semifiscales, organismos de administración autónoma, municipales y a las", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7°- Los impuestos que establece esta ley se aplicarán sin perjuicio de los tributos especiales contemplados en otras leyes que gravan la venta, producc", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8°- El impuesto de este Título afecta a las ventas y servicios. Para estos efectos serán consideradas también como ventas y servicios según corresponda", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 9°- El impuesto establecido en este Título se devengará: a) En las ventas de bienes corporales muebles y prestaciones de servicios, en la fecha de emis", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10°- El impuesto establecido en el presente Título afectará al vendedor, sea que celebre una convención que esta ley defina como venta o equipare a ven", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11°- Sin perjuicio de lo dispuesto en el artículo anterior, serán considerados sujetos del impuesto: a) El importador, habitual o no; b) El comprador o", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12°- Estarán exentos del impuesto establecido en este Título: A.- Las ventas y demás operaciones que recaigan sobre los siguientes bienes: 1º. Los vehí", citasNormas := [19300, 1939, 20564, 16643, 3500] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13°- Estarán liberadas del impuesto de este Título las siguientes empresas e instituciones: 1) Las empresas radioemisoras y concesionarios de canales d", citasNormas := [10621] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14°- Los contribuyentes afectos a las disposiciones del presente Título pagarán el impuesto con una tasa de 19% sobre la base imponible.", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15°- Para los efectos de este impuesto, la base imponible de las ventas o servicios estará constituida, salvo disposición en contrario de la presente l", citasNormas := [826] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16°- En los casos que a continuación se señalan, se entenderá por base imponible: a) En las importaciones, el valor aduanero de los bienes que se inter", citasNormas := [9613, 17235] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17°- En el caso de arrendamiento de inmuebles amoblados, inmuebles con instalaciones o maquinarias que permitan el ejercicio de alguna actividad comerc", citasNormas := [17235] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18°- En los casos de permutas o de otras convenciones por las cuales las partes se obligan a transferirse recíprocamente el dominio de bienes corporale", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19°- Cuando se dieren en pago de un servicio bienes corporales muebles o inmuebles, se tendrá como precio del servicio, para los fines del impuesto de", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20°- Constituye débito fiscal mensual la suma de los impuestos recargados en las ventas y servicios efectuados en el período tributario respectivo. El", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21°- Del impuesto determinado, o débito fiscal, se deducirán los impuestos de este Título correspondientes a: 1°.- Las bonificaciones y descuentos otor", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22°- Sin perjuicio de lo dispuesto en el artículo anterior, los contribuyentes que hubiesen facturado indebidamente un débito fiscal superior al que co", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23°- Los contribuyentes afectos al pago del tributo de este Título tendrán derecho a un crédito fiscal contra el débito fiscal determinado por el mismo", citasNormas := [19983] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24°- Del crédito calculado con arreglo a las normas del artículo anterior, deberán deducirse los impuestos correspondientes a las cantidades recibidas", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25°- Para hacer uso del crédito fiscal, el contribuyente deberá acreditar que el impuesto le ha sido recargado en las respectivas facturas, o pagado se", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26°- Si de la aplicación de las normas contempladas en los artículos precedentes resultare un remanente de crédito en favor del contribuyente, respecto", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27°- Para los efectos de imputar los remanentes de crédito fiscal a los débitos que se generen por las operaciones realizadas en los períodos tributari", citasNormas := [] },
  { numero := "27 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 27 bis.- Los contribuyentes gravados con el impuesto del Título II de esta ley y los exportadores que tengan remanentes de crédito fiscal, determinados", citasNormas := [] },
  { numero := "27 ter", tituloLibro := "", estado := .vigente, resumen := "Artículo 27 ter.- Los contribuyentes gravados con los impuestos de los Títulos II y III de esta ley, que tengan la calidad de acreedores en un Procedimiento Con", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28°- En los casos de término de giro, el saldo de crédito que hubiere quedado en favor del contribuyente podrá ser imputado por éste al impuesto del pr", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29°- Los pequeños comerciantes, artesanos y pequeños prestadores de servicios que vendan o realicen prestaciones al consumidor y que determine la Direc", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30°- Los contribuyentes acogidos a las disposiciones de este párrafo tendrán derecho a un crédito contra el monto de la cuota fija mensual antes señala", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31°- La Dirección Nacional de Impuestos Internos podrá exonerar del impuesto de este Título a los vendedores o prestadores de servicios, a que se refie", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32°- Todo vendedor o prestador de servicios acogido al régimen de excepción establecido en este párrafo podrá ser reclasificado por el Servicio de Impu", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33°- Los vendedores y prestadores de servicios que tributen de acuerdo con el régimen simplificado establecido en este párrafo, quedarán sujetos a toda", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34°- No podrán continuar acogidos al régimen de tributación simplificada los vendedores o prestadores de servicios que, en razón de los factores señala", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35°- No podrán acogerse al régimen simplificado del presente párrafo las personas jurídicas.", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 A.- Los contribuyentes no domiciliados ni residentes en Chile que presten servicios o realicen ventas a personas domiciliadas o residentes en el paí", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 B.- El Director, estará facultado para, eximir total o parcialmente a los contribuyentes del presente régimen de las obligaciones dispuestas en el a", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 C.- Los contribuyentes sujetos a lo establecido en el régimen de este Párrafo 7° bis no tendrán derecho a crédito fiscal y se encontrarán liberados", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 D.- Los contribuyentes sujetos a lo establecido en el régimen de este Párrafo 7° bis deberán recargar a la contraprestación recibida por los servici", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 E.- Los contribuyentes sujetos a lo establecido en el régimen de este Párrafo 7° bis deberán declarar en forma simplificada y pagar los impuestos de", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 F.- El Director, mediante norma de general aplicación, establecerá los procedimientos necesarios para la determinación y pago del impuesto en moneda", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 G.- En los casos de descuentos, anulación, rescisión, terminación o resolución de servicios o ventas, el contribuyente que hubiere devuelto al consu", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 H.- No será aplicable lo dispuesto en el Párrafo 3º del Título IV, ni las demás disposiciones de esta ley en lo que no sean compatibles con la natur", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 I.- El Servicio de Impuestos Internos podrá utilizar todos los medios de fiscalización tecnológicos de que disponga para verificar el cumplimiento d", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 J.- Los contribuyentes, personas naturales, cuya actividad comercial sea la venta de bienes en ferias libres, que cuenten con un permiso o patente o", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 K.- A los contribuyentes sujetos a este régimen especial se les aplicará un impuesto sustitutivo del impuesto de este Título, respecto de la totalid", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 L.- Los operadores, administradores o proveedores de medios de pago electrónico tendrán la calidad de agente retenedor respecto del impuesto sustitu", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 M.- Las municipalidades deberán entregar información periódica al Servicio respecto de los permisos o patentes otorgados a personas para que realice", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 N.- Por resolución del Servicio se excluirán del régimen sustitutivo de este Párrafo y del registro establecido en el artículo 35 M los comerciantes", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35 Ñ.- Un reglamento, emitido por intermedio del Ministerio de Hacienda, establecerá los requisitos, deberes de información y condiciones mínimas del s", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36°- Los exportadores tendrán derecho a recuperar el impuesto de este Título que se les hubiere recargado al adquirir bienes o utilizar servicios desti", citasNormas := [19542] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37°- Sin perjuicio del impuesto establecido en el Título II de esta ley, la primera venta o importación, sea esta última habitual o no, de las especies", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38°- El impuesto que se establece en el artículo anterior se aplicará: a) En las ventas, sobre el valor de transferencia de las especies, y b) En las i", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39°- El impuesto del presente párrafo no afectará a las especies que se importen al país en los casos previstos en las letras B y C del artículo 12°.", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40°.- Las especies señaladas en las letras a), b) y c) del artículo 37° quedarán afectas a la misma tasa del 15% por las ventas no gravadas en dicha di", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 41°- DEROGADO", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 42°- Sin perjuicio del impuesto establecido en el Título II de esta ley, las ventas o importaciones, sean estas últimas habituales o no, de las especie", citasNormas := [20606] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 43°- Estarán afectos al impuesto establecido en el artículo anterior, por las ventas o importaciones que realicen de las especies allí señaladas: a) Lo", citasNormas := [] },
  { numero := "43 BIS", tituloLibro := "", estado := .vigente, resumen := "Artículo 43 BIS.- Sin perjuicio del impuesto establecido en el Título II de esta ley, la importación, sea habitual o no, de vehículos, de conjuntos de partes o", citasNormas := [18483, 341] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 44°- Los contribuyentes señalados en el artículo 43 tendrán derecho a un crédito fiscal contra el impuesto de este párrafo determinado por el mismo per", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45°.- Para determinar el impuesto establecido en el artículo 42 se aplicarán en lo que sea pertinente las disposiciones de los artículos 21, 22, 24, 25", citasNormas := [18483] },
  { numero := "46", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 46.- DEROGADO", citasNormas := [] },
  { numero := "46 BIS", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 46 BIS.- DEROGADO", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 47°.- DEROGADO.-", citasNormas := [] },
  { numero := "47 BIS", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 47 BIS.- En el caso que un importador de conjuntos de partes o piezas o de vehículos semiterminados necesarios para la armaduría o ensamblaje en el paí", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 48°- Facúltase al Presidente de la República por el plazo de un año, para establecer impuestos específicos a los productos derivados de hidrocarburos l", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .derogado, resumen := "Artículo 49°- DEROGADO.-", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 50°- Estarán exentas de los impuestos del presente Título, las especies corporales muebles exportadas en su venta al exterior.", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 50° A.- Estarán exentas del impuesto establecido en el artículo 42, las bebidas alcohólicas que se internen al país por pasajeros para su consumo, en u", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 50° B.- Los tributos de este título serán también aplicables en los casos de especies que, estando en su transferencia afectas al Impuesto al Valor Agr", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51°- Para el control y fiscalización de los contribuyentes de la presente ley, el Servicio de Impuestos Internos llevará, en la forma que establezca el", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52°- Las personas que celebren cualquier contrato o convención de los mencionados en los Títulos II y III de esta ley deberán emitir facturas o boletas", citasNormas := [] },
  { numero := "#76", tituloLibro := "", estado := .vigente, resumen := "Art�culo 53°- Los contribuyentes afectos a los impuestos de esta ley estarán obligados a emitir los siguientes documentos: a) Facturas, incluso respecto de sus", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54.- Las facturas, facturas de compra, guías de despacho, boletas de ventas y servicios, liquidaciones facturas y notas de débito y crédito que deban e", citasNormas := [16282] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 55°- En los casos de ventas de bienes corporales muebles, las facturas deberán ser emitidas en el mismo momento en que se efectúe la entrega real o sim", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 56°- La Dirección Nacional del Servicio de Impuestos Internos podrá eximir de las obligaciones establecidas en los artículos anteriores a determinadas", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 57°- Los vendedores y prestadores de servicios afectos a los impuestos del Título II, del artículo 40 y del Párrafo 3° del Título III deberán emitir no", citasNormas := [619] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58°- Los duplicados de las facturas y los originales de las boletas a que se refiere este párrafo deberán ser conservados por los respectivos contribuy", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- Los documentos tributarios electrónicos emitidos o recibidos por vendedores o prestadores de servicios afectos a los impuestos de esta ley serán r", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60°- Los contribuyentes afectos al impuesto al valor agregado, con excepción de los señalados en el artículo siguiente, deberán abrir cuentas especiale", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- La Dirección Nacional del Servicio de Impuestos Internos podrá liberar, por resolución fundada, a los contribuyentes vendedores y prestadores de s", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .derogado, resumen := "Artículo 62°- Derogado.", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 63°- El Servicio de Impuestos Internos podrá eximir, total o parcialmente, de lo dispuesto en este Párrafo a los contribuyentes que empleen sistemas es", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 64°- Los contribuyentes afectos a la presente ley deberán pagar en la Tesorería Comunal respectiva, o en las Oficinas Bancarias autorizadas por el serv", citasNormas := [16768] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 65°- Los contribuyentes afectos al Impuesto al Valor Agregado, adicional a los televisores con recepción a color y adicional a las bebidas alcohólicas,", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 66°- INCISO 1° - DEROGADO. El Servicio de Impuestos Internos podrá establecer períodos de declaración y pago de duración superior a un mes para los con", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 67. INCISOS 1° Y 2°, DEROGADOS. En los casos de empresas con más de un establecimiento, los impuestos del Título II y de los artículos 37° y 42° del Tí", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68°- La Dirección Nacional del Servicio de Impuestos Internos podrá exigir a los contribuyentes de esta ley la presentación de declaraciones semestrale", citasNormas := [] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 69°- Las personas que realicen operaciones gravadas con el impuesto de la presente ley, con excepción del que afecta a las importaciones, deberán carga", citasNormas := [] },
  { numero := "#93", tituloLibro := "", estado := .vigente, resumen := "Art�culo 70°- En los casos en que una venta quede sin efecto por resolución, resciliación, nulidad u otra causa, el Servicio de Impuestos Internos, a petición d", citasNormas := [] },
  { numero := "71", tituloLibro := "", estado := .derogado, resumen := "Artículo 71°- DEROGADO.-", citasNormas := [] },
  { numero := "72", tituloLibro := "", estado := .vigente, resumen := "Artículo 72°- Cuando se trate de transferencias de vehículos motorizados, las Municipalidades deberán dejar constancia, en los registros respectivos, del número", citasNormas := [] },
  { numero := "73", tituloLibro := "", estado := .vigente, resumen := "Artículo 73°- Todo funcionario fiscal, semifiscal, municipal o de organismos de administración autónoma que, en razón de su cargo, tome conocimiento de los hech", citasNormas := [] },
  { numero := "74", tituloLibro := "", estado := .derogado, resumen := "Artículo 74 - DEROGADO.-", citasNormas := [] },
  { numero := "75", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 75°- El Servicio de Impuestos Internos, para la aplicación y fiscalización del impuesto establecido en las letras a), b) y c) del artículo 42 podrá: 1.", citasNormas := [] },
  { numero := "76", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 76°- La menor existencia de productos que se establezca entre las anotaciones de los libros y las que resulten de los inventarios que practique el Serv", citasNormas := [] },
  { numero := "77", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 77°- La industria vinícola y los anexos que ella requiera, ejercida por los mismos productores, es una industria agrícola en todas sus fases; pero ejer", citasNormas := [] },
  { numero := "78", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 78°- La mayor existencia de los productos a que se refieren las letras a), b) y c) del artículo 42, que establezca el Servicio de Impuestos Internos, d", citasNormas := [] },
  { numero := "79", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 79°- Las pérdidas en las existencias de productos gravados por esta ley, ocasionadas por caso fortuito o fuerza mayor, deberán ser comunicadas oportuna", citasNormas := [] },
  { numero := "80", tituloLibro := "", estado := .vigente, resumen := "Artículo 80°.- Los contribuyentes deberán solicitar la devolución o recuperación de los impuestos de que trata esta ley, en los casos en que ello sea procedente", citasNormas := [] },
  { numero := "81", tituloLibro := "", estado := .vigente, resumen := "Artículo 81°.- Las solicitudes a que se refiere el artículo anterior se presentarán ante el Servicio de Impuestos Internos, en la forma que éste determine media", citasNormas := [] },
  { numero := "82", tituloLibro := "", estado := .vigente, resumen := "Artículo 82°.- El Servicio de Impuestos Internos deberá comunicar a la brevedad y por medios electrónicos al Servicio de Tesorería las decisiones que adopte res", citasNormas := [] },
  { numero := "83", tituloLibro := "", estado := .vigente, resumen := "Artículo 83°.- El Servicio de Impuestos Internos podrá disponer una fiscalización especial previa de todo o parte de las operaciones que fundan la solicitud de", citasNormas := [] },
  { numero := "84", tituloLibro := "", estado := .vigente, resumen := "Artículo 84°.- Lo dispuesto en el presente párrafo es sin perjuicio de las actuaciones de fiscalización que, conforme a sus atribuciones legales, pueda efectuar", citasNormas := [] },
  { numero := "85", tituloLibro := "", estado := .vigente, resumen := "Artículo 85°.- Salvo disposición en contrario, el contribuyente que perciba una cantidad mayor a la que en derecho corresponda deberá reintegrar la parte indebi", citasNormas := [] },
  { numero := "86", tituloLibro := "", estado := .vigente, resumen := "Artículo 86°- Deróganse todas las exenciones, totales o parciales, contenidas en leyes generales, especiales, contratos leyes, decretos y todo otro texto legal", citasNormas := [] },
  { numero := "87", tituloLibro := "", estado := .vigente, resumen := "Artículo 87°- Deróganse, a contar de la fecha de vigencia de la Ley sobre Impuestos a las Ventas y a los Servidos, la ley N° 12.120 y sus modificaciones posteri", citasNormas := [12120] },
  { numero := "#111", tituloLibro := "", estado := .transitorio, resumen := "ARTICULOS TRANSITORIOS", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 1° transitorio.- El Presidente de la República, por decreto de Hacienda, podrá modificar la nómina contenida en el artículo 37° incorporando o eliminan", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 2° transitorio.- No obstante lo dispuesto en el Párrafo 4° del Título IV de esta ley, se mantendrán vigentes las normas que correspondan de conformidad", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3° transitorio.- Las disposiciones de la Ley sobre Impuesto a las Ventas y Servicios regirán a contar del 1° de Marzo de 1975. En consecuencia, el prim", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4° transitorio.- No obstante lo dispuesto en el inciso primero del artículo anterior, estarán afectas al impuesto al Valor Agregado las Importaciones d", citasNormas := [] }
]

/-- Arreglo completo de los 115 artículos de DL 825 (Ley sobre Impuesto a las Ventas y Servicios / IVA). -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2

/-- Instancia de `CuerpoNormativoCompleto` para DL 825 (Ley sobre Impuesto a las Ventas y Servicios / IVA). -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 115
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 115 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 6369 := rfl

end LeyChilena.LeyesCitadas.Ley_6369

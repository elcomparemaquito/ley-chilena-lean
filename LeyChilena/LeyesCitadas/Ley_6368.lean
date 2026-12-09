/-
  LeyChilena/LeyesCitadas/Ley_6368.lean
  Cuerpo normativo completo de DL 824 (Ley sobre Impuesto a la Renta) (idNorma BCN: 6368).
  Total: 179 artículos (vigentes: 155, derogados: 24, transitorios: 0).
  Generado automáticamente desde `data/corpus/6368.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_6368

open LeyChilena.Kernel

/-- Referencia oficial BCN para DL 824 (Ley sobre Impuesto a la Renta). -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 6368
    nombreNorma := "DL 824 (Ley sobre Impuesto a la Renta)"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 1°.- Apruébase el siguiente texto de la Ley sobre Impuesto a la Renta.", citasNormas := [] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 1°.- Establécese, de conformidad a la presente ley, a beneficio fiscal, un impuesto sobre la renta.", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 2°.- Para los efectos de la presente ley se aplicarán, en lo que no sean contrarias a ella, las definiciones establecidas en el Código Tributario y, ad", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 3°.- Salvo disposición en contrario de la presente ley, toda persona domiciliada o residente en Chile, pagará impuesto sobre sus rentas de cualquier or", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 4°.- Para los efectos de esta ley, la ausencia o falta de residencia en el país no es causal que determine la pérdida de domicilio en Chile si la perso", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 5°.- Las rentas efectivas o presuntas de una comunidad hereditaria corresponderán a los comuneros en proporción a sus cuotas en el patrimonio común. Mi", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 6°.- En los casos de comunidades cuyo origen no sea la sucesión por causa de muerte o la disolución de la sociedad conyugal o de la comunidad de bienes", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 7°.- También se aplicará el impuesto en los casos de rentas que provengan de: 1°- Dépositos de confianza en beneficio de las criaturas que están por na", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 8°.- Los funcionarios fiscales, de instituciones semifiscales, de organismos fiscales y semifiscales de administración autónoma y de instituciones o em", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 9°.- El impuesto establecido en la presente ley no se aplicará a las rentas oficiales u otras procedentes del país que los acredite, de los Embajadores", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 10°.- Se considerarán rentas de fuente chilena, las que provengan de bienes situados en el país o de actividades desarrolladas en él cualquiera que sea", citasNormas := [18045] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 11°.- Para los efectos del artículo anterior, se entenderá que están situadas en Chile las acciones de una sociedad anónima constituida en el país. Igu", citasNormas := [18045, 20712] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 12°.- Cuando deban computarse rentas de fuente extranjera, sin perjuicio de lo dispuesto en el artículo 41 G, se considerarán las rentas líquidas perci", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 13°.- El pago de los impuestos que correspondan por las rentas que provengan de bienes recibidos en usufructo o a título de mera tenencia, serán de car", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 14°.- Para aplicar los impuestos finales sobre las rentas o cantidades retiradas, repartidas, remesadas, o distribuidas por las empresas sujetas al imp", citasNormas := [825] },
  { numero := "14", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 14° BIS.- Derogado.", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 14° TER.-.- Derogado.", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 14° QUÁTER.- Derogado.", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 15°.- Para determinar los impuestos establecidos por esta ley, los ingresos se imputarán al ejercicio en que hayan sido devengados o percibidos, de acu", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 16°.- Para los efectos del artículo 27 del Código Tributario, tratándose de la venta separada de bienes muebles e inmuebles de un establecimiento afect", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 17°.- No constituye renta: 1°.- La indemnización de cualquier daño emergente y del daño moral, siempre que la indemnización por este último haya sido e", citasNormas := [3500, 1298] },
  { numero := "18", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 18°.- Derogado", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 18° BIS.- Derogado.", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 18° TER.- Derogado.", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 18° QUATER.- Derogado.", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 19°.- Las normas de este Título se aplicarán a todas las rentas percibidas o devengadas.", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 20°.- Establécese un impuesto de 23% que podrá ser imputado a los impuestos finales de acuerdo con las normas de los artículos 56, número 3), y 63. Est", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 20° BIS.- DEROGADO", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 21°.- Las sociedades anónimas, los contribuyentes del número 1 del artículo 58, los empresarios individuales, comunidades y sociedades de personas que", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 22°.- Los contribuyentes que se enumeran a continuación que desarrollen las actividades que se indican pagarán anualmente un impuesto de esta Categoría", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 23°.- Los pequeños mineros artesanales estarán afectos a un impuesto único sustitutivo de todos los impuestos de esta ley por las rentas provenientes d", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 24°.- Los pequeños comerciantes que desarrollen sus actividades en la vía pública pagarán en el año en que realicen dichas actividades, un impuesto anu", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 25°.- Los suplementeros pagarán anualmente el impuesto de esta categoría con una tasa del 0,5% del valor total de las ventas de periódicos, revistas, f", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 26°.- Las personas naturales propietarias de un pequeño taller artesanal o taller obrero, pagarán como impuesto de esta Categoría la cantidad que resul", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 26° BIS.- Los pescadores artesanales señalados en el número 5º del artículo 22, pagarán como impuesto de esta categoría una cantidad equivalente a: - M", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 27°.- Para los fines de justificar gastos de vida o inversiones, se presume que las rentas cuya tributación se ha cumplido mediante las disposiciones d", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 28°.- El Presidente de la República podrá disponer que el impuesto establecido en los artículos 24.o y 26.o se aplique conjuntamente con el otorgamient", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 29°.- Constituyen \"ingresos brutos\" todos los ingresos derivados de la explotación de bienes y actividades incluidas en la presente categoría, excepto", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 30°.- La renta bruta de una persona natural o jurídica que explote bienes o desarrolle actividades afectas al impuesto de esta categoría en virtud de l", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 31°.- La renta líquida de las personas referidas en el artículo anterior se determinará deduciendo de la renta bruta todos los gastos necesarios para p", citasNormas := [16624] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 32°.- La renta líquida determinada en conformidad al artículo anterior se ajustará de acuerdo con las siguientes normas según lo previsto en el artícul", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 33°.- Para la determinación de la renta liquida imponible, se aplicarán las siguientes normas: 1°.- Se agregarán a la renta líquida las partidas que se", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 33° BIS.- Crédito por inversiones en activo fijo. a) Los contribuyentes que declaren el impuesto de primera categoría sobre renta efectiva determinada", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33° ter.- Crédito por remuneraciones pagadas a trabajadores de empresas que presten servicios del conocimiento en la economía digital. Los contribuyent", citasNormas := [3500, 830, 19853] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 34°.- Rentas presuntas. 1.- Normas generales. Los contribuyentes cuya actividad sea la explotación de bienes raíces agrícolas, la minería o el transpor", citasNormas := [20416] },
  { numero := "34", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 34° BIS.- Derogado.", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 35°.- Cuando la contabilidad del contribuyente no refleje adecuadamente la renta efectiva debido a caso fortuito o fuerza mayor, acreditada conforme a", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 36°.- Sin perjuicio de otras normas de esta ley, para determinar la renta efectiva de los contribuyentes que efectúen importaciones o exportaciones, o", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 37°.- En el caso de los bancos que no estén constituidos en calidad de sociedades chilenas, y sin perjuicio de lo dispuesto en los artículos 31, inciso", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 37° BIS.- Derogado.", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 38°.- La renta de las agencias, sucursales u otras formas de establecimientos permanentes de empresas extranjeras que operen en Chile, se determinará s", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 38° BIS.- Al término de giro de las empresas acogidas a las reglas de la primera categoría, sea que se haya declarado por la empresa o en caso que, por", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 39°.- Estarán exentas del impuesto de la presente categoría las siguientes rentas: 1°.- Las utilidades pagadas por sociedades de personas respecto de s", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 40°.- Estarán exentas del impuesto de la presente categoría las rentas percibidas por las personas que en seguida se enumeran: 1°.- El Fisco y demás in", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41°.- Los contribuyentes de esta categoría que declaren sus rentas efectivas conforme a las normas contenidas en el artículo 20°, demostradas mediante", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41° BIS.- Los contribuyentes no incluidos en el artículo anterior, que reciban intereses por cualquier obligación de dinero, quedarán sujetos para todo", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41° A.- Los contribuyentes o entidades domiciliados, residentes, constituidos o establecidos en Chile, que obtengan rentas que hayan soportado impuesto", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41° B.- Los contribuyentes que tengan inversiones en el extranjero e ingresos de fuente extranjera no podrán aplicar, respecto de estas inversiones e i", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 41° C.- Suprimido.", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 41° D.- Derogado.", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41° E.- Para los efectos de esta ley, el Servicio podrá impugnar los precios, valores o rentabilidades fijados, o establecerlos en caso de no haberse f", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41° F.- Los intereses, comisiones, remuneraciones por servicios y gastos financieros y cualquier otro recargo convencional, incluyendo los que correspo", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 41° G.- No obstante lo dispuesto en el artículo 12 y en los artículos precedentes de este Párrafo, los contribuyentes o patrimonios de afectación con d", citasNormas := [20241] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41 H.- Para los efectos de esta ley se considerará que un territorio o jurisdicción tiene un régimen fiscal preferencial cuando cumpla copulativamente", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 42°.- Se aplicará, calculará y cobrará un impuesto en conformidad a lo dispuesto en el artículo 43, sobre las siguientes rentas: 1°.- Sueldos, sobresue", citasNormas := [3500, 19728] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 42° BIS.- Los contribuyentes del artículo 42º, Nº 1, que efectúen depósitos de ahorro previsional voluntario, cotizaciones voluntarias y ahorro previsi", citasNormas := [3500, 2448] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 42° TER.- El monto de los excedentes de libre disposición, calculado de acuerdo a lo establecido en el decreto ley Nº 3.500, de 1980, determinado al mo", citasNormas := [3500] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 42° QUÁTER.- El monto de los excedentes de libre disposición, calculado de acuerdo a lo establecido en el decreto ley N° 3.500, de 1980, que correspond", citasNormas := [3500] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 43°.- Las rentas de esta categoría quedarán gravadas de la siguiente manera: 1.- Rentas mensuales a que se refiere el N° 1 del artículo 42, a las cuale", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 44°.- DEROGADO", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 45°.- (17-a) INCISO 1º DEROGADO. Las rentas correspondientes a períodos distintos de un mes tributarán aplicando en forma proporcional la escala de tas", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 46°.- Tratándose de remuneraciones del número 1° del artículo 42 pagadas íntegramente con retraso, ellas se ubicarán en el o los períodos en que se dev", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 47°.- Los contribuyentes del número 1º, del artículo 42, que durante un año calendario o en una parte de él hayan obtenido rentas de más de un empleado", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 48°.- Las participaciones o asignaciones percibidas por los directores o consejeros de las sociedades anónimas quedarán afectas a los impuestos del Tít", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 49°.- DEROGADO", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 50°.- Los contribuyentes señalados en el número 2 del artículo 42° deberán declarar la renta efectiva proveniente del ejercicio de sus profesiones u oc", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 51°.- Los ingresos y gastos mensuales de los contribuyentes referidos en el N° 2 del artículo 42 se reajustarán en base a la variación experimentada po", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 52°.- Se aplicará, cobrará y pagará anualmente un impuesto global complementario sobre la renta imponible determinada en conformidad al párrafo 2 de es", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 52° BIS.- El Presidente de la República, los ministros de Estado, los subsecretarios, los senadores y los diputados, que obtengan mensualmente rentas d", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 53°.- Los cónyuges que estén casados bajo el régimen de participación en los gananciales o de separación de bienes, sea ésta convencional, legal o judi", citasNormas := [] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 54°.- Para los efectos del presente impuesto, la expresión renta bruta global comprende: 1°.- La totalidad de las cantidades percibidas o retiradas por", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 54° BIS.- Eliminado.", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 55°.- Para determinar la renta neta global se deducirán de la renta bruta global las siguientes cantidades: a) El impuesto territorial efectivamente pa", citasNormas := [3500] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 55° BIS.- Los contribuyentes personas naturales, gravados con este impuesto, o con el establecido en el artículo 43º Nº 1, podrán rebajar de la renta b", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 55° TER.- Los contribuyentes personas naturales, gravados con este impuesto, o con el establecido en el artículo 43, número 1, podrán imputar anualment", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 56°.- A los contribuyentes afectos a este impuesto se les otorgarán los siguientes créditos contra el impuesto final resultante, créditos que deberán i", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 57°.- Estarán exentas del impuesto global complementario las rentas del artículo 20 N° 2 cuando el monto total de ellas no exceda en conjunto de veinte", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 57° BIS.- Derogado.", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 58°.- Se aplicará, cobrará y pagará un impuesto adicional a la renta, con tasa del 35%, en los siguientes casos: 1) Las personas naturales que no tenga", citasNormas := [600] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 59°.- Se aplicará un impuesto de 30% sobre el total de las cantidades pagadas o abonadas en cuenta, sin deducción alguna, a personas sin domicilio ni r", citasNormas := [3, 825] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 59° BIS.- Los contribuyentes no domiciliados ni residentes en Chile estarán exentos del impuesto adicional por la prestación de los servicios señalados", citasNormas := [825] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 60°.- Las personas naturales que no tengan residencia ni domicilio en Chile y las sociedades o personas jurídicas constituidas fuera del país, incluso", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 61°.- DEROGADO.", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 62°.- Para determinar la renta imponible en el caso de los impuestos establecidos en el N° 1 del artículo 58° y en el artículo 60 se sumarán las rentas", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 63°.- A los contribuyentes del impuesto adicional, que obtengan rentas señaladas en los artículos 58 y 60 inciso primero, se les otorgará un crédito eq", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 64°.- Facúltase al Presidente de la República para dictar normas que en conformidad a los convenios internacionales suscritos y a la legislación intern", citasNormas := [] },
  { numero := "64 bis", tituloLibro := "", estado := .derogado, resumen := "Artículo 64 bis.- Derogado.", citasNormas := [] },
  { numero := "64 ter", tituloLibro := "", estado := .derogado, resumen := "Artículo 64 ter.- Derogado.", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 65°.- Están obligados a presentar anualmente una declaración jurada de sus rentas, en cada año tributario: 1°.- Los contribuyentes gravados en la prime", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 66°.- Los síndicos, depositarios, interventores y demás personas que administren bienes o negocios de empresas, sociedades o cualquier otra persona jur", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 67°.- Si las corporaciones, sociedades, empresas o cualquiera persona jurídica extranjera obligada a la declaración a que se refiere el artículo 65°, n", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 68°.- Los contribuyentes no estarán obligados a llevar contabilidad alguna para acreditar las rentas clasificadas en el N° 2 del artículo 20°, y en el", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 68° BIS.- Los contribuyentes que perciban rentas por el ejercicio de aquellas actividades señaladas en el artículo 42 N° 2 y en el artículo 48 deberán", citasNormas := [16282] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 69°.- Las declaraciones anuales exigidas por esta ley serán presentadas en el mes de abril de cada año, en relación a las rentas obtenidas en el año ca", citasNormas := [] },
  { numero := "70", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 70°.- Se presume que toda persona disfruta de una renta a lo menos equivalente a sus gastos de vida y de las personas que viven a sus expensas. Si el i", citasNormas := [] },
  { numero := "71", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 71°.- Si el contribuyente alegare que sus ingresos o inversiones provienen de rentas exentas de impuesto o afectas a impuestos sustitutivos, o de renta", citasNormas := [] },
  { numero := "72", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 72°.- Los impuestos establecidos en esta ley que deban declararse en la forma señalada en el artículo 69°, se pagarán, en la parte no cubierta con los", citasNormas := [] },
  { numero := "73", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 73°.- Las oficinas públicas y las personas naturales o jurídicas que paguen por cuenta propia o ajena, rentas mobiliarias gravadas en la primera catego", citasNormas := [] },
  { numero := "74", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 74°.- Estarán igualmente sometidos a las obligaciones del artículo anterior: 1°.- Los que paguen rentas gravadas en el N° 1 del artículo 42°. 2°.- Las", citasNormas := [] },
  { numero := "75", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 75°.- Las retenciones practicadas de acuerdo a lo dispuesto en los artículos 73° y 74° que deban, según la ley, darse de abono a impuestos anuales, ten", citasNormas := [] },
  { numero := "76", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 76°.- Los habilitados o pagadores de rentas sujetas a retención, los de instituciones bancarias, de ahorro o retiro, los socios administradores de soci", citasNormas := [] },
  { numero := "77", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 77°.- Las personas naturales o jurídicas obligadas a retener el impuesto deberán llevar un registro especial en el cual se anotará el impuesto retenido", citasNormas := [] },
  { numero := "78", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 78°.- Dentro de los primeros doce días de cada mes, las personas obligadas a efectuar las retenciones a que se refieren los números 1, 2, 3, 5 y 6 del", citasNormas := [] },
  { numero := "79", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 79°.- Las personas obligadas a efectuar las retenciones a que se refiere el artículo 73° y el número 4 del artículo 74° deberán declarar y pagar los im", citasNormas := [] },
  { numero := "80", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 80°.- Si el monto total de la cantidad que se debe retener por concepto de un impuesto de categoría de aquellos que deben enterarse mensualmente, resul", citasNormas := [] },
  { numero := "81", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 81°.- El impuesto sobre los premios de lotería será retenido por la oficina principal de la empresa o sociedad que los distribuya y enterado en la Teso", citasNormas := [] },
  { numero := "82", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 82°.- Los impuestos sujetos a retención se adeudarán desde que las rentas se paguen, se abonen en cuenta, se contabilicen como gasto, se distribuyan, r", citasNormas := [] },
  { numero := "83", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 83°.- La responsabilidad por el pago de los impuestos sujetos a retención en conformidad a los artículos anteriores recaerá únicamente sobre las person", citasNormas := [] },
  { numero := "84", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 84°.- Los contribuyentes obligados por esta ley a presentar declaraciones anuales de Primera y/o Segunda Categoría, deberán efectuar mensualmente pagos", citasNormas := [] },
  { numero := "85", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 85°.- DEROGADO", citasNormas := [] }
]

private def bloque3 : Array ArticuloFormal := #[
  { numero := "86", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 86°.- Los contribuyentes que durante un ejercicio comercial obtengan ingresos brutos correspondientes a rentas total o parcialmente exentas del impuest", citasNormas := [] },
  { numero := "87", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 87°.- DEROGADO", citasNormas := [] },
  { numero := "88", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 88°.- Los contribuyentes sometidos obligatoriamente al sistema de pagos provisionales mensuales podrán efectuar pagos voluntarios por cualquier cantida", citasNormas := [] },
  { numero := "89", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 89°.- El impuesto retenido en conformidad a lo dispuesto en el N° 2 del artículo 74° tendrá el carácter de pago provisional y se dará de crédito al pag", citasNormas := [] },
  { numero := "90", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 90°.- Los contribuyentes de la primera categoría que en un año comercial obtuvieran pérdidas para los efectos de declarar dicho impuesto, podrán suspen", citasNormas := [] },
  { numero := "91", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 91°.- El pago del impuesto provisional mensual se realizará directamente en Tesorería, entre el 1° y el 12 del mes siguiente al de obtención de los ing", citasNormas := [] },
  { numero := "92", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 92°.- DEROGADO", citasNormas := [] },
  { numero := "93", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 93°.- El impuesto provisional pagado en conformidad con los artículos anteriores por el año calendario o período de balance, deberá ser imputado en ord", citasNormas := [] },
  { numero := "94", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 94°.- El impuesto provisional pagado por sociedades de personas deberá ser imputado en orden sucesivo a las siguientes obligaciones tributarias: 1°.- I", citasNormas := [] },
  { numero := "95", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 95°.- Para los efectos de realizar las imputaciones de los pagos provisionales, éstos se reajustarán de acuerdo con el porcentaje de variación que haya", citasNormas := [] },
  { numero := "96", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 96°.- Cuando la suma de los impuestos anuales a que se refieren los artículos anteriores, resulte superior al monto de los pagos provisionales reajusta", citasNormas := [] },
  { numero := "97", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 97°.- El saldo que resultare a favor del contribuyente de la comparación referida en el artículo 96, le será devuelto por el Servicio de Tesorerías den", citasNormas := [] },
  { numero := "98", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 98°.- El pago provisional mensual será considerado, para los efectos de su declaración, pago y aplicación de sanciones, como impuesto sujeto a retenció", citasNormas := [] },
  { numero := "99", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 99°.- Las declaraciones y pagos provisionales deberán registrarse en una cuenta especial, dentro de la contabilidad del contribuyente.", citasNormas := [] },
  { numero := "100", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 100°.- Facúltase al Presidente de la República para reducir porcentajes establecidos en el artículo 84° de este párrafo y/o para modificar la base impo", citasNormas := [] },
  { numero := "101", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 101°.- Las personas naturales o jurídicas que estén obligadas a retener el impuesto, deberán presentar al Servicio o a la oficina que éste designe, ant", citasNormas := [] },
  { numero := "102", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 102°.- Cuando con motivo de revisiones efectuadas por el Servicio de Impuestos Internos se constataren indicios de que un contribuyente podría estar in", citasNormas := [] },
  { numero := "103", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 103°.- Los contribuyentes que dejaren de estar afectos al impuesto Global Complementario en razón de que perderán su domicilio y residencia deberán dec", citasNormas := [] },
  { numero := "104", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 104°.- No obstante lo dispuesto en el artículo 17º, número 8º, no constituirá renta el mayor valor obtenido en la enajenación de los instrumentos de de", citasNormas := [18045] },
  { numero := "105", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 105°.- Los contribuyentes del Impuesto de Primera Categoría que determinen su renta efectiva según contabilidad completa, que cedan o prometan ceder a", citasNormas := [18045] },
  { numero := "106", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 106°.- DEROGADO.", citasNormas := [] },
  { numero := "107", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 107°.- El mayor valor obtenido en la enajenación o rescate, según corresponda, de los valores a que se refiere este artículo, se regirá para los efecto", citasNormas := [18045, 20712, 3538] },
  { numero := "108", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 108°.- El mayor valor obtenido en el rescate o enajenación de cuotas de fondos mutuos que no se encuentren en las situaciones reguladas por el artículo", citasNormas := [] },
  { numero := "109", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 109°.- El mayor o menor valor en el aporte y rescate de valores en fondos cuyo reglamento interno contemple ese tipo de aportes y rescates, se determin", citasNormas := [] },
  { numero := "110", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 110°.- Para efectos de lo dispuesto en esta ley, constituirán valores con presencia bursátil los que se determinen en conformidad a la ley Nº 18.045 de", citasNormas := [18045] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 2°.- El nuevo texto de la Ley sobre Impuesto a la Renta que se establece en el artículo 1° del presente decreto ley regirá a contar del 1° de enero de", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 3°.- A partir de la fecha de vigencia de los preceptos de la nueva ley sobre Impuesto a la Renta, cuyo texto se contiene en el artículo 1° del presente", citasNormas := [15564, 297] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 4°.- A partir del 1° de Enero de 1975, respecto de las ventas de minerales que se efectúen desde dicha fecha, los impuestos establecidos en las leyes N", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 5°.- Derógase, a partir del año tributario 1976, el impuesto adicional del 6% sobre la renta imponible de las empresas periodísticas y agencias noticio", citasNormas := [10621] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 6°.- Derógase, a partir del año tributario 1976, el régimen tributario para la pequeña industria y artesanado establecido en la ley N° 17.386 y sus mod", citasNormas := [17386] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 7°.- Derógase, a partir del año tributario 1976, el artículo 64° de la ley N° 17.073. En los casos de empresas que practiquen su balance al 30 de Junio", citasNormas := [17073] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 8°.- Derógase, a partir del 1° de Enero de 1975, el artículo 109° de la ley N° 16.250 y sus modificaciones, y condónase el impuesto de declaración anua", citasNormas := [16250] },
  { numero := "9", tituloLibro := "", estado := .derogado, resumen := "ARTICULO 9°.- DEROGADO", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 10°.- Prohíbese a las Municipalidades del país otorgar permisos o patentes para ejercer el comercio en la vía pública, sin antes exigir el pago del imp", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 11°.- Condónanse los impuestos a la renta y a favor de la Corporación de la Vivienda que los suplementeros, comerciantes de ferias libres, comerciantes", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 12°.- A partir del año tributario 1976, por las rentas percibidas o devengadas en el año comercial 1975, las personas jurídicas que hayan celebrado con", citasNormas := [16624] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 13°.- Suprímese en el artículo 494 del Código de Comercio la frase que sigue a la expresión \"nominativa\".", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 14°.- Deróganse, a contar del 1° de Enero de 1975, los recargos e impuestos regionales en favor de las provincias de Ñuble y Osorno, establecidos en la", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 15°.- Deróganse las disposiciones del decreto de Hacienda N° 3.090, de 11 de Agosto de 1964, sobre Reglamento de Contabilidad Agrícola, y sus modificac", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 16°.- Las personas contratadas a honorarios, que presten servicios sujetos a jornada diaria de trabajo, cuyos emolumentos se fijen de acuerdo a lo disp", citasNormas := [249] }
]

private def bloque4 : Array ArticuloFormal := #[
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 17°.- Las cooperativas y sociedades auxiliares de cooperativas se regirán, para todos los efectos legales, por las siguientes normas. 1°.- Los organism", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 18°.- Derógase a partir del 1° de enero de 1975, la letra a) del artículo 2° de la Ley N° 11.766.", citasNormas := [11766] },
  { numero := "#163", tituloLibro := "", estado := .vigente, resumen := "DISPOSICIONES TRANSITORIAS (Arts 1-17) ARTICULO 1° TRANSITORIO.- Para los contribuyentes de la Primera Categoría de la Ley sobre Impuesto a la Renta que practiq", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 2° TRANSITORIO.- Los impuestos a la renta de declaración anual correspondientes al año tributario 1975 por el ejercicio comercial al 31 de Diciembre de", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 3° TRANSITORIO.- Para los fines de determinar el impuesto a la renta correspondiente al año tributario 1975 por el ejercicio comercial al 31 de Diciemb", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 4° TRANSITORIO.- Para la aplicación del artículo 12° del decreto ley N° 297, de 1974, por el año tributario 1975, se considerará el valor de los camion", citasNormas := [297] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 5° TRANSITORIO.- Las declaraciones anuales de renta correspondientes al año tributario 1975 por el ejercicio comercial al 31 de Diciembre de 1974 se pr", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 6° TRANSITORIO.- Para los fines del impuesto a la renta correspondiente al año tributario 1975, el porcentaje de presunción de renta de los bienes raíc", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 7° TRANSITORIO.- Los montos de capital efectivo a que se refiere la ley N° 17.386 y sus modificaciones posteriores, respecto de la pequeña industria y", citasNormas := [17386] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 8° TRANSITORIO.-- Los contribuyentes del N° 1 del artículo 36° de la Ley sobre Impuesto a la Renta, según texto vigente al 31 de Diciembre de 1974, que", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 9° TRANSITORIO.- Los plazos que se establecen en los artículos 56° y 57° de la Ley sobre Impuesto a la Renta, según texto vigente al 31 de Diciembre de", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 10° TRANSITORIO.- Para los fines de la aplicación de la ley sobre Impuesto a la Renta, según nuevo texto, se fija el monto de la unidad tributaria mens", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 11° TRANSITORIO.- Mientras no entre a operar la Caja de Previsión Social creada por la ley N° 17.592, lo dispuesto en el inciso penúltimo del N° 6 del", citasNormas := [17592] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 12° TRANSITORIO.- Por los años tributarios 1976 y 1977, la tasa del Impuesto de Primera Categoría de la Ley de la Renta será de 20% y 15%, respectivame", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 13° TRANSITORIO.- Los contribuyentes de la Primera Categoría de la Ley sobre Impuesto a la Renta, según nuevo texto, que durante el año 1975 deben cump", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 14° TRANSITORIO.- Las sociedades anónimas y las en comanditas por acciones que distribuyan cantidades provenientes del ejercicios comerciales cerrados", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 15° TRANSITORIO.- Lo dispuesto en el artículo 17° del presente decreto ley, sobre regímen tributario de las coperativas y sociedades auxiliares de coop", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 16° TRANSITORIO.- Los contribuyentes de la Primera Categoría de la Ley Sobre Impuesto a la Renta, que practiquen balances al 31 de diciembre de 1974 y", citasNormas := [110] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "ARTICULO 17° TRANSITORIO.- Declárase que la variación del índice de precios al consumidor a que se refiere el N° 29 del artículo 17 de la Ley sobre Impuesto a l", citasNormas := [787] }
]

/-- Arreglo completo de los 179 artículos de DL 824 (Ley sobre Impuesto a la Renta). -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2 ++ bloque3 ++ bloque4

/-- Instancia de `CuerpoNormativoCompleto` para DL 824 (Ley sobre Impuesto a la Renta). -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 179
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 179 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 6368 := rfl

end LeyChilena.LeyesCitadas.Ley_6368

/-
  LeyChilena/LeyesCitadas/Ley_28367.lean
  Cuerpo normativo completo de LEY DE IMPUESTO A LAS HERENCIAS, ASIGNACIONES Y DONACIONES (idNorma BCN: 28367).
  Total: 79 artículos (vigentes: 79, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/28367.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_28367

open LeyChilena.Kernel

/-- Referencia oficial BCN para LEY DE IMPUESTO A LAS HERENCIAS, ASIGNACIONES Y DONACIONES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 28367
    nombreNorma := "LEY DE IMPUESTO A LAS HERENCIAS, ASIGNACIONES Y DONACIONES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1° Los impuestos sobre asignaciones por causa de muerte y donaciones se regirán por las disposiciones de la presente ley, y su aplicación y fiscalizaci", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2° El impuesto se aplicará sobre el valor líquido de cada asignación o donación con arreglo a la siguiente escala progresiva: Las asignaciones que no e", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Art. 3° Lo que se deja al albacea fiduciario se estimará como asignación a favor de persona sin parentesco con el causante, pero si se acreditare ante el Servic", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Art. 4° Se entenderá por asignación líquida lo que corresponda al heredero o legatario, una vez deducidos del cuerpo o masa de bienes que el difunto ha dejado:", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Art. 5° Los gravámenes de cualquier clase que la asignación o donación impusiere al asignatario o donatario se deducirán del acervo sujeto al pago del impuesto,", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Art. 6° Cuando el gravamen con que se defiera una asignación o se haga una donación consista en un usufructo en favor de un tercero o del donante, se deducirá d", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Art. 7° Para determinar el impuesto que corresponda pagar por el usufructo que por testamento o donación se instituya en favor de un tercero, se tomará como asi", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Art. 8° Cuando el gravamen con que se defiera una asignación o se haga una donación, consista en un fideicomiso en favor de un tercero, se deducirá del acervo s", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Art. 9° Cuando el gravamen con que se defiera una asignación o se haga una donación, consista en una pensión periódica en favor de un tercero, se deducirá del a", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Art. 10. El monto de las asignaciones o donaciones que consistan en cantidades o pensiones periódicas, se determinará según las reglas del artículo anterior. El", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Art. 11. Cuando el gravamen con que se defiera una asignación o se haga una donación, consista en un derecho de uso o habitación en favor de un tercero, se dedu", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Art. 12. Cuando para la estimación del gravamen impuesto a una asignación o donación no fuere posible aplicar las reglas anteriores, el juez determinará su valo", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Art. 13. Las asignaciones o donaciones de derechos litigiosos no estarán sujetos al pago del impuesto, sino desde el momento en que el juicio termine por senten", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Art. 14. Las asignaciones o donaciones de crédito contra personas declaradas en quiebra o concurso o de notoria insolvencia, no estarán sujetas al pago de este", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Art. 15. Las resoluciones judiciales o los actos o contratos que importen remisión del todo o parte de una deuda hereditaria, no se considerarán firmes sin la c", citasNormas := [] },
  { numero := "#16", tituloLibro := "", estado := .vigente, resumen := "Art.16. Todo asignatario o donatario a quien por resolución judicial de término se obligare a devolver el todo o parte de la asignación o donación recibida, ten", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Art. 17. Los bienes que a virtud de una transacción se reconozcan en favor de personas que sustenten derechos a la herencia, se estimarán para todos los efectos", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Art. 18. Estarán exentas del impuesto que establece esta ley las siguientes asignaciones y donaciones: 1° Las que se dejen o hagan a la Beneficencia Pública Chi", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Art. 19. Quedan derogadas todas las disposiciones legales que establezcan exenciones no contempladas en el artículo anterior.", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Art. 20. Las disposiciones de la presente ley no afectarán a los seguros de vida, a las cuotas mortuorias, ni a los desgravámenes hipotecarios establecidos en f", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Art. 21. No podrá hacerse entrega de bienes donados irrevocablemente sin que previamente se acredite el pago del impuesto que corresponda o la exención, en su c", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Art. 22. En toda escritura de donación seguida de la tradición de la cosa, o de entrega de legados en que el testador dé en vida el goce de la cosa legada, debe", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Art. 23. En caso de donaciones reiteradas de un mismo donante a un mismo donatario, deberá sumarse su valor y pagarse el impuesto sobre el total de lo donado, c", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Art. 24. Para la estimación de los bienes donados y determinación del impuesto se observarán las mismas reglas que para los bienes heredados o legados en lo que", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Art. 25. Para los efectos de esta ley el heredero no podrá disponer de los bienes de la herencia, sin que previamente se haya inscrito la resolución que da la p", citasNormas := [] },
  { numero := "#26", tituloLibro := "", estado := .vigente, resumen := "Artículo. 26. Lo expuesto en el artículo precedente no regirá para el cónyuge, ni para los padres e hijos cuando deban percibir, de las Cajas de Previsión o de", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Art. 27. Cuando la sucesión se abra en el extranjero, deberá pedirse en Chile, no obstante lo dispuesto en el artículo 955 del Código Civil, la posesión efectiv", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Art. 28. Dentro de los cinco primeros días hábiles de cada mes, los secretarios judiciales deberán enviar al Servicio una nómina de las posesiones efectivas con", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Art. 29. Los Conservadores, en los cinco primeros días hábiles de cada mes, deberán enviar al Servicio, una nómina de las inscripciones de posesiones efectivas", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Art. 30. Si la sociedad conyugal terminare por el fallecimiento de uno de los cónyuges, los bienes raíces de aquélla deberán inscribirse en el Conservador respe", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Art. 31. Las adiciones, supresiones o enmiendas que se hagan en el inventario de común acuerdo por los interesados o por resolución judicial o arbitral, deberán", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Art. 32. Las modificaciones a que se refiere el artículo anterior, cuando se trate de bienes raíces, deberán protocolizarse ante el mismo notario que protocoliz", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Art. 33. La posesión efectiva de herencias cuyo cuerpo o masa de bienes no excedan de cincuenta unidades tributarias anuales, podrá solicitarse en formularios e", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Art. 34. Para acogerse a lo preceptuado en este capítulo será necesario presentar un inventario simple y tasación de los bienes hereditarios, que serán efectuad", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Art. 35. La resolución que conceda la posesión efectiva de la herencia, será publicada en la forma que determina el Código de Procedimiento Civil, reduciéndose", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Art. 36. El inventario practicado por el Servicio se considerará como inventario solemne para todos los efectos legales.", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Art. 37. Las actuaciones judiciales y notariales y las de los Conservadores de Bienes Raíces que se produzcan en los trámites necesarios, hasta las inscripcione", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Art. 38. Toda persona natural o jurídica que se ocupe habitualmente de dar en arriendo cajas de seguridad, cumplirá con las siguientes obligaciones: a) Presenta", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Art. 39. Fallecido el arrendatario o uno de los arrendatarios en común de una caja de seguridad, o sus cónyuges, no podrá ser abierta sino en presencia de un no", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Art. 40. Los dineros, valores, títulos u objetos encontrados en una caja de seguridad arrendada conjuntamente a varias personas y cuyo condominio no pueda preci", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Art. 41. Para los mismos efectos indicados en el artículo anterior, se presumen pertenecer al dueño o arrendatario de una caja de seguridad, los valores y efect", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Art. 42. Las disposiciones contenidas en los artículos 39, 40 y 44, se aplicarán a los sobres y paquetes lacrados y a las cajas cerradas remitidas en depósito a", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Art. 43. No podrán presentarse para su registro los traspasos de acciones firmados por una persona que hubiere fallecido con anterioridad a la fecha en que se s", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Art. 44. Las personas naturales o jurídicas que tengan en su poder, sea o no en calidad de depósitos, dinero, joyas u otros valores de una persona fallecida, no", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Art. 45. Los Bancos, Cajas de Ahorros y en general, toda institución de crédito bancario, deberán suministrar al Servicio y a los herederos los datos que se les", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Art. 46. Para determinar el monto sobre el cual deba aplicarse el impuesto, se considerará el valor que tengan los bienes al momento de deferirse la herencia en", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Art. 47. Cuando no se justificare la falta de bienes muebles en el inventarios, o los inventariados no fueren proporcionados a la masa de bienes que se transmit", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Art. 48. La determinación definitiva del monto imponible de las asignaciones se efectuará: a) Por partición hecha por acto entre vivos o por testamento; b) Por", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Art. 49. En todos los casos a que se refiere el artículo anterior, será necesaria la aprobación judicial, previo informe del Servicio, respecto a la aplicacion", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Art. 50. El impuesto deberá pagarse dentro del plazo de dos años, contado desde la fecha en que la asignación se defiera. Si el impuesto no se pagare dentro del", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Art. 51. Sin perjuicio de la fijación definitiva del impuesto, toda sucesión podrá pagarlos provisionalmente antes de estar afinada la partición o antes de disp", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Art. 52. Cada interesado podrá pagar separadamente el impuesto que le haya correspondido, una vez liquidado definitivamente el tributo.", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Art. 53. Si transcurrido el plazo señalado en el artículo 50, no se hubiere pagado totalmente la contribución adeudada, el Servicio, con el mérito del inventari", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Art. 54. Los notarios no podrán autorizar las escrituras públicas de adjudicaciones de bienes hereditarios o de enajenaciones o disposiciones en común, que haga", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Art. 55. El pago de impuesto podrá garantizarse con depósitos en dinero a la orden judicial, prenda sobre valores mobiliarios, fianza hipotecaria o primera hipo", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Art. 56. Las garantías de pago del impuesto se ofrecerán al Servicio y sólo surtirán los efectos que esta ley señala, cuando dicha Oficina les prestare su aprob", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Art. 57. Salvo que se constituya garantía legal, no podrá estipularse la indivisión de bienes hereditarios, si no se paga antes el impuesto de herencia que corr", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Art. 58. Aún antes de estar pagado o garantizado el pago del impuesto y siempre que, a juicio del Servicio, no hubiere menoscabo del interés fiscal, esta Oficin", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Art. 59. Los herederos, los árbitros partidores y los albaceas con tenencia de bienes, estarán obligados a velar por el pago de la contribución de herencia, ord", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Art. 60. El pago de los impuestos que establece esta ley se efectuará en la Tesorería recaudadora del departamento en donde se haya concedido la posesión efecti", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Art. 61. Se presumirá ánimo de ocultación de bienes siempre que, disuelta una sociedad conyugal por muerte de alguno de los cónyuges, dejen de manifestarse en e", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Art. 62. Se presumirá, asimismo, ánimo de eludir el pago de las contribuciones establecidas por esta ley, en el caso de bienes no manifestados en el inventario", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Art. 63. El Servicio de Impuestos Internos podrá investigar si las obligaciones impuestas a las partes por cualquier contrato son efectivas, si realmente dichas", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "Art. 64. Las personas que figuren como partes en los actos o contratos a que se refieren los artículos precedentes de este capítulo, a quienes se les compruebe", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Art. 65. Las disposiciones del artículo 23 se aplicarán también respecto de las sumas que en definitiva queden afectas al pago del impuesto sobre las donaciones", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Art. 66 La infracción a cualquiera de las disposiciones del artículo 38, será penada con multa de un cinco por ciento a un cincuenta por ciento de una unidad tr", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Art. 67. La persona que después del fallecimiento de un arrendatario de caja de seguridad o del cónyuge de este arrendatario no separado de bienes, abriere o hi", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Art. 68. La inobservancia de lo que disponen los artículos 43 y 44, así como el incumplimiento de lo que el Servicio resuelva respecto de la entrega de dineros", citasNormas := [] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "Art. 69. Será aplicable la disposición del artículo 53, aun antes de transcurrido el plazo para pagar el impuesto, siempre que se haya enajenado bienes heredita", citasNormas := [] },
  { numero := "70", tituloLibro := "", estado := .vigente, resumen := "Art. 70. La inobservancia de lo que dispone el artículo 54 constituirá a los notarios en codeudores solidarios del impuesto, sin perjuicio de una multa de un 10", citasNormas := [] },
  { numero := "71", tituloLibro := "", estado := .vigente, resumen := "Art. 71. La contravención a lo que preceptúa el artículo 59, constituirá a los herederos, árbitros partidores y albaceas, en codeudores solidarios del impuesto,", citasNormas := [] },
  { numero := "72", tituloLibro := "", estado := .vigente, resumen := "Art. 72. Toda infracción a la presente ley, que no tuviere una sanción especial, será penada con multa de un 5% a un 50% de una unidad tributaria anual. En caso", citasNormas := [] },
  { numero := "73", tituloLibro := "", estado := .vigente, resumen := "Art. 73. Si la denuncia fuere rechazada por el Servicio o por la justicia ordinaria, el denunciante será responsable de denuncia calumniosa y de los perjuicios", citasNormas := [] },
  { numero := "74", tituloLibro := "", estado := .vigente, resumen := "Art. 74. Siempre que en esta ley se emplee la palabra \"Servicio\", se entenderá que ella se refiere al Servicio de Impuestos Internos o a la Oficina de su depend", citasNormas := [] },
  { numero := "75", tituloLibro := "", estado := .vigente, resumen := "Art. 75. Derógase el decreto ley N° 364, de 3 de Agosto de 1932, y demás disposiciones legales que sean contrarias a lo dispuesto en esta ley.", citasNormas := [364] },
  { numero := "76", tituloLibro := "", estado := .vigente, resumen := "Art. 76. Las herencias deferidas durante la vigencia del decreto ley N° 364, que aún no hayan pagado el impuesto o que hayan verificado abonos parciales, o que", citasNormas := [364] },
  { numero := "77", tituloLibro := "", estado := .vigente, resumen := "Art. 77. Se condonan los intereses penales y multas a los deudores que estén en mora de pagar la contribución de herencias y donaciones, cualquiera que sea el m", citasNormas := [] },
  { numero := "78", tituloLibro := "", estado := .vigente, resumen := "Art. 78. Podrá revisarse el avalúo de los bienes sobre que se aplica el impuesto de herencias deferidas durante los años 1929 y 1930, y que no hubiese enterado", citasNormas := [] },
  { numero := "79", tituloLibro := "", estado := .vigente, resumen := "Art. 79. Las reglas establecidas en el artículo 46, se aplicarán a toda herencia, cualquiera que sea la fecha en que se haya deferido, pero el plazo a que se re", citasNormas := [] }
]

/-- Arreglo completo de los 79 artículos de LEY DE IMPUESTO A LAS HERENCIAS, ASIGNACIONES Y DONACIONES. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1

/-- Instancia de `CuerpoNormativoCompleto` para LEY DE IMPUESTO A LAS HERENCIAS, ASIGNACIONES Y DONACIONES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 79
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 79 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 28367 := rfl

end LeyChilena.LeyesCitadas.Ley_28367

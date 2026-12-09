/-
  LeyChilena/Leyes/Ley19880_Completa.lean
  Cuerpo normativo completo de Ley N° 19.880 (Procedimientos Administrativos) (idNorma BCN: 210676).
  Total: 73 artículos (vigentes: 73, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/210676.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.Leyes.Ley19880_Completa

open LeyChilena.Kernel

/-- Referencia oficial BCN para Ley N° 19.880 (Procedimientos Administrativos). -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 210676
    nombreNorma := "Ley N° 19.880 (Procedimientos Administrativos)"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º. Procedimiento Administrativo. La presente ley establece y regula las bases del procedimiento administrativo de los actos de la Administración del E", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º. Ambito de aplicación. Las disposiciones de la presente ley serán aplicables a los ministerios, las intendencias, las gobernaciones y los servicios", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º. Concepto de Acto administrativo. Las decisiones escritas que adopte la Administración se expresarán por medio de actos administrativos. Para efecto", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º. Principios del procedimiento. El procedimiento administrativo estará sometido a los principios de escrituración, gratuidad, celeridad, conclusivo,", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º. Principio de escrituración. El procedimiento administrativo y los actos administrativos a los cuales da origen se expresarán por escrito a través d", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º. Principio de gratuidad. En el procedimiento administrativo, las actuaciones que deban practicar los órganos de la Administración del Estado y la ob", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º. Principio de celeridad. El procedimiento, sometido al criterio de celeridad, se impulsará de oficio en todos sus trámites. Las autoridades y funcio", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º. Principio conclusivo. Todo el procedimiento administrativo está destinado a que la Administración dicte un acto decisorio que se pronuncie sobre la", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º. Principio de economía procedimental. La Administración debe responder a la máxima economía de medios con eficacia, evitando trámites dilatorios. Se", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10. Principio de contradictoriedad. Los interesados podrán, en cualquier momento del procedimiento, aducir alegaciones y aportar documentos u otros ele", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11. Principio de imparcialidad. La Administración debe actuar con objetividad y respetar el principio de probidad consagrado en la legislación, tanto e", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12. Principio de abstención. Las autoridades y los funcionarios de la Administración en quienes se den algunas de las circunstancias señaladas a contin", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13. Principio de la no formalización. El procedimiento debe desarrollarse con sencillez y eficacia, de modo que las formalidades que se exijan sean aqu", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14. Principio de inexcusabilidad. La Administración estará obligada a dictar resolución expresa en todos los procedimientos y a notificarla, cualquiera", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15. Principio de impugnabilidad. Todo acto administrativo es impugnable por el interesado mediante los recursos administrativos de reposición y jerárqu", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16. Principio de Transparencia y de Publicidad. El procedimiento administrativo se realizará con transparencia, de manera que permita y promueva el con", citasNormas := [] },
  { numero := "16 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 16 bis. Principios generales relativos a los medios electrónicos. En la tramitación de los procedimientos administrativos por medios electrónicos se de", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17. Derechos de las personas. Las personas, en sus relaciones con la Administración, tienen derecho a: a) Conocer, en cualquier momento, el estado de l", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18. Definición. El procedimiento administrativo es una sucesión de actos trámite vinculados entre sí, emanados de la Administración y, en su caso, de p", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19. Uso obligatorio de plataformas electrónicas. Los órganos de la Administración estarán obligados a disponer y utilizar adecuadamente plataformas ele", citasNormas := [] },
  { numero := "19 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 19 bis. Documentos electrónicos y digitalización. Los actos de la Administración y los documentos de los interesados deberán cumplir con lo establecido", citasNormas := [19799, 18845] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20. Capacidad para actuar. Tendrán capacidad de actuar ante la Administración, además de las personas que gocen de ella o la ejerzan con arreglo a las", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21. Interesados. Se consideran interesados en el procedimiento administrativo: 1. Quienes lo promuevan como titulares de derechos o intereses individua", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22. Apoderados. Los interesados podrán actuar por medio de apoderados, entendiéndose que éstos tienen todas las facultades necesarias para la consecuci", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23. Obligación de cumplimiento de los plazos. Los términos y plazos establecidos en ésta u otras leyes obligan a las autoridades y personal al servicio", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24. El funcionario del organismo al que corresponda resolver, que reciba una solicitud, documento o expediente, deberá hacerlo llegar a la dependencia", citasNormas := [] },
  { numero := "24 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 24 bis. En virtud de los principios de interoperabilidad y cooperación, en todo procedimiento administrativo los órganos de la Administración del Estad", citasNormas := [19628] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25. Cómputo de los plazos del procedimiento administrativo. Los plazos de días establecidos en esta ley son de días hábiles, entendiéndose que son inhá", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26. Ampliación de los plazos. La Administración, salvo disposición en contrario, podrá conceder, de oficio o a petición de los interesados, una ampliac", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27. Salvo caso fortuito o fuerza mayor, el procedimiento administrativo no podrá exceder de 6 meses, desde su iniciación hasta la fecha en que se emita", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28. Inicio. Los procedimientos podrán iniciarse de oficio o a solicitud de persona interesada.", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29. Inicio de oficio. Los procedimientos se iniciarán de oficio por propia iniciativa, como consecuencia de una orden superior, a petición de otros órg", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30. Inicio a solicitud de parte. En caso que el procedimiento se inicie a petición de parte interesada, la solicitud que se formule deberá contener: a)", citasNormas := [19628] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31. Antecedentes adicionales. Si la solicitud de iniciación no reúne los requisitos señalados en el artículo precedente y los exigidos, en su caso, por", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32. Medidas provisionales. Iniciado el procedimiento, el órgano administrativo podrá adoptar, de oficio o a petición de parte, las medidas provisionale", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33. Acumulación o desacumulación de procedimientos. El órgano administrativo que inicie o tramite un procedimiento, cualquiera que haya sido la forma d", citasNormas := [] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34. Actos de instrucción. Los actos de instrucción son aquéllos necesarios para la determinación, conocimiento y comprobación de los datos en virtud de", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35. Prueba. Los hechos relevantes para la decisión de un procedimiento, podrán acreditarse por cualquier medio de prueba admisible en derecho, aprecián", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36. Momento de la prueba. La Administración comunicará a los interesados, con la suficiente antelación, el inicio de las actuaciones necesarias para la", citasNormas := [] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37. Informes. Para los efectos de la resolución del procedimiento, se solicitarán aquellos informes que señalen las disposiciones legales, y los que se", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "37 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 37 bis.- Cuando un órgano de la Administración del Estado deba evacuar un acto administrativo de carácter general que tenga claros efectos en los ámbit", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38. Valor de los informes. Salvo disposición expresa en contrario, los informes serán facultativos y no vinculantes. Si el informe debiera ser emitido", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39. Información pública. El órgano al que corresponda la resolución del procedimiento, cuando la naturaleza de éste lo requiera, podrá ordenar un perío", citasNormas := [] },
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40. Conclusión del procedimiento. Pondrán término al procedimiento la resolución final, el desistimiento, la declaración de abandono y la renuncia al d", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41. Contenido de la resolución final. La resolución que ponga fin al procedimiento decidirá las cuestiones planteadas por los interesados. Cuando en la", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42. Renuncia y Desistimiento. Todo interesado podrá desistirse de su solicitud o, cuando ello no esté prohibido por el ordenamiento jurídico, renunciar", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43. Abandono. Cuando por la inactividad de un interesado se produzca por más de treinta días la paralización del procedimiento iniciado por él, la Admi", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44. Excepción del abandono. La Administración podrá no declarar el abandono, cuando la cuestión suscitada afecte al interés general o fuera conveniente", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45. Procedencia. Los actos administrativos de efectos individuales, deberán ser notificados a los interesados conteniendo su texto íntegro. Las notific", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46. Procedimiento. Las notificaciones se practicarán por medios electrónicos en base a la información contenida en un registro único dependiente de la", citasNormas := [] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47. Notificación tácita. Aun cuando no hubiere sido practicada notificación alguna, o la que existiere fuere viciada, se entenderá el acto debidamente", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48. Obligación de publicar. Deberán publicarse en el Diario Oficial los siguientes actos administrativos: a) Los que contengan normas de general aplica", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49. Autenticación. Los actos publicados en el Diario Oficial se tendrán como auténticos y oficialmente notificados, obligando desde esa fecha a su ínte", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50. Título. La Administración Pública no iniciará ninguna actuación material de ejecución de resoluciones que limite derechos de los particulares sin q", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .vigente, resumen := "Artículo 51. Ejecutoriedad. Los actos de la Administración Pública sujetos al Derecho Administrativo causan inmediata ejecutoriedad, salvo en aquellos casos en", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .vigente, resumen := "Artículo 52. Retroactividad. Los actos administrativos no tendrán efecto retroactivo, salvo cuando produzcan consecuencias favorables para los interesados y no", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53. Invalidación. La autoridad administrativa podrá, de oficio o a petición de parte, invalidar los actos contrarios a derecho, previa audiencia del in", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .vigente, resumen := "Artículo 54. Interpuesta por un interesado una reclamación ante la Administración, no podrá el mismo reclamante deducir igual pretensión ante los Tribunales de", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .vigente, resumen := "Artículo 55. Notificación a terceros. Se notificará a los interesados que hubieren participado en el procedimiento, la interposición de los recursos, para que e", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .vigente, resumen := "Artículo 56. La autoridad correspondiente ordenará que se corrijan por la Administración o por el interesado, en su caso, los vicios que advierta en el procedim", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57. Suspensión del acto. La interposición de los recursos administrativos no suspenderá la ejecución del acto impugnado. Con todo, la autoridad llamada", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58. Publicidad de los actos recurridos. Las resoluciones que acogieren recursos interpuestos contra actos que hayan sido publicados en el Diario Oficia", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59. Procedencia. El recurso de reposición se interpondrá dentro del plazo de cinco días ante el mismo órgano que dictó el acto que se impugna; en subsi", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60. En contra de los actos administrativos firmes podrá interponerse el recurso de revisión ante el superior jerárquico, si lo hubiere o, en su defecto", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61. Procedencia. Los actos administrativos podrán ser revocados por el órgano que los hubiere dictado. La revocación no procederá en los siguientes cas", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62. Aclaración del acto. En cualquier momento, la autoridad administrativa que hubiere dictado una decisión que ponga término a un procedimiento podrá,", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Artículo 63. Procedimiento de urgencia. Cuando razones de interés público lo aconsejen, se podrá ordenar, de oficio o a petición del interesado, que al procedim", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "Artículo 64. Silencio Positivo. Transcurrido el plazo legal para resolver acerca de una solicitud que haya originado un procedimiento, sin que la Administración", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Artículo 65. Silencio Negativo. Se entenderá rechazada una solicitud que no sea resuelta dentro del plazo legal cuando ella afecte el patrimonio fiscal. Lo mism", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Artículo 66. Efectos del silencio administrativo. Los actos administrativos que concluyan por aplicación de las disposiciones de los artículos precedentes, tend", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Artículo 67.- Facúltase al Presidente de la República para que en el plazo de un año, contado desde la publicación de esta ley en el Diario Oficial, mediante un", citasNormas := [3063] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68. Facúltase al Presidente de la República para que en el plazo de un año, contado desde la publicación de esta ley en el Diario Oficial, mediante un", citasNormas := [] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "Artículo 69. Facúltase al Presidente de la República para que en el plazo de un año, mediante un decreto con fuerza de ley del Ministerio Secretaría General de", citasNormas := [19300] }
]

/-- Arreglo completo de los 73 artículos de Ley N° 19.880 (Procedimientos Administrativos). -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1

/-- Instancia de `CuerpoNormativoCompleto` para Ley N° 19.880 (Procedimientos Administrativos). -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 73
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 73 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 210676 := rfl

end LeyChilena.Leyes.Ley19880_Completa

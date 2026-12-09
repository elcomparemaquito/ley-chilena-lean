/-
  LeyChilena/LeyesCitadas/Ley_76201.lean
  Cuerpo normativo completo de FIJA NUEVO ESTATUTO DE CAPACITACION Y EMPLEO (idNorma BCN: 76201).
  Total: 106 artículos (vigentes: 101, derogados: 5, transitorios: 0).
  Generado automáticamente desde `data/corpus/76201.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_76201

open LeyChilena.Kernel

/-- Referencia oficial BCN para FIJA NUEVO ESTATUTO DE CAPACITACION Y EMPLEO. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 76201
    nombreNorma := "FIJA NUEVO ESTATUTO DE CAPACITACION Y EMPLEO"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- El sistema de capacitación y empleo que establece esta ley tiene por objeto promover el desarrollo de las competencias laborales de los trabajador", citasNormas := [18962] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- En materia de capacitación, el sistema contempla acciones encaminadas a: a) Promover la generación y difusión de la información pública relevante", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- En materia de fomento del empleo, el sistema comprende acciones encaminadas a: a) Fomentar el desarrollo de aptitudes y competencias en los trabaj", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Las políticas de capacitación y de fomento del empleo y las acciones del sistema deberán formularse y llevarse a cabo de acuerdo con las necesidad", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- Serán beneficiarios del sistema los trabajadores que se encuentran en actividad, los cesantes y los desempleados que buscan trabajo por primera ve", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- Las referencias que se hacen en esta ley al Servicio Nacional y al Director Nacional deberán entenderse hechas respecto del Servicio Nacional de C", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- Se entenderá por orientación ocupacional la entrega de información, aplicación de instrumentos técnicos y asesorías que faciliten la elección de u", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Corresponderá al Servicio Nacional la aplicación de las acciones que se contemplan en el Sistema de Capacitación y Empleo, y que regula la present", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9º.- Existirá un órgano nacional de conformación tripartita, denominado Consejo Nacional de Capacitación, cuya función será asesorar al Ministerio del", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Se entenderá por capacitación el proceso destinado a promover, facilitar, fomentar, y desarrollar las aptitudes, habilidades o grados de conocimie", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Las actividades de capacitación corresponderán a las empresas con acuerdo de los trabajadores o decisión de la sola administración; o al Servicio", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Las acciones de capacitación se realizarán directamente por las empresas o a través de los organismos técnicos de capacitación. Podrán ser organis", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Las empresas podrán constituir un comité bipartito de capacitación. Ello será obligatorio en aquellas empresas cuya dotación de personal sea igual", citasNormas := [] },
  { numero := "14", tituloLibro := "", estado := .vigente, resumen := "Artículo 14.- Los programas acordados con el comité bipartito de la empresa, darán derecho a las empresas a acceder al beneficio adicional establecido en el art", citasNormas := [] },
  { numero := "15", tituloLibro := "", estado := .vigente, resumen := "Artículo 15.- El programa de capacitación contendrá a lo menos las siguientes menciones: a) las áreas de la empresa para las cuales se desarrollarán actividades", citasNormas := [] },
  { numero := "16", tituloLibro := "", estado := .vigente, resumen := "Artículo 16.- El comité bipartito estará constituido por tres representantes del empleador y tres de los trabajadores. El comité se reunirá a requerimiento de a", citasNormas := [] },
  { numero := "17", tituloLibro := "", estado := .vigente, resumen := "Artículo 17.- La administración de la empresa podrá designar a sus representantes de entre su personal calificado, debiendo al menos uno de ellos tener la calid", citasNormas := [] },
  { numero := "18", tituloLibro := "", estado := .vigente, resumen := "Artículo 18.- Será competencia de la Dirección del Trabajo fiscalizar el cumplimiento de lo dispuesto en el artículo anterior, y conocer de las infracciones que", citasNormas := [] },
  { numero := "19", tituloLibro := "", estado := .vigente, resumen := "Artículo 19.- El Servicio Nacional llevará un Registro Nacional de Organismos Técnicos de Capacitación, el que será público y tendrá los siguientes objetivos: 1", citasNormas := [] },
  { numero := "20", tituloLibro := "", estado := .vigente, resumen := "Artículo 20.- Sólo los organismos inscritos podrán ejecutar, indistintamente: a) Acciones de capacitación para empresas, que den derecho a beneficios tributario", citasNormas := [] },
  { numero := "21", tituloLibro := "", estado := .vigente, resumen := "Artículo 21.- Para solicitar la inscripción en el Registro a que se refiere el artículo 19 de esta ley, los organismos deberán cumplir con los siguientes requis", citasNormas := [] },
  { numero := "22", tituloLibro := "", estado := .vigente, resumen := "Artículo 22.- Sin perjuicio de lo establecido en el artículo 21, no podrán inscribirse ni permanecer en el Registro las personas jurídicas que tengan como socio", citasNormas := [] },
  { numero := "23", tituloLibro := "", estado := .vigente, resumen := "Artículo 23.- Existirán además de las entidades señaladas en el artículo 12, organismos técnicos intermedios para capacitación, cuyo objetivo será otorgar apoyo", citasNormas := [] },
  { numero := "24", tituloLibro := "", estado := .vigente, resumen := "Artículo 24.- Los organismos técnicos intermedios para capacitación deberán constituirse por escritura pública o instrumento privado reducido a escritura públic", citasNormas := [] },
  { numero := "25", tituloLibro := "", estado := .vigente, resumen := "Artículo 25.- El Servicio Nacional no podrá negar el registro de un organismo técnico intermedio para capacitación y deberá autorizar a lo menos tres copias del", citasNormas := [] },
  { numero := "26", tituloLibro := "", estado := .vigente, resumen := "Artículo 26.- No podrán ser directores ni gerentes de un organismo técnico intermedio para capacitación las personas que: a) Incurran en algunas de las inhabili", citasNormas := [] },
  { numero := "27", tituloLibro := "", estado := .vigente, resumen := "Artículo 27.- Los organismos contemplados en este Párrafo estarán obligados a conservar durante tres años sus libros, formularios, documentos y demás antecedent", citasNormas := [] },
  { numero := "28", tituloLibro := "", estado := .vigente, resumen := "Artículo 28.- De la resolución referida en el artículo 25 podrá reclamarse ante el Juez de Letras en lo Civil correspondiente al domicilio del afectado, dentro", citasNormas := [] },
  { numero := "29", tituloLibro := "", estado := .vigente, resumen := "Artículo 29.- Los organismos técnicos de capacitación y los organismos técnicos intermedios para capacitación no podrán con ocasión del desarrollo de actividade", citasNormas := [] },
  { numero := "29 bis", tituloLibro := "", estado := .vigente, resumen := "Artículo 29 bis.- Los organismos técnicos intermedios de capacitación solo podrán destinar a gastos de administración hasta el diez por ciento del total de los", citasNormas := [] },
  { numero := "30", tituloLibro := "", estado := .vigente, resumen := "Artículo 30.- Incumbe a las empresas, por sí o en coordinación con los Comités Bipartitos de Capacitación, en todos los niveles jerárquicos, atender las necesid", citasNormas := [] },
  { numero := "31", tituloLibro := "", estado := .vigente, resumen := "Artículo 31.- Las empresas podrán efectuar directamente acciones de capacitación respecto de sus trabajadores. Las acciones de capacitación podrán realizarse en", citasNormas := [] },
  { numero := "32", tituloLibro := "", estado := .vigente, resumen := "Artículo 32.- Sin perjuicio de lo dispuesto en el artículo anterior, las acciones de capacitación podrán ser efectuadas por las empresas, aislada o conjuntament", citasNormas := [] },
  { numero := "33", tituloLibro := "", estado := .vigente, resumen := "Artículo 33.- Los trabajadores beneficiarios de estas acciones mantendrán íntegramente sus remuneraciones, cualquiera que fuere la modificación de sus jornadas", citasNormas := [16744, 19284] },
  { numero := "34", tituloLibro := "", estado := .vigente, resumen := "Artículo 34.- Los desembolsos que demanden las actividades de capacitación a que se refiere este Párrafo serán de cargo de las empresas, las cuales podrán compe", citasNormas := [] },
  { numero := "35", tituloLibro := "", estado := .vigente, resumen := "Artículo 35.- El Servicio llevará un Registro Nacional de Cursos en el que se inscribirán, previa aprobación del Servicio, los cursos de capacitación que los or", citasNormas := [] },
  { numero := "36", tituloLibro := "", estado := .vigente, resumen := "Artículo 36.- Los contribuyentes de la Primera Categoría de la Ley sobre Impuesto a la Renta, con excepción de aquellos cuyas rentas provengan únicamente de las", citasNormas := [20416] },
  { numero := "37", tituloLibro := "", estado := .vigente, resumen := "Artículo 37.- Con todo, tratándose de acciones de capacitación financiadas con cargo a la franquicia tributaria, el monto imputable a dicho beneficio no podrá e", citasNormas := [] },
  { numero := "38", tituloLibro := "", estado := .vigente, resumen := "Artículo 38.- Las empresas sólo podrán imputar como costos directos los gastos en que incurran con ocasión de programas de capacitación que desarrollen por sí m", citasNormas := [] },
  { numero := "39", tituloLibro := "", estado := .vigente, resumen := "Artículo 39.- El Servicio Nacional autorizará, conforme a los artículos anteriores, el monto de los gastos de capacitación que las empresas podrán descontar en", citasNormas := [] }
]

private def bloque1 : Array ArticuloFormal := #[
  { numero := "40", tituloLibro := "", estado := .vigente, resumen := "Artículo 40.- Los desembolsos efectivos que realicen las empresas y que den derecho al crédito que se establece en el artículo 36, se reajustarán en la forma es", citasNormas := [] },
  { numero := "41", tituloLibro := "", estado := .vigente, resumen := "Artículo 41.- El pago de las remuneraciones de los trabajadores por el tiempo que éstos destinen a su capacitación no podrá imputarse al costo de la misma, pero", citasNormas := [] },
  { numero := "42", tituloLibro := "", estado := .vigente, resumen := "Artículo 42.- El exceso por sobre el límite del 0,7 por ciento establecido en el artículo 36, que se produzca por aplicación de las normas de este Párrafo, se e", citasNormas := [] },
  { numero := "43", tituloLibro := "", estado := .vigente, resumen := "Artículo 43.- Para los efectos de cautelar una adecuada aplicación de los artículos anteriores las empresas deberán mantener a disposición del Servicio Nacional", citasNormas := [] },
  { numero := "44", tituloLibro := "", estado := .vigente, resumen := "Artículo 44.- Existirá un Fondo Nacional de Capacitación, administrado por el Servicio Nacional, cuyo objetivo será producir un incremento en la calidad y cober", citasNormas := [] },
  { numero := "45", tituloLibro := "", estado := .vigente, resumen := "Artículo 45.- El Servicio Nacional velará por que los programas que financie el Fondo Nacional de Capacitación se orienten, preferentemente, a beneficiarios de", citasNormas := [] },
  { numero := "46", tituloLibro := "", estado := .vigente, resumen := "Artículo 46.- El Servicio Nacional podrá establecer cada año, con cargo al Fondo Nacional de Capacitación, programas destinados a: a) La ejecución de acciones d", citasNormas := [20416] },
  { numero := "47", tituloLibro := "", estado := .vigente, resumen := "Artículo 47.- La asignación de los recursos del Fondo Nacional de Capacitación se realizará mediante licitación. Una vez asignados los recursos, se procederá a", citasNormas := [] },
  { numero := "48", tituloLibro := "", estado := .vigente, resumen := "Artículo 48.- Los desembolsos que demanden las actividades de capacitación que se desarrollen en conformidad a la letra a) del artículo 46, se financiarán con c", citasNormas := [] },
  { numero := "49", tituloLibro := "", estado := .vigente, resumen := "Artículo 49.- Podrán ser beneficiarias de la modalidad de financiamiento señalada en el artículo anterior, las empresas señaladas en la letra a) del artículo 46", citasNormas := [] },
  { numero := "50", tituloLibro := "", estado := .vigente, resumen := "Artículo 50.- Las empresas beneficiarias podrán acceder al financiamiento establecido en este Párrafo sólo por los gastos efectuados en programas de capacitació", citasNormas := [] },
  { numero := "51", tituloLibro := "", estado := .derogado, resumen := "Artículo 51.- ELIMINADO", citasNormas := [] },
  { numero := "52", tituloLibro := "", estado := .derogado, resumen := "Artículo 52.- ELIMINADO", citasNormas := [] },
  { numero := "53", tituloLibro := "", estado := .vigente, resumen := "Artículo 53.- Las empresas sólo podrán solicitar el financiamiento a que se refieren los artículos precedentes por los gastos en que incurran con ocasión de pro", citasNormas := [] },
  { numero := "54", tituloLibro := "", estado := .derogado, resumen := "Artículo 54.- ELIMINADO", citasNormas := [] },
  { numero := "55", tituloLibro := "", estado := .derogado, resumen := "Artículo 55.- ELIMINADO", citasNormas := [] },
  { numero := "56", tituloLibro := "", estado := .derogado, resumen := "Artículo 56.- ELIMINADO", citasNormas := [] },
  { numero := "57", tituloLibro := "", estado := .vigente, resumen := "Artículo 57.- Los empleadores que contraten aprendices, que cumplan con las exigencias especiales establecidas en este Estatuto tendrán derecho a percibir con c", citasNormas := [] },
  { numero := "58", tituloLibro := "", estado := .vigente, resumen := "Artículo 58.- Para acceder a los beneficios señalados en esta ley se deberá acompañar al contrato de aprendizaje, un programa que contendrá el plan de formación", citasNormas := [] },
  { numero := "59", tituloLibro := "", estado := .vigente, resumen := "Artículo 59.- Se entenderá por formación en la empresa, la que se desarrolle bajo la supervisión de un maestro guía, que comprende principalmente el desempeño p", citasNormas := [] },
  { numero := "60", tituloLibro := "", estado := .vigente, resumen := "Artículo 60.- Corresponderá a las empresas, organismos técnicos de capacitación u organismos técnicos intermedios para capacitación, a que se encuentren afiliad", citasNormas := [] },
  { numero := "61", tituloLibro := "", estado := .vigente, resumen := "Artículo 61.- Las empresas podrán contratar aprendices, siempre que con ello excedan el número promedio de los trabajadores ocupados en forma permanente en la m", citasNormas := [] },
  { numero := "62", tituloLibro := "", estado := .vigente, resumen := "Artículo 62.- Son obligaciones especiales del aprendiz: a) Concurrir puntual y regularmente al lugar de trabajo y prestar sus servicios al empleador durante el", citasNormas := [] },
  { numero := "63", tituloLibro := "", estado := .vigente, resumen := "Artículo 63.- Las indemnizaciones que pudieren corresponder por la terminación del contrato de aprendizaje serán íntegramente de cargo del empleador.", citasNormas := [] },
  { numero := "64", tituloLibro := "", estado := .vigente, resumen := "Artículo 64.- Corresponderá al Servicio Nacional la visación de los contratos de aprendizaje que se desarrollen en conformidad a las disposiciones del presente", citasNormas := [] },
  { numero := "65", tituloLibro := "", estado := .vigente, resumen := "Artículo 65.- En todo aquello que no se oponga a las normas precedentes serán aplicables las disposiciones del Código del Trabajo sobre contrato de aprendizaje.", citasNormas := [] },
  { numero := "66", tituloLibro := "", estado := .vigente, resumen := "Artículo 66.- Sin perjuicio de las facultades que corresponden a la Dirección del Trabajo en virtud de las normas que la rigen, ésta deberá dar cuenta de inmedi", citasNormas := [] },
  { numero := "67", tituloLibro := "", estado := .vigente, resumen := "Artículo 67.- La infracción a la prohibición establecida en el artículo 182 del Código del Trabajo se sancionará de acuerdo a lo dispuesto en el Título III de e", citasNormas := [] },
  { numero := "68", tituloLibro := "", estado := .vigente, resumen := "Artículo 68.- El Servicio Nacional podrá celebrar convenios con organismos de la Administración del Estado con el objeto de que éstos desarrollen programas o ac", citasNormas := [] },
  { numero := "69", tituloLibro := "", estado := .vigente, resumen := "Artículo 69.- Los cursos de capacitación a que se refiere la letra d) del artículo 46, deberán desarrollarse fuera de las jornadas de trabajo, a menos que el em", citasNormas := [] },
  { numero := "70", tituloLibro := "", estado := .vigente, resumen := "Artículo 70.- El financiamiento que otorgue el Servicio Nacional para cursos de capacitación destinados a trabajadores cesantes y a los beneficiarios señalados", citasNormas := [] },
  { numero := "71", tituloLibro := "", estado := .vigente, resumen := "Artículo 71.- Se entenderá por colocación el conjunto de acciones destinadas a relacionar a quienes buscan ocupación con quienes la ofrecen, con el fin de celeb", citasNormas := [] },
  { numero := "72", tituloLibro := "", estado := .vigente, resumen := "Artículo 72.- El Ministerio del Trabajo y Previsión Social, a través del Servicio Nacional, será el encargado de fiscalizar el fiel cumplimiento de las normas l", citasNormas := [] },
  { numero := "73", tituloLibro := "", estado := .vigente, resumen := "Artículo 73.- En cada Municipalidad podrá funcionar una Oficina de Información Laboral, que, además de cumplir con las actividades señaladas en el artículo 7º,", citasNormas := [] },
  { numero := "74", tituloLibro := "", estado := .vigente, resumen := "Artículo 74.- Las Oficinas Municipales de Información Laboral no podrán negarse, expresa o tácitamente, a prestar sus servicios, ni podrán hacer discriminación", citasNormas := [] },
  { numero := "75", tituloLibro := "", estado := .vigente, resumen := "Artículo 75.- Las empresas, los organismos técnicos de capacitación o los organismos técnicos intermedios para capacitación que infrinjan las normas de la prese", citasNormas := [] },
  { numero := "76", tituloLibro := "", estado := .vigente, resumen := "Artículo 76.- El administrador, gerente o director de una entidad que fingiere estar inscrita en el Registro Nacional de Organismos Técnicos de Capacitación, y", citasNormas := [] },
  { numero := "77", tituloLibro := "", estado := .vigente, resumen := "Artículo 77.- Los organismos técnicos de capacitación citados en el artículo 12, podrán ser sancionados con la cancelación de su inscripción en el Registro Naci", citasNormas := [] },
  { numero := "78", tituloLibro := "", estado := .vigente, resumen := "Artículo 78.- El Servicio Nacional podrá cancelar el registro de un organismo técnico intermedio para capacitación, cuando incurra en alguna de las siguientes c", citasNormas := [211] },
  { numero := "79", tituloLibro := "", estado := .vigente, resumen := "Artículo 79.- Si los aportes que efectuaren los asociados a los organismos técnicos intermedios para capacitación no se destinaren a los fines previstos en el a", citasNormas := [] }
]

private def bloque2 : Array ArticuloFormal := #[
  { numero := "80", tituloLibro := "", estado := .vigente, resumen := "Artículo 80.- La cancelación del registro de un organismo técnico intermedio para capacitación se hará mediante resolución fundada del Director Nacional. La res", citasNormas := [] },
  { numero := "81", tituloLibro := "", estado := .vigente, resumen := "Artículo 81.- Todo aquel que percibiere indebidamente alguno de los beneficios contemplados en los programas que el Servicio Nacional desarrolle con cargo al Fo", citasNormas := [] },
  { numero := "82", tituloLibro := "", estado := .vigente, resumen := "Artículo 82.- El Servicio Nacional de Capacitación y Empleo, es un organismo técnico del Estado, funcionalmente descentralizado, con personalidad jurídica de de", citasNormas := [] },
  { numero := "83", tituloLibro := "", estado := .vigente, resumen := "Artículo 83.- El Servicio Nacional de Capacitación y Empleo tendrá las siguientes atribuciones y deberes: a) Recabar, procesar y difundir información relevante", citasNormas := [20416] },
  { numero := "84", tituloLibro := "", estado := .vigente, resumen := "Artículo 84.- La dirección superior y la administración del Servicio Nacional corresponderá al Director Nacional del Servicio, quien tendrá las atribuciones y d", citasNormas := [] },
  { numero := "85", tituloLibro := "", estado := .vigente, resumen := "Artículo 85.- Corresponderá especialmente al Director Nacional: 1.- Dirigir, coordinar y controlar todas las actividades del Servicio. 2.- Designar a los funcio", citasNormas := [] },
  { numero := "86", tituloLibro := "", estado := .vigente, resumen := "Artículo 86.- Sin perjuicio de las instrucciones, resoluciones y providencias que dicte el Director Nacional respecto de las Direcciones Regionales, a éstas, en", citasNormas := [] },
  { numero := "87", tituloLibro := "", estado := .vigente, resumen := "Artículo 87.- El Director Nacional será funcionario de la exclusiva confianza del Presidente de la República y será subrogado por el funcionario que éste design", citasNormas := [] },
  { numero := "88", tituloLibro := "", estado := .vigente, resumen := "Artículo 88.- Sustitúyense, a contar del día 1º de abril de 1995, las Plantas de Personal del Servicio Nacional de Capacitación y Empleo, adecuadas por el decre", citasNormas := [3] },
  { numero := "89", tituloLibro := "", estado := .vigente, resumen := "Artículo 89.- Fíjanse los siguientes requisitos para el ingreso y promoción en las plantas y cargos que se indican: Planta de Directivos Jefes de Departamento,", citasNormas := [] },
  { numero := "90", tituloLibro := "", estado := .vigente, resumen := "Artículo 90.- El personal del Servicio Nacional se regirá por el decreto ley N° 249, de 1973, y por la ley Nº 18.834, sobre Estatuto Administrativo.", citasNormas := [249, 18834] },
  { numero := "91", tituloLibro := "", estado := .vigente, resumen := "Artículo 91.- El Servicio Nacional se financiará: a) Con los fondos que le asigne anualmente la Ley de Presupuestos; b) Con los préstamos o créditos que pueda c", citasNormas := [] },
  { numero := "92", tituloLibro := "", estado := .vigente, resumen := "Artículo 92.- El Servicio Nacional abrirá una cuenta especial, subsidiaria de la Cuenta Unica Fiscal, en la que depositará las sumas que ingresen a su patrimoni", citasNormas := [] },
  { numero := "93", tituloLibro := "", estado := .vigente, resumen := "Artículo 93.- La Ley de Presupuestos del Sector Público consultará los aportes fiscales para el Servicio Nacional y el financiamiento de los programas que anual", citasNormas := [] },
  { numero := "94", tituloLibro := "", estado := .vigente, resumen := "Artículo 94.- La presente ley entrará en vigencia el primer día del mes subsiguiente a la fecha de su publicación en el Diario Oficial. Derógase a partir de igu", citasNormas := [1446, 1] },
  { numero := "95", tituloLibro := "", estado := .vigente, resumen := "Artículo 95.- Para todos los efectos el Servicio Nacional de Capacitación y Empleo a que se hace referencia en la presente ley se entenderá como el continuador", citasNormas := [1446] },
  { numero := "Primero", tituloLibro := "", estado := .vigente, resumen := "Artículo Primero.- Las acciones de capacitación iniciadas antes de la vigencia de la presente ley, continuarán rigiéndose por el decreto ley Nº 1.446, de 1976,", citasNormas := [1446] },
  { numero := "Segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo Segundo.- El Director Nacional del Servicio Nacional de Capacitación y Empleo, dentro del plazo de 60 días contados desde la publicación de esta ley, m", citasNormas := [] },
  { numero := "Tercero", tituloLibro := "", estado := .vigente, resumen := "Artículo Tercero.- No obstante la norma general contenida en el artículo anterior, en los cargos de Profesional Grado 7º se encasillará a los funcionarios en ac", citasNormas := [] },
  { numero := "Cuarto", tituloLibro := "", estado := .vigente, resumen := "Artículo Cuarto.- Los encasillamientos o nombramientos en la nueva Planta, no significarán, para el personal en actual servicio en el Servicio Nacional de Capac", citasNormas := [18972] },
  { numero := "Quinto", tituloLibro := "", estado := .vigente, resumen := "Artículo Quinto.- La sustitución de las plantas y los encasillamientos o nombramientos, que establece la presente ley, no serán considerados, en caso alguno, co", citasNormas := [] },
  { numero := "Sexto", tituloLibro := "", estado := .vigente, resumen := "Artículo Sexto.- El personal que actualmente ocupe un cargo en extinción adscrito a la planta de directivos, por aplicación del derecho establecido en el artícu", citasNormas := [18972] },
  { numero := "S", tituloLibro := "", estado := .vigente, resumen := "Artículo Séptimo.- Los requisitos de ingreso establecidos en el artículo 89 para las diferentes plantas, no regirán respecto de los funcionarios actualmente en", citasNormas := [] },
  { numero := "Octavo", tituloLibro := "", estado := .vigente, resumen := "Artículo Octavo.- El mayor gasto que origine la aplicación de esta ley durante el año 1997, se financiará con cargo al presupuesto del Servicio Nacional de Capa", citasNormas := [] },
  { numero := "Noveno", tituloLibro := "", estado := .vigente, resumen := "Artículo Noveno.- No obstante lo dispuesto en el artículo 89, por única vez, los requisitos de ingreso y promoción para los cargos Directivos grados 10º, 11º y", citasNormas := [] },
  { numero := "D", tituloLibro := "", estado := .vigente, resumen := "Artículo Décimo.- Sin perjuicio de lo dispuesto en el artículo 88, los funcionarios sólo tendrán derecho a percibir las diferencias de remuneraciones correspond", citasNormas := [] }
]

/-- Arreglo completo de los 106 artículos de FIJA NUEVO ESTATUTO DE CAPACITACION Y EMPLEO. -/
def articulos : Array ArticuloFormal :=
  bloque0 ++ bloque1 ++ bloque2

/-- Instancia de `CuerpoNormativoCompleto` para FIJA NUEVO ESTATUTO DE CAPACITACION Y EMPLEO. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 106
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 106 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 76201 := rfl

end LeyChilena.LeyesCitadas.Ley_76201

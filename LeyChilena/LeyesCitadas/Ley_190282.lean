/-
  LeyChilena/LeyesCitadas/Ley_190282.lean
  Cuerpo normativo completo de MODIFICA EL CODIGO DEL TRABAJO EN LO RELATIVO A LAS NUEVAS MODALIDADES DE CONTRATACION, AL DERECHO DE SINDICACION, A LOS DERECHOS FUNDAMENTALES DEL TRABAJADOR Y A OTRAS MATERIAS QUE INDICA (idNorma BCN: 190282).
  Total: 9 artículos (vigentes: 9, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/190282.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_190282

open LeyChilena.Kernel

/-- Referencia oficial BCN para MODIFICA EL CODIGO DEL TRABAJO EN LO RELATIVO A LAS NUEVAS MODALIDADES DE CONTRATACION, AL DERECHO DE SINDICACION, A LOS DERECHOS FUNDAMENTALES DEL TRABAJADOR Y A OTRAS MATERIAS QUE INDICA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 190282
    nombreNorma := "MODIFICA EL CODIGO DEL TRABAJO EN LO RELATIVO A LAS NUEVAS MODALIDADES DE CONTRATACION, AL DERECHO DE SINDICACION, A LOS DERECHOS FUNDAMENTALES DEL TRABAJADOR Y A OTRAS MATERIAS QUE INDICA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense las siguientes modificaciones al Código del Trabajo: 1. Agrégase en el artículo 1º, el siguiente inciso final: \"Los trabajadores", citasNormas := [16744, 2] },
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- La presente ley entrará en vigencia el día 1º del mes subsiguiente al de su publicación en el Diario Oficial.", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Otórgase el plazo de dos años, a contar de la fecha de entrada en vigencia de esta ley, para que las organizaciones sindicales vigentes a dicha fe", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- La modificación del artículo único, número 7, letra a), que la presente ley introduce al inciso primero del artículo 22 del Código del Trabajo, só", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- La modificación del artículo único, número 9, letra b), que esta ley incorpora al inciso final del artículo 25 del Código del Trabajo, sólo regirá", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- La modalidad de fomento a la capacitación de jóvenes consagrada en el artículo 183 bis del Código del Trabajo, sólo podrá llevarse a cabo respecto", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- El Director de la Dirección del Trabajo, en el ejercicio de sus atribuciones legales, adoptará las medidas y normas que sean pertinentes para perf", citasNormas := [19240] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7º.- No obstante lo dispuesto en el artículo 266 del Código del Trabajo, en la forma modificada por esta ley, los sindicatos afiliados a confederacione", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8º.- Facúltase al Presidente de la República para que, dentro del plazo de un año, mediante un decreto con fuerza de ley del Ministerio del Trabajo y P", citasNormas := [] }
]

/-- Arreglo completo de los 9 artículos de MODIFICA EL CODIGO DEL TRABAJO EN LO RELATIVO A LAS NUEVAS MODALIDADES DE CONTRATACION, AL DERECHO DE SINDICACION, A LOS DERECHOS FUNDAMENTALES DEL TRABAJADOR Y A OTRAS MATERIAS QUE INDICA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para MODIFICA EL CODIGO DEL TRABAJO EN LO RELATIVO A LAS NUEVAS MODALIDADES DE CONTRATACION, AL DERECHO DE SINDICACION, A LOS DERECHOS FUNDAMENTALES DEL TRABAJADOR Y A OTRAS MATERIAS QUE INDICA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 9
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 9 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 190282 := rfl

end LeyChilena.LeyesCitadas.Ley_190282

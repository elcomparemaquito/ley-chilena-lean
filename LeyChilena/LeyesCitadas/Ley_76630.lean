/-
  LeyChilena/LeyesCitadas/Ley_76630.lean
  Cuerpo normativo completo de INTRODUCE MODIFICACIONES A LA LEY GENERAL DE BANCOS; AL DECRETO LEY Nº 1.097, DE 1975; A LA LEY Nº 18.010, Y AL CODIGO DE COMERCIO (idNorma BCN: 76630).
  Total: 12 artículos (vigentes: 12, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/76630.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_76630

open LeyChilena.Kernel

/-- Referencia oficial BCN para INTRODUCE MODIFICACIONES A LA LEY GENERAL DE BANCOS; AL DECRETO LEY Nº 1.097, DE 1975; A LA LEY Nº 18.010, Y AL CODIGO DE COMERCIO. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 76630
    nombreNorma := "INTRODUCE MODIFICACIONES A LA LEY GENERAL DE BANCOS; AL DECRETO LEY Nº 1.097, DE 1975; A LA LEY Nº 18.010, Y AL CODIGO DE COMERCIO"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º.- Introdúcense las siguientes modificaciones a la Ley General de Bancos, cuyo texto refundido y sistematizado está contenido en el decreto con fuer", citasNormas := [252, 19366, 600, 1097, 4657, 18045, 18046, 251, 3500] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Introdúcense las siguientes modificaciones al decreto ley Nº 1.097, de 1975: 1.- Agréganse los siguientes incisos al artículo 2º: \"La Superintende", citasNormas := [1097] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Introdúcense las siguientes modificaciones a la ley Nº 18.010: 1.- Intercálase el siguiente artículo 5º, nuevo: \"Artículo 5º.- No existe límite de", citasNormas := [18010, 19496] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Elimínase la frase final del artículo 111 del Código de Comercio, que dice: \"y 31 de diciembre de cada año\".", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- Establécese, para el personal de planta y a contrata de la Superintendencia de Bancos e Instituciones Financieras, una bonificación de estímulo po", citasNormas := [18091] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- Deróganse el inciso segundo del artículo 13 del decreto ley Nº 1.097, de 1975, y el artículo 2º del decreto con fuerza de ley Nº 228, de 1960, que", citasNormas := [1097, 228] },
  { numero := "#7", tituloLibro := "", estado := .vigente, resumen := "Artículos Transitorios Artículo 1º.- Los bancos que se encuentren en funcionamiento a la fecha de publicació", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Facúltase al Presidente de la República para que, dentro del plazo de seis meses contado desde la fecha de publicación de esta ley, proceda a fija", citasNormas := [252, 1097] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Las obligaciones contraídas en virtud de la ley Nº 18.010 con anterioridad a la entrada en vigencia de esta ley, continuarán rigiéndose por las no", citasNormas := [18010] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4º.- Los bancos y sociedades financieras en actual funcionamiento deberán completar el capital mínimo que les corresponda de acuerdo con los artículos", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5º.- Las normas generales sobre consolidación de estados financieros que corresponda dictar a la Superintendencia, en virtud de lo señalado en el artíc", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6º.- Durante el año 1997, corresponderá pagar la bonificación de estímulo establecida en el artículo 5º que hubiere correspondido al segundo semestre d", citasNormas := [] }
]

/-- Arreglo completo de los 12 artículos de INTRODUCE MODIFICACIONES A LA LEY GENERAL DE BANCOS; AL DECRETO LEY Nº 1.097, DE 1975; A LA LEY Nº 18.010, Y AL CODIGO DE COMERCIO. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para INTRODUCE MODIFICACIONES A LA LEY GENERAL DE BANCOS; AL DECRETO LEY Nº 1.097, DE 1975; A LA LEY Nº 18.010, Y AL CODIGO DE COMERCIO. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 12
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 12 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 76630 := rfl

end LeyChilena.LeyesCitadas.Ley_76630

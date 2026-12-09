/-
  LeyChilena/LeyesCitadas/Ley_30464.lean
  Cuerpo normativo completo de MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA EN
MATERIA DE GOBIERNOS REGIONALES Y ADMINISTRACION COMUNAL (idNorma BCN: 30464).
  Total: 13 artículos (vigentes: 12, derogados: 0, transitorios: 1).
  Generado automáticamente desde `data/corpus/30464.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_30464

open LeyChilena.Kernel

/-- Referencia oficial BCN para MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA EN
MATERIA DE GOBIERNOS REGIONALES Y ADMINISTRACION COMUNAL. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 30464
    nombreNorma := "MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA EN MATERIA DE GOBIERNOS REGIONALES Y ADMINISTRACION COMUNAL"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1°.- Sustitúyese el artículo 3° de la Constitución Política de la República, por el siguiente: \"Artículo 3°.- El Estado de Chile es unitario, su territ", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2°.- Reemplázase el inciso final del N° 20° del artículo 19 de la Constitución Política de la República, por el siguiente: \"Sin embargo, la ley podrá a", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3°.- Reemplázase, en el N° 9 del artículo 32 de la Constitución Política de la República, la coma (,) después de la expresión \"intendentes\" por la conj", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .vigente, resumen := "Artículo 4°.- Sustitúyese el N° 2) del artículo 54 de la Constitución Política de la República, por el siguiente: \"2) Los intendentes, los gobernadores, los alc", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°.- Intercálase, en el N° 3° del inciso cuarto del artículo 62 de la Constitución Política de la República, entre la palabra \"autónomas\" y la frase \"o", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .vigente, resumen := "Artículo 6°.- Sustitúyese el inciso primero del artículo 85 de la Constitución Política de la República, por el siguiente: \"Artículo 85.- Habrá tribunales elect", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .vigente, resumen := "Artículo 7°.- Sustitúyense los artículos 100 a 104, inclusive de la Constitución Política de la República, por los siguientes: \"Artículo 100.- El Gobierno de ca", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .vigente, resumen := "Artículo 8°.- Reemplázase el inciso primero del artículo 105 de la Constitución Política de la República, por el siguiente: \"Artículo 105.- En cada provincia ex", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .vigente, resumen := "Artículo 9°.- Agrégase el siguiente inciso tercero al artículo 105 de la Constitución Política de la República: \"En cada provincia existirá un consejo económico", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .vigente, resumen := "Artículo 10.- Sustitúyense los artículos 107, 108, 109 y 111 de la Constitución Política de la República, por los siguientes: \"Artículo 107.- La administración", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .vigente, resumen := "Artículo 11.- Derógase el artículo 110 de la Constitución Política de la República.", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .vigente, resumen := "Artículo 12.- Sustitúyense los artículos 112 al 115 de la Constitución Política de la República, por los siguientes: \"Artículo 112.- La Ley establecerá fórmulas", citasNormas := [] },
  { numero := "transitorio", tituloLibro := "", estado := .transitorio, resumen := "Artículo transitorio.- Agréganse a la Constituciíón Política de la República las siguientes disposiciones transitorias: \"Trigésimasegunda.- Mientras no se proce", citasNormas := [] }
]

/-- Arreglo completo de los 13 artículos de MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA EN
MATERIA DE GOBIERNOS REGIONALES Y ADMINISTRACION COMUNAL. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para MODIFICA LA CONSTITUCION POLITICA DE LA REPUBLICA EN
MATERIA DE GOBIERNOS REGIONALES Y ADMINISTRACION COMUNAL. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 13
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 13 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 30464 := rfl

end LeyChilena.LeyesCitadas.Ley_30464

/-
  LeyChilena/LeyesCitadas/Ley_230132.lean
  Cuerpo normativo completo de ESTABLECE FERIADOS (idNorma BCN: 230132).
  Total: 3 artículos (vigentes: 3, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/230132.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_230132

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE FERIADOS. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 230132
    nombreNorma := "ESTABLECE FERIADOS"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º.- Declárase feriado el día 17 de septiembre de 2004.", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Los días 1 de mayo, 18 y 19 de septiembre, 25 de diciembre y 1 de enero de cada año, serán feriados obligatorios e irrenunciables para todos los d", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Incorpórase en el número 7 del artículo 38 del Código del Trabajo, a continuación de la expresión \"establecimiento respectivo\", la siguiente frase", citasNormas := [18700] }
]

/-- Arreglo completo de los 3 artículos de ESTABLECE FERIADOS. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE FERIADOS. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 3
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 3 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 230132 := rfl

end LeyChilena.LeyesCitadas.Ley_230132

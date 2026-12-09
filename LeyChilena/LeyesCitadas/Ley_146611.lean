/-
  LeyChilena/LeyesCitadas/Ley_146611.lean
  Cuerpo normativo completo de INTRODUCE MODIFICACIONES A LOS ARTICULOS 26, 27 Y 84 DE LA CONSTITUCION POLITICA DE LA REPUBLICA, SOBRE CALIFICACION DE LA ELECCION DE PRESIDENTE DE LA REPUBLICA Y TRIBUNAL CALIFICADOR DE ELECCIONES (idNorma BCN: 146611).
  Total: 2 artículos (vigentes: 1, derogados: 0, transitorios: 1).
  Generado automáticamente desde `data/corpus/146611.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_146611

open LeyChilena.Kernel

/-- Referencia oficial BCN para INTRODUCE MODIFICACIONES A LOS ARTICULOS 26, 27 Y 84 DE LA CONSTITUCION POLITICA DE LA REPUBLICA, SOBRE CALIFICACION DE LA ELECCION DE PRESIDENTE DE LA REPUBLICA Y TRIBUNAL CALIFICADOR DE ELECCIONES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 146611
    nombreNorma := "INTRODUCE MODIFICACIONES A LOS ARTICULOS 26, 27 Y 84 DE LA CONSTITUCION POLITICA DE LA REPUBLICA, SOBRE CALIFICACION DE LA ELECCION DE PRESIDENTE DE LA REPUBLICA Y TRIBUNAL CALIFICADOR DE ELECCIONES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense las siguientes modificaciones a la Constitución Política de la República: 1) Reemplázanse los incisos primero y segundo del artíc", citasNormas := [] },
  { numero := "transitorio", tituloLibro := "", estado := .transitorio, resumen := "Artículo transitorio.- Las normas referidas a la integración del Tribunal Calificador de Elecciones regirán a partir del 31 de enero de año 2.000.\".", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de INTRODUCE MODIFICACIONES A LOS ARTICULOS 26, 27 Y 84 DE LA CONSTITUCION POLITICA DE LA REPUBLICA, SOBRE CALIFICACION DE LA ELECCION DE PRESIDENTE DE LA REPUBLICA Y TRIBUNAL CALIFICADOR DE ELECCIONES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para INTRODUCE MODIFICACIONES A LOS ARTICULOS 26, 27 Y 84 DE LA CONSTITUCION POLITICA DE LA REPUBLICA, SOBRE CALIFICACION DE LA ELECCION DE PRESIDENTE DE LA REPUBLICA Y TRIBUNAL CALIFICADOR DE ELECCIONES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 146611 := rfl

end LeyChilena.LeyesCitadas.Ley_146611

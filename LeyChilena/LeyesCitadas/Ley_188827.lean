/-
  LeyChilena/LeyesCitadas/Ley_188827.lean
  Cuerpo normativo completo de REFORMA CONSTITUCIONAL QUE ELIMINA LA CENSURA CINEMATOGRAFICA SUSTITUYENDOLA POR UN SISTEMA DE CALIFICACION Y QUE CONSAGRA EL DERECHO A LA LIBRE CREACION ARTISTICA (idNorma BCN: 188827).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/188827.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_188827

open LeyChilena.Kernel

/-- Referencia oficial BCN para REFORMA CONSTITUCIONAL QUE ELIMINA LA CENSURA CINEMATOGRAFICA SUSTITUYENDOLA POR UN SISTEMA DE CALIFICACION Y QUE CONSAGRA EL DERECHO A LA LIBRE CREACION ARTISTICA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 188827
    nombreNorma := "REFORMA CONSTITUCIONAL QUE ELIMINA LA CENSURA CINEMATOGRAFICA SUSTITUYENDOLA POR UN SISTEMA DE CALIFICACION Y QUE CONSAGRA EL DERECHO A LA LIBRE CREACION ARTISTICA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Introdúcense las siguientes modificaciones a la Constitución Política de la República: a) Reemplázase el párrafo final del número 12.º del art", citasNormas := [679] }
]

/-- Arreglo completo de los 1 artículos de REFORMA CONSTITUCIONAL QUE ELIMINA LA CENSURA CINEMATOGRAFICA SUSTITUYENDOLA POR UN SISTEMA DE CALIFICACION Y QUE CONSAGRA EL DERECHO A LA LIBRE CREACION ARTISTICA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REFORMA CONSTITUCIONAL QUE ELIMINA LA CENSURA CINEMATOGRAFICA SUSTITUYENDOLA POR UN SISTEMA DE CALIFICACION Y QUE CONSAGRA EL DERECHO A LA LIBRE CREACION ARTISTICA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 188827 := rfl

end LeyChilena.LeyesCitadas.Ley_188827

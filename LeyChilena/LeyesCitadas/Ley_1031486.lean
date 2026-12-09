/-
  LeyChilena/LeyesCitadas/Ley_1031486.lean
  Cuerpo normativo completo de RELATIVO AL PROCEDIMIENTO APLICABLE PARA LA PROTECCIÓN DEL INTERÉS COLECTIVO O DIFUSO DE LOS CONSUMIDORES (idNorma BCN: 1031486).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/1031486.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1031486

open LeyChilena.Kernel

/-- Referencia oficial BCN para RELATIVO AL PROCEDIMIENTO APLICABLE PARA LA PROTECCIÓN DEL INTERÉS COLECTIVO O DIFUSO DE LOS CONSUMIDORES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1031486
    nombreNorma := "RELATIVO AL PROCEDIMIENTO APLICABLE PARA LA PROTECCIÓN DEL INTERÉS COLECTIVO O DIFUSO DE LOS CONSUMIDORES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo único.- Modifícase la ley Nº 19.496, que establece normas sobre protección de los derechos de los consumidores, de la siguiente manera: 1.- Reemplázas", citasNormas := [19496] }
]

/-- Arreglo completo de los 1 artículos de RELATIVO AL PROCEDIMIENTO APLICABLE PARA LA PROTECCIÓN DEL INTERÉS COLECTIVO O DIFUSO DE LOS CONSUMIDORES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para RELATIVO AL PROCEDIMIENTO APLICABLE PARA LA PROTECCIÓN DEL INTERÉS COLECTIVO O DIFUSO DE LOS CONSUMIDORES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1031486 := rfl

end LeyChilena.LeyesCitadas.Ley_1031486

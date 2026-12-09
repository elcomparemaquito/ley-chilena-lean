/-
  LeyChilena/LeyesCitadas/Ley_22656.lean
  Cuerpo normativo completo de 1.A COMPAÑÍA DE BOMBEROS DE MAGALLANES (idNorma BCN: 22656).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/22656.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_22656

open LeyChilena.Kernel

/-- Referencia oficial BCN para 1.A COMPAÑÍA DE BOMBEROS DE MAGALLANES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 22656
    nombreNorma := "1.A COMPAÑÍA DE BOMBEROS DE MAGALLANES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "UNICO", tituloLibro := "", estado := .vigente, resumen := "ARTICULO UNICO. Concédese a la primera compañía de bomberos de Magallanes el permiso requerido por el artículo 556 del Código Civil para que pueda conservar, du", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de 1.A COMPAÑÍA DE BOMBEROS DE MAGALLANES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para 1.A COMPAÑÍA DE BOMBEROS DE MAGALLANES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 22656 := rfl

end LeyChilena.LeyesCitadas.Ley_22656

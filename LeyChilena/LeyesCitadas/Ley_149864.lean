/-
  LeyChilena/LeyesCitadas/Ley_149864.lean
  Cuerpo normativo completo de ESTABLECE SANCIONES A PROCEDIMIENTOS DE COBRANZAS
ILEGALES (idNorma BCN: 149864).
  Total: 2 artículos (vigentes: 2, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/149864.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_149864

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE SANCIONES A PROCEDIMIENTOS DE COBRANZAS
ILEGALES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 149864
    nombreNorma := "ESTABLECE SANCIONES A PROCEDIMIENTOS DE COBRANZAS ILEGALES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Artículo 1º.- Introdúcese las siguientes modificaciones en la ley Nº 19.496, que establece normas sobre protección de los derechos de los consumidores: 1. Susti", citasNormas := [19496, 19628] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Introdúcense las siguientes modificaciones al Código Penal: 1. Sustitúyese el numerando primero del artículo 296 por el siguiente: ''1º. Con presi", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de ESTABLECE SANCIONES A PROCEDIMIENTOS DE COBRANZAS
ILEGALES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE SANCIONES A PROCEDIMIENTOS DE COBRANZAS
ILEGALES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 149864 := rfl

end LeyChilena.LeyesCitadas.Ley_149864

/-
  LeyChilena/LeyesCitadas/Ley_21878.lean
  Cuerpo normativo completo de Norma 21878 (idNorma BCN: 21878).
  Total: 2 artículos (vigentes: 2, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/21878.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_21878

open LeyChilena.Kernel

/-- Referencia oficial BCN para Norma 21878. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 21878
    nombreNorma := "Norma 21878"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "Art. 1.º Los azúcares pagarán á su internacion los derechos especificos siguientes: Azúcar refinada de cualquiera procedencia, entera ó molida, húmeda ó seca, p", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ART. 2.° Esta lei comenzará a rejir el 1° de Febrero de 1893.", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de Norma 21878. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para Norma 21878. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 21878 := rfl

end LeyChilena.LeyesCitadas.Ley_21878

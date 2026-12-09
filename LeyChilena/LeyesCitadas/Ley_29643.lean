/-
  LeyChilena/LeyesCitadas/Ley_29643.lean
  Cuerpo normativo completo de ESTABLECE NORMAS DE PROTECCION AL CONSUMIDOR Y DEROGA DECRETO LEY N° 280, DE 1974 (idNorma BCN: 29643).
  Total: 15 artículos (vigentes: 2, derogados: 13, transitorios: 0).
  Generado automáticamente desde `data/corpus/29643.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_29643

open LeyChilena.Kernel

/-- Referencia oficial BCN para ESTABLECE NORMAS DE PROTECCION AL CONSUMIDOR Y DEROGA DECRETO LEY N° 280, DE 1974. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 29643
    nombreNorma := "ESTABLECE NORMAS DE PROTECCION AL CONSUMIDOR Y DEROGA DECRETO LEY N° 280, DE 1974"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .derogado, resumen := "Artículo 1°.- DEROGADO", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .derogado, resumen := "Artículo 2°.-.DEROGADO", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .derogado, resumen := "Artículo 3°.-DEROGADO", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .derogado, resumen := "Artículo 3°BIS.- DEROGADO", citasNormas := [] },
  { numero := "4", tituloLibro := "", estado := .derogado, resumen := "Artículo 4°.- DEROGADO", citasNormas := [] },
  { numero := "5", tituloLibro := "", estado := .vigente, resumen := "Artículo 5°.- El que al vender un bien se comprometiere a proporcionar servicio técnico y repuestos e, injustificadamente, no prestare el servicio o no vendiere", citasNormas := [] },
  { numero := "6", tituloLibro := "", estado := .derogado, resumen := "Artículo 6°.- DEROGADO", citasNormas := [] },
  { numero := "7", tituloLibro := "", estado := .derogado, resumen := "Artículo 7°.-DEROGADO", citasNormas := [] },
  { numero := "8", tituloLibro := "", estado := .derogado, resumen := "Artículo 8°.-DEROGADO", citasNormas := [] },
  { numero := "9", tituloLibro := "", estado := .derogado, resumen := "Artículo 9°.-DEROGADO", citasNormas := [] },
  { numero := "10", tituloLibro := "", estado := .derogado, resumen := "Artículo 10.-DEROGADO", citasNormas := [] },
  { numero := "11", tituloLibro := "", estado := .derogado, resumen := "Artículo 11.-DEROGADO", citasNormas := [] },
  { numero := "11 bis", tituloLibro := "", estado := .derogado, resumen := "Artículo 11 bis.-DEROGADO", citasNormas := [] },
  { numero := "12", tituloLibro := "", estado := .derogado, resumen := "Artículo 12.-DEROGADO", citasNormas := [] },
  { numero := "13", tituloLibro := "", estado := .vigente, resumen := "Artículo 13.- Introdúcense las siguientes modificaciones a la Ley General de Bancos, cuyo texto fue fijado por el decreto con fuerza de ley N° 252, de 1960: a)", citasNormas := [252] }
]

/-- Arreglo completo de los 15 artículos de ESTABLECE NORMAS DE PROTECCION AL CONSUMIDOR Y DEROGA DECRETO LEY N° 280, DE 1974. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para ESTABLECE NORMAS DE PROTECCION AL CONSUMIDOR Y DEROGA DECRETO LEY N° 280, DE 1974. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 15
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 15 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 29643 := rfl

end LeyChilena.LeyesCitadas.Ley_29643

/-
  LeyChilena/LeyesCitadas/Ley_23548.lean
  Cuerpo normativo completo de CONCEDE FONDOS PARA PAGAR CUENTAS PENDIENTES DEL MINISTERIO DE JUSTICIA. (idNorma BCN: 23548).
  Total: 1 artículos (vigentes: 1, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/23548.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_23548

open LeyChilena.Kernel

/-- Referencia oficial BCN para CONCEDE FONDOS PARA PAGAR CUENTAS PENDIENTES DEL MINISTERIO DE JUSTICIA.. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 23548
    nombreNorma := "CONCEDE FONDOS PARA PAGAR CUENTAS PENDIENTES DEL MINISTERIO DE JUSTICIA."
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "Artículo único.-Autorízase al Presidente de la República para que invierta hasta la cantidad de ciento sesenta i seis mil doscientos cuarenta i un pesos diecise", citasNormas := [] }
]

/-- Arreglo completo de los 1 artículos de CONCEDE FONDOS PARA PAGAR CUENTAS PENDIENTES DEL MINISTERIO DE JUSTICIA.. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para CONCEDE FONDOS PARA PAGAR CUENTAS PENDIENTES DEL MINISTERIO DE JUSTICIA.. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 1
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 1 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 23548 := rfl

end LeyChilena.LeyesCitadas.Ley_23548

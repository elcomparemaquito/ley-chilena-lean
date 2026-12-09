/-
  Leyes/DL825_IVA.lean
  Formalización Nivel B del Decreto Ley N° 825 sobre Impuesto a las Ventas y Servicios (IVA)
  (idNorma BCN: 6369; fuente: `data/corpus/6369.json`).
  Incluye:
  - Arts. 1° y 2°: Hecho gravado básico (venta y servicio).
  - Art. 8°: Hechos gravados especiales (importaciones, aportes, retiros, etc.).
  - Art. 14: Tasa general del 19% sobre la base imponible.
  - Arts. 20, 23, 27 y 27 bis: Débito fiscal, crédito fiscal, remanente y devolución activo fijo.
  - Art. 64: Declaración y pago mensual hasta el día 12 de cada mes.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.DL825_IVA

open LeyChilena.Kernel

/-- Referencia oficial al DL N° 825 (Ley sobre Impuesto a las Ventas y Servicios) en BCN. -/
def refIVA (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 6369
    nombreNorma := "DL N° 825 (Ley sobre Impuesto a las Ventas y Servicios - IVA)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Tasa general vigente del IVA según Art. 14 DL N° 825 (19%). -/
def tasaGeneralIVAPorcentaje : Nat := 19

/-- Día límite ordinario de declaración y pago mensual según Art. 64 inc. 1° DL N° 825. -/
def diaLimitePagoMensualIVA : Nat := 12

/-- Tipo de operación bajo los Arts. 1°, 2° y 8° DL N° 825. -/
inductive TipoOperacionIVA where
  | ventaMuebleOInmuebleHabitual  -- Art. 2° N° 1 y 3
  | servicioGravado               -- Art. 2° N° 2 (Ley 21.420)
  | importacionHabitualONo        -- Art. 8° letra a)
  | retiroDeBienes                -- Art. 8° letra d)
  | operacionExentaArt12o13       -- Arts. 12 y 13 (exenciones)
  deriving Repr, DecidableEq, BEq

/-- Determina si la operación configura hecho gravado afecto a IVA (Arts. 1°, 2°, 8°, 12-13). -/
def esOperacionAfectaIVA : TipoOperacionIVA → Bool
  | .operacionExentaArt12o13 => false
  | _                        => true

/-- Calcula el IVA débito fiscal al 19% (Art. 14 DL N° 825) sobre una base neta entera. -/
def calcularIVADebito (baseNeta : Nat) : Nat :=
  (baseNeta * tasaGeneralIVAPorcentaje) / 100

/-- Antecedentes para determinar el saldo de IVA mensual (Arts. 20, 23 y 27 DL N° 825). -/
structure DatosLiquidacionIVA where
  debitoFiscal : Nat
  creditoFiscalDelMes : Nat
  remanenteAnteriorReajustado : Nat := 0
  deriving Repr, DecidableEq, BEq

/-- Resultado de la liquidación mensual de IVA (impuesto a pagar o remanente a favor). -/
structure ResultadoLiquidacionIVA where
  ivaAPagar : Nat
  remanenteSiguientePeriodo : Nat
  deriving Repr, DecidableEq, BEq

/-- Arts. 20, 23 y 27 DL N° 825: Imputación de crédito fiscal y remanente contra el débito. -/
def liquidarIVAMensual (d : DatosLiquidacionIVA) : ResultadoLiquidacionIVA :=
  let creditoTotal := d.creditoFiscalDelMes + d.remanenteAnteriorReajustado
  if d.debitoFiscal >= creditoTotal then
    { ivaAPagar := d.debitoFiscal - creditoTotal, remanenteSiguientePeriodo := 0 }
  else
    { ivaAPagar := 0, remanenteSiguientePeriodo := creditoTotal - d.debitoFiscal }

/-- Antecedentes para devolución de remanente por activo fijo (Art. 27 bis DL N° 825). -/
structure DatosArt27Bis where
  periodosConsecutivosConRemanente : Nat
  originadoEnActivoFijo : Bool
  deriving Repr, DecidableEq, BEq

/-- Art. 27 bis DL N° 825: Requiere al menos 2 períodos tributarios consecutivos de remanente de activo fijo. -/
def procedeDevolucionArt27Bis (d : DatosArt27Bis) : Bool :=
  d.originadoEnActivoFijo && d.periodosConsecutivosConRemanente >= 2

/-- Art. 64 DL N° 825: Verifica si el pago mensual se realiza hasta el día 12 del mes siguiente. -/
def pagoIVAEnPlazoArt64 (diaDelMes : Nat) : Bool :=
  diaDelMes >= 1 && diaDelMes <= diaLimitePagoMensualIVA

/-- Catálogo estructurado Nivel B de disposiciones del DL N° 825 (15 artículos clave). -/
def disposicionesDL825 : Array ReferenciaBCN := #[
  refIVA "1",
  refIVA "2" (some "1°"),
  refIVA "2" (some "2°"),
  refIVA "8" (some "a"),
  refIVA "8" (some "d"),
  refIVA "12",
  refIVA "13",
  refIVA "14",
  refIVA "15",
  refIVA "20",
  refIVA "23",
  refIVA "27",
  refIVA "27 bis",
  refIVA "27 ter",
  refIVA "64"
]

theorem iva_19_porciento_exacto (m : Nat) :
    calcularIVADebito (100 * m) = 19 * m := by
  unfold calcularIVADebito tasaGeneralIVAPorcentaje
  omega

theorem credito_mayor_que_debito_genera_remanente (d : DatosLiquidacionIVA)
    (h : d.creditoFiscalDelMes + d.remanenteAnteriorReajustado > d.debitoFiscal) :
    (liquidarIVAMensual d).ivaAPagar = 0 ∧
    (liquidarIVAMensual d).remanenteSiguientePeriodo > 0 := by
  have hNot : ¬ (d.debitoFiscal ≥ d.creditoFiscalDelMes + d.remanenteAnteriorReajustado) := by omega
  simp [liquidarIVAMensual, hNot]
  omega

theorem art27bis_requiere_2_periodos (d : DatosArt27Bis)
    (hAF : d.originadoEnActivoFijo = true)
    (hPer : d.periodosConsecutivosConRemanente ≥ 2) :
    procedeDevolucionArt27Bis d = true := by
  simp [procedeDevolucionArt27Bis, hAF, hPer]

theorem art64_pago_dia_12_en_plazo :
    pagoIVAEnPlazoArt64 12 = true ∧ pagoIVAEnPlazoArt64 13 = false := by
  decide

theorem cobertura_nivel_b_dl825_al_menos_15 :
    disposicionesDL825.size ≥ 15 := by
  decide

end LeyChilena.Leyes.DL825_IVA

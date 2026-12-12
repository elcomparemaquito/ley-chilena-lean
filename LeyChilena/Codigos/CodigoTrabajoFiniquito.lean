/-
  Codigos/CodigoTrabajoFiniquito.lean
  Subtotal de indemnizaciones legales por término de contrato en Chile
  (Código del Trabajo, DFL 1 2003, idNorma BCN: 207436):
  - Art. 162 / 163 inc. 4°: Indemnización sustitutiva del aviso previo (1 mes).
  - Art. 163: Indemnización por años de servicio (1 mes por año, fracción > 6 meses,
    tope de 11 años = 330 días salvo contratos anteriores al 14-ago-1981).
  - Art. 168: Recargos legales (30%, 50%, 80%, 100%).
  - Art. 172 inc. final: Tope de remuneración base de 90 UF mensuales.
  Usa aritmética entera exacta en centésimos de UF (`CentUF`, `90.00 UF = 9000`).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Codigos.CodigoTrabajo

namespace LeyChilena.Codigos.Finiquito

open LeyChilena.Kernel
open LeyChilena.Codigos.CodigoTrabajo

/-- Centésimos de Unidad de Fomento (`1.00 UF = 100 CentUF`, `90.00 UF = 9000 CentUF`). -/
abbrev CentUF := Nat

/-- Tope legal de remuneración mensual para indemnizaciones (Art. 172 inc. final CT: 90 UF). -/
def topeRemuneracionCentUF : CentUF := 9000

/-- Tope máximo de años de servicio indemnizables (Art. 163 inc. 2° CT: 11 años / 330 días). -/
def topeAniosServicio : Nat := 11

/-- Causal de término de contrato relevante para indemnizaciones y recargos del Art. 168 CT. -/
inductive CausalTermino where
  | art159              -- Art. 159 aplicado injustificadamente (50%)
  | art161Necesidades   -- Art. 161 necesidades de la empresa (30% si improcedente; base Art. 163)
  | art160Injustificado -- Art. 160 aplicado indebidamente (80%)
  | art160GraveSinMotivo -- Art. 160 N° 1, 5 o 6 carente de motivo plausible (100%)
  | sinCausal           -- Despido sin invocación de causal legal (50%)
  | renuncia            -- Renuncia voluntaria del trabajador (sin indemnización Art. 163/168)
  deriving Repr, DecidableEq, BEq

/--
  Art. 163 CT: Calcula los años de servicio computables.
  - Fracción superior a 6 meses (`mesesFraccion > 6`) se aproxima al año completo (+1).
  - Si `conTope11Anios = true` (contratos desde 14-ago-1981), aplica tope de 11 años.
-/
def aniosComputablesArt163
    (aniosCompletos mesesFraccion : Nat)
    (conTope11Anios : Bool := true) (diasAdicionales : Bool := false) : Nat :=
  if aniosCompletos == 0 then
    0
  else
    let brutos := aniosCompletos + (if mesesFraccion > 6 || (mesesFraccion == 6 && diasAdicionales) then 1 else 0)
    if conTope11Anios then min brutos topeAniosServicio else brutos

/-- Art. 172 inc. final CT: Aplica el tope legal de 90,00 UF (`9000 CentUF`) al sueldo base. -/
def sueldoBaseTope90UFCent (sueldoCentUF : CentUF) : CentUF :=
  min sueldoCentUF topeRemuneracionCentUF

/-- Porcentaje de recargo legal sobre la indemnización por años de servicio (Art. 168 CT). -/
def recargoPorcentajeArt168 : CausalTermino → Nat
  | .art161Necesidades    => 30
  | .art159               => 50
  | .sinCausal            => 50
  | .art160Injustificado  => 80
  | .art160GraveSinMotivo => 100
  | .renuncia             => 0

/-- Indemnizaciones legales por años de servicio, aviso previo y recargo, en centésimos de UF. -/
structure ResultadoFiniquito where
  causal : CausalTermino
  sueldoBaseCentUF : CentUF
  aniosComputables : Nat
  indemnizacionAnios : CentUF
  avisoPrevio : CentUF
  recargo : CentUF -- campo histórico truncado al centésimo
  recargoDiezMilesimas : Nat
  /-- Campo histórico del subtotal de estas tres partidas. -/
  totalCentUF : CentUF
  referencias : List ReferenciaBCN
  deriving Repr, DecidableEq, BEq

/-- Subtotal de indemnizaciones. Remuneraciones, feriado y descuentos se liquidan por separado. -/
def ResultadoFiniquito.subtotalIndemnizacionesCentUF (res : ResultadoFiniquito) : CentUF :=
  res.totalCentUF

/-- La simulación supone los presupuestos del art. 168, incluyendo el pronunciamiento
    que corresponda a la causal. No certifica la existencia de una sentencia. -/
inductive Escenario where
  | base | simulacionArt168
  deriving DecidableEq, BEq, Repr

/-- El escenario base se limita al art. 161 y la renuncia. -/
def escenarioAdmitido (causal : CausalTermino) (esc : Escenario) : Bool :=
  match causal with
  | .renuncia => esc == .base
  | .art161Necesidades => true
  | _ => esc == .simulacionArt168

/--
  Calcula las indemnizaciones de los Arts. 162, 163, 168 y 172 del Código del Trabajo.
  Precondición para el cálculo aritmético: escenarioAdmitido y fracción validada.
-/
def calcularFiniquitoCentUF
    (causal : CausalTermino)
    (sueldoCentUF aniosCompletos mesesFraccion : Nat)
    (escenario : Escenario)
    (conTope11Anios : Bool := true)
    (sinAvisoPrevio : Bool := false)
    (diasAdicionales : Bool := false) : ResultadoFiniquito :=
  let refs :=
    [ refCT "162" (some "4")
    , refCT "163"
    , refCT "168"
    , refCT "172" ]
  match causal with
  | .renuncia =>
    { causal := .renuncia
      sueldoBaseCentUF := sueldoBaseTope90UFCent sueldoCentUF
      aniosComputables := 0
      indemnizacionAnios := 0
      avisoPrevio := 0
      recargo := 0
      recargoDiezMilesimas := 0
      totalCentUF := 0
      referencias := refs }
  | _ =>
    let base := sueldoBaseTope90UFCent sueldoCentUF
    let anios := aniosComputablesArt163 aniosCompletos mesesFraccion conTope11Anios diasAdicionales
    let indem := base * anios
    let aviso := if sinAvisoPrevio then base else 0
    let recargoPct := if escenario = .simulacionArt168 then recargoPorcentajeArt168 causal else 0
    let recargo := (indem * recargoPct) / 100
    { causal := causal
      sueldoBaseCentUF := base
      aniosComputables := anios
      indemnizacionAnios := indem
      avisoPrevio := aviso
      recargo := recargo
      recargoDiezMilesimas := indem * recargoPct
      totalCentUF := indem + aviso + recargo
      referencias := refs }

/-- 1. Art. 172 CT: Un sueldo de 120,00 UF queda acotado a 90,00 UF (9000 CentUF). -/
theorem sueldo_120_uf_tope_90_uf :
    sueldoBaseTope90UFCent 12000 = 9000 := by
  decide

/-- 2. Art. 172 CT: Ninguna base indemnizable supera 90,00 UF (9000 CentUF). -/
theorem tope_90_uf_siempre_acotado (s : CentUF) :
    sueldoBaseTope90UFCent s ≤ 9000 := by
  unfold sueldoBaseTope90UFCent topeRemuneracionCentUF
  exact Nat.min_le_right s 9000

/-- 3. Art. 163 CT: 14 años de servicio se acotan a 11 años bajo el régimen general. -/
theorem anios_14_con_tope_11 :
    aniosComputablesArt163 14 0 true = 11 := by
  decide

/-- 4. Art. 163 CT: Fracción superior a 6 meses (e.g., 3 años y 7 meses) computa 4 años. -/
theorem fraccion_mayor_6_meses_suma_1_anio :
    aniosComputablesArt163 3 7 true = 4 := by
  decide

/-- 5. Art. 163 / Art. 7° transitorio: Contratos previos al 14-ago-1981 no tienen tope de 11 años. -/
theorem contrato_pre_1981_sin_tope_11 :
    aniosComputablesArt163 14 0 false = 14 := by
  decide

/--
  6. Subtotal de indemnizaciones (120,00 UF, 14 años, Art. 161 improcedente, sin aviso previo):
     9000 * 11 + 9000 + (9000 * 11) * 30 / 100 = 99000 + 9000 + 29700 = 137700 CentUF (1377,00 UF).
-/
theorem finiquito_ejemplo_120uf_14anios_art161 :
    let res := calcularFiniquitoCentUF .art161Necesidades 12000 14 0 .simulacionArt168 true true
    res.sueldoBaseCentUF = 9000 ∧
    res.aniosComputables = 11 ∧
    res.indemnizacionAnios = 99000 ∧
    res.avisoPrevio = 9000 ∧
    res.recargo = 29700 ∧
    res.totalCentUF = 137700 := by
  decide

/-- 7. La renuncia voluntaria no devenga indemnización por años, aviso previo ni recargo. -/
theorem renuncia_sin_indemnizacion
    (sueldo anios meses : Nat) (tope sinAviso : Bool) :
    (calcularFiniquitoCentUF .renuncia sueldo anios meses .base tope sinAviso).subtotalIndemnizacionesCentUF = 0 := by
  rfl

/-- 8. Art. 163 inc. 1° CT: Menos de 1 año de vigencia (e.g., 0 años y 7 meses) no devenga años de servicio. -/
theorem menos_de_1_anio_no_devenga_art163 :
    aniosComputablesArt163 0 7 true = 0 := by
  decide

/-- Frontera estricta del art. 163, incluye la fracción de un día. -/
theorem exactamente_seis_y_un_dia :
    aniosComputablesArt163 3 6 true false = 3 ∧
    aniosComputablesArt163 3 6 true true = 4 := by decide

theorem base_sin_recargo (c : CausalTermino) (s a m : Nat) (t av d : Bool) :
    (calcularFiniquitoCentUF c s a m .base t av d).recargoDiezMilesimas = 0 := by
  cases c <;> simp [calcularFiniquitoCentUF]

theorem escenarios_art161 :
    (calcularFiniquitoCentUF .art161Necesidades 6000 5 0 .base).totalCentUF = 30000 ∧
    (calcularFiniquitoCentUF .art161Necesidades 6000 5 0 .simulacionArt168).totalCentUF = 39000 ∧
    (calcularFiniquitoCentUF .art161Necesidades 6001 1 0 .simulacionArt168).recargoDiezMilesimas = 180030 := by decide

end LeyChilena.Codigos.Finiquito

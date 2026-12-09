/-
  Codigos/CodigoPenal.lean
  Formalización de principios y reglas del Código Penal de Chile
  (idNorma BCN: 1984; promulgado 1874).
  Incluye:
  - Art. 3° y 21°: Clasificación de delitos (crímenes, simples delitos, faltas).
  - Art. 18°: Principio de legalidad, irretroactividad y excepción *in bonam partem*.
  - Arts. 94° y 95°: Prescripción de la acción penal según gravedad del delito.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Codigos.CodigoPenal

open LeyChilena.Kernel

/-- Referencia oficial al Código Penal en BCN. -/
def refCP (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1984
    nombreNorma := "Código Penal"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/--
  Art. 3° y Art. 21° del Código Penal:
  Clasificación tripartita de las infracciones penales según la gravedad de la pena.
-/
inductive CategoriaDelito where
  | crimenPresidioPerpetuo  -- Crímenes con pena de presidio, reclusión o relegación perpetuos
  | crimen                  -- Otros crímenes
  | simpleDelito            -- Simples delitos
  | falta                   -- Faltas
  deriving Repr, DecidableEq, BEq

/--
  Art. 94° del Código Penal: Plazos de prescripción de la acción penal (en meses).
  - Crímenes con pena perpetua: 15 años (180 meses).
  - Demás crímenes: 10 años (120 meses).
  - Simples delitos: 5 años (60 meses).
  - Faltas: 6 meses.
-/
def plazoPrescripcionMeses : CategoriaDelito → Nat
  | .crimenPresidioPerpetuo => 180
  | .crimen                  => 120
  | .simpleDelito            => 60
  | .falta                   => 6

/--
  Art. 95° del Código Penal: El término de la prescripción empieza a correr
  desde el día en que se hubiere cometido el delito.
-/
def estaPrescritaAccionPenal (cat : CategoriaDelito) (mesesDesdeComision : Nat) : Bool :=
  mesesDesdeComision >= plazoPrescripcionMeses cat

/--
  Art. 18° del Código Penal: Irretroactividad de la ley penal y regla *in bonam partem*.
  Ningún delito se castigará con otra pena que la que le señale una ley promulgada
  con anterioridad a su perpetración, *a menos que* una nueva ley exima al hecho de
  toda pena o le aplique una menos rigurosa (en cuyo caso se aplica la más favorable).
-/
structure LeyPenalComparable where
  severidadPena : Nat  -- 0 = exento de pena; mayor valor = pena más rigurosa
  vigenteAlHecho : Bool
  promulgadaDespues : Bool
  deriving Repr, DecidableEq, BEq

/-- Determina la severidad aplicable entre la ley vigente al hecho y una ley posterior. -/
def severidadAplicableArt18 (leyAlHecho leyPosterior : LeyPenalComparable) : Nat :=
  if leyPosterior.promulgadaDespues && leyPosterior.severidadPena < leyAlHecho.severidadPena then
    leyPosterior.severidadPena
  else
    leyAlHecho.severidadPena

/-- Art. 18° CP: Si una ley posterior es más benigna, prevalece sobre la ley vigente al hecho. -/
theorem art18_in_bonam_partem
    (l1 l2 : LeyPenalComparable)
    (hPost : l2.promulgadaDespues = true)
    (hBenigna : l2.severidadPena < l1.severidadPena) :
    severidadAplicableArt18 l1 l2 = l2.severidadPena := by
  simp [severidadAplicableArt18, hPost, hBenigna]

/-- Art. 18° CP: Si la ley posterior agrava la pena, no es retroactiva (rige la del hecho). -/
theorem art18_irretroactividad_in_peius
    (l1 l2 : LeyPenalComparable)
    (hAgrava : l1.severidadPena <= l2.severidadPena) :
    severidadAplicableArt18 l1 l2 = l1.severidadPena := by
  have hNotLt : ¬ (l2.severidadPena < l1.severidadPena) := Nat.not_lt.mpr hAgrava
  simp [severidadAplicableArt18, hNotLt]

/-- Art. 94° CP: Un crimen prescribe en un plazo estrictamente mayor que un simple delito. -/
theorem prescripcion_crimen_mayor_que_simple_delito :
    plazoPrescripcionMeses .crimen > plazoPrescripcionMeses .simpleDelito := by
  decide

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Adicionales del Código Penal
-- ============================================================================

/-- Art. 1° CP: Concepto de delito y presunción legal de voluntariedad. -/
def refArt1CP : ReferenciaBCN := refCP "1"

structure HechoPunibleArt1 where
  accionUOmisionVoluntaria : Bool
  penadaPorLey : Bool
  deriving Repr, DecidableEq, BEq

def esDelitoArt1 (h : HechoPunibleArt1) : Bool :=
  h.accionUOmisionVoluntaria && h.penadaPorLey

/-- Art. 7° CP: Grados de desarrollo del delito (consumado, frustrado, tentado). -/
def refArt7CP : ReferenciaBCN := refCP "7"

inductive GradoDesarrolloDelito where
  | consumado
  | frustrado
  | tentativa
  deriving Repr, DecidableEq, BEq

/-- Art. 51° y 52° CP: Rebaja de grados de pena respecto del delito consumado. -/
def refArt51CP : ReferenciaBCN := refCP "51"

def rebajaGradosPorDesarrollo : GradoDesarrolloDelito → Nat
  | .consumado => 0
  | .frustrado => 1
  | .tentativa => 2

theorem art51_52_tentativa_rebaja_dos_grados :
    rebajaGradosPorDesarrollo .tentativa = 2 := by
  rfl

/-- Art. 10° N° 4 CP: Eximente de responsabilidad penal por legítima defensa propia. -/
def refArt10N4CP : ReferenciaBCN := refCP "10" (some "N° 4")

structure LegitimaDefensaArt10N4 where
  agresionIlegitima : Bool
  necesidadRacionalMedioEmpleado : Bool
  faltaProvocacionSuficiente : Bool
  deriving Repr, DecidableEq, BEq

def eximePorLegitimaDefensa (l : LegitimaDefensaArt10N4) : Bool :=
  l.agresionIlegitima && l.necesidadRacionalMedioEmpleado && l.faltaProvocacionSuficiente

theorem art10_n4_sin_agresion_ilegitima_no_hay_legitima_defensa (n f : Bool) :
    eximePorLegitimaDefensa
      { agresionIlegitima := false, necesidadRacionalMedioEmpleado := n, faltaProvocacionSuficiente := f } = false := by
  simp [eximePorLegitimaDefensa]

/-- Art. 11° N° 6 CP: Atenuante de irreprochable conducta anterior. -/
def refArt11N6CP : ReferenciaBCN := refCP "11" (some "N° 6")

def concurreIrreprochableConducta (sinCondenasPrevias : Bool) : Bool :=
  sinCondenasPrevias

/-- Art. 12° N° 1 CP: Agravante de alevosía (obrar a traición o sobre seguro). -/
def refArt12N1CP : ReferenciaBCN := refCP "12" (some "N° 1")

def concurreAlevosiaArt12N1 (obraATraicionOSobreSeguro : Bool) : Bool :=
  obraATraicionOSobreSeguro

/-- Art. 15° CP: Formas de autoría penal. -/
def refArt15CP : ReferenciaBCN := refCP "15"

inductive FormaAutoriaArt15 where
  | ejecucionDirecta        -- N° 1
  | induccionOForzamiento   -- N° 2
  | conciertoPrevio         -- N° 3
  deriving Repr, DecidableEq, BEq

def esAutorArt15 (_ : FormaAutoriaArt15) : Bool := true

/-- Art. 67° y 68° CP: Balance simplificado de circunstancias modificatorias (atenuantes vs agravantes). -/
def refArt68CP : ReferenciaBCN := refCP "68"

inductive EfectoDeterminacionPena where
  | rebajaGrados
  | minimoOGradoInferior
  | recorreTodaExtension
  | maximoOGradoSuperior
  deriving Repr, DecidableEq, BEq

def determinarEfectoModificatorias (atenuantes agravantes : Nat) : EfectoDeterminacionPena :=
  if atenuantes >= 2 && agravantes == 0 then .rebajaGrados
  else if atenuantes > agravantes then .minimoOGradoInferior
  else if agravantes > atenuantes then .maximoOGradoSuperior
  else .recorreTodaExtension

theorem art68_dos_atenuantes_sin_agravantes_rebaja :
    determinarEfectoModificatorias 2 0 = .rebajaGrados := by
  rfl

/-- Art. 93° CP: Causales de extinción de la responsabilidad penal. -/
def refArt93CP : ReferenciaBCN := refCP "93"

inductive CausalExtincionPenalArt93 where
  | muerteDelResponsable
  | cumplimientoDeLaCondena
  | amnistia
  | indulto
  | perdonDelOfendidoAccionPrivada
  | prescripcionAccionPenal
  | prescripcionDeLaPena
  deriving Repr, DecidableEq, BEq

def extingueResponsabilidadArt93 (_ : CausalExtincionPenalArt93) : Bool := true

/-- Art. 97° CP: Prescripción de las penas según categoría del delito. -/
def refArt97CP : ReferenciaBCN := refCP "97"

def plazoPrescripcionPenaMeses (cat : CategoriaDelito) : Nat :=
  plazoPrescripcionMeses cat

end LeyChilena.Codigos.CodigoPenal

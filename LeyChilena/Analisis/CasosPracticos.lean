/-
  Analisis/CasosPracticos.lean
  Formalización matemática y lógica de 7 discrepancias, trampas y asimetrías
  prácticas del ordenamiento jurídico chileno, con cifras y artículos verificados
  desde `data/corpus/*.json` y BCN XML (`DL 824 idNorma 6368`, `CT idNorma 6374`,
  `CPC idNorma 22740`, `CPP idNorma 176595`, `CTrabajo idNorma 207436`,
  `CCom idNorma 1974`, `CC idNorma 172986`, `Ley 19.880 idNorma 210676`,
  `Ley 19.496 idNorma 1160403`).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Codigos.CodigoCivil
import LeyChilena.Codigos.CodigoTrabajo
import LeyChilena.Codigos.CodigoComercio
import LeyChilena.Codigos.CodigoProcedimientoCivil
import LeyChilena.Codigos.CodigoTributario
import LeyChilena.Codigos.CodigoProcesalPenal
import LeyChilena.Leyes.Ley19880
import LeyChilena.Leyes.Ley19496
import LeyChilena.Leyes.DL824_LIR

namespace LeyChilena.Analisis.CasosPracticos

open LeyChilena.Kernel

/-! ## Caso 1: Tributario — Trampa Reclamo vs. Devolución (CT Arts. 123 bis, 124, 126, 200) -/

def plazoDevolucionArt126 : DiasCorridos := ⟨1095⟩ -- 3 años corridos (error propio Art. 126)
def plazoReclamoAmpliadoArt124Inc3 : DiasCorridos :=
  ⟨LeyChilena.Codigos.CodigoTributario.plazoReclamoAmpliadoDias⟩ -- 1 año corrido ante TTA si paga dentro de 90 días
def plazoReclamoArt124 : DiasHabilesJudiciales :=
  ⟨LeyChilena.Codigos.CodigoTributario.plazoReclamoOrdinarioDias⟩ -- 90 días hábiles ante TTA (sin pago)
def plazoRAVArt123Bis : DiasHabilesAdmin := ⟨30⟩ -- 30 días hábiles administrativos (RAV)

def plazoFiscalizacionSII (sinDeclaracionOMaliciosa : Bool) : DiasCorridos :=
  ⟨if sinDeclaracionOMaliciosa then 2190 else 1095⟩ -- 6 años vs 3 años corridos (Art. 200 CT)

/--
  Art. 126 N° 2 CT prohíbe usar la petición administrativa de devolución (3 años)
  respecto de liquidaciones o giros reclamables. Sin embargo, si el contribuyente
  paga la liquidación dentro de los 90 días hábiles, el Art. 124 inc. 3° CT
  amplía el plazo para reclamar judicialmente ante el TTA a 1 año (365 días corridos),
  aunque cierra la vía administrativa del Art. 126 N° 2.
-/
def viaAdminArt126Disponible (existeLiquidacionOGiro : Bool) : Bool :=
  !existeLiquidacionOGiro

def plazoJudicialTTASiPaga (pagaDentroDe90DiasHabiles : Bool) : Option DiasCorridos :=
  if pagaDentroDe90DiasHabiles then some plazoReclamoAmpliadoArt124Inc3 else none

theorem trampa_pago_sin_reclamo_cierra_via_admin_y_amplia_tta :
    viaAdminArt126Disponible false = true ∧
    viaAdminArt126Disponible true = false ∧
    plazoJudicialTTASiPaga true = some ⟨365⟩ ∧
    plazoDevolucionArt126.valor - plazoReclamoAmpliadoArt124Inc3.valor = 730 := by
  decide

theorem asimetria_sii_vs_contribuyente :
    (plazoFiscalizacionSII true).valor = 2190 ∧
    plazoReclamoAmpliadoArt124Inc3.valor = 365 ∧
    plazoReclamoArt124.valor = 90 ∧
    plazoRAVArt123Bis.valor = 30 ∧
    (plazoFiscalizacionSII true).valor / plazoReclamoAmpliadoArt124Inc3.valor = 6 := by
  decide

/-! ## Caso 2: Tributario — Arbitraje de Tramos Global Complementario (DL 824 LIR Art. 52) -/

/--
  Precondiciones antielusión para que una división de rentas (*income splitting*)
  sea jurídicamente válida en Chile:
  - `cumpleSustanciaEconomicaNGA`: no constituye abuso ni simulación bajo Arts. 4 bis–quinquies CT.
  - `sinRetiroDesproporcionadoArt14A`: no gatilla impuesto multa de 40% del Art. 14 A N° 9 / Art. 21 LIR.
-/
structure EstructuraSocietariaSplit where
  cumpleSustanciaEconomicaNGA : Bool
  sinRetiroDesproporcionadoArt14A : Bool
  deriving Repr, DecidableEq, BEq

def splittingPermitido (e : EstructuraSocietariaSplit) : Bool :=
  e.cumpleSustanciaEconomicaNGA && e.sinRetiroDesproporcionadoArt14A

/--
  Ahorro exacto en diezmilésimos de MilliUTA (`10.000.000 = 1 UTA`) usando
  la implementación canónica `DL824_LIR.calcularIGCArt52Escala`.
-/
def ahorroSplitting120UtaValido (e : EstructuraSocietariaSplit) : Option Nat :=
  if splittingPermitido e then
    some (LeyChilena.Leyes.DL824_LIR.calcularIGCArt52Escala 120000 -
          4 * LeyChilena.Leyes.DL824_LIR.calcularIGCArt52Escala 30000)
  else
    none

/--
  *Income splitting*: 120 UTA concentradas en 1 persona pagan 18,68 UTA (186.800.000
  diezmilésimos de mUTA, tasa marginal 30,4%), mientras divididas entre 4 socios de 30 UTA
  (bajo estricto cumplimiento de NGA y Art. 14 A N° 9 LIR) pagan 2,64 UTA
  (ahorro de 16,04 UTA, tasa marginal 4,0%).
-/
theorem arbitraje_global_complementario_120_uta
    (e : EstructuraSocietariaSplit)
    (hNGA : e.cumpleSustanciaEconomicaNGA = true)
    (hArt14A : e.sinRetiroDesproporcionadoArt14A = true) :
    LeyChilena.Leyes.DL824_LIR.calcularIGCArt52Escala 120000 = 186800000 ∧
    4 * LeyChilena.Leyes.DL824_LIR.calcularIGCArt52Escala 30000 = 26400000 ∧
    ahorroSplitting120UtaValido e = some 160400000 ∧
    LeyChilena.Leyes.DL824_LIR.tasaMarginalArt52 120000 = 3040 ∧
    LeyChilena.Leyes.DL824_LIR.tasaMarginalArt52 30000 = 400 := by
  simp [ahorroSplitting120UtaValido, splittingPermitido, hNGA, hArt14A]
  decide

/-! ## Caso 3: El "Sábado Mágico" en Plazos (CPC Art. 66, Ley 19.880 Art. 25, CT Art. 10, CPP Art. 14) -/

inductive RegimenPlazo where
  | cppCorridos         -- CPP Art. 14: todos los días hábiles
  | cpcJudicial         -- CPC Art. 66: excluye domingos y feriados (sábado SÍ cuenta)
  | ley19880Admin       -- Ley 19.880 Art. 25 / CT Art. 10 inc. 3°: excluye sábados, domingos y feriados
  deriving Repr, DecidableEq, BEq

/-- Determina si el día `d` (0 = Lunes, 5 = Sábado, 6 = Domingo) es hábil, dado `esFeriado`. -/
def esDiaHabilEnCalendario (reg : RegimenPlazo) (diaIdx : Nat) (esFeriado : Nat → Bool) : Bool :=
  match reg with
  | .cppCorridos => true
  | .cpcJudicial => !(diaIdx % 7 == 6) && !esFeriado diaIdx
  | .ley19880Admin => !(diaIdx % 7 == 5) && !(diaIdx % 7 == 6) && !esFeriado diaIdx

/-- Simula cuántos días calendario transcurren para completar `objetivo` días hábiles desde día 0. -/
def diasCalendarioParaPlazo
    (reg : RegimenPlazo) (objetivo : Nat) (esFeriado : Nat → Bool)
    (diaActual : Nat := 0) (acumulados : Nat := 0) (fuel : Nat := 60) : Nat :=
  match fuel with
  | 0 => diaActual
  | fuel' + 1 =>
    if acumulados >= objetivo then diaActual
    else
      let inc := if esDiaHabilEnCalendario reg diaActual esFeriado then 1 else 0
      diasCalendarioParaPlazo reg objetivo esFeriado (diaActual + 1) (acumulados + inc) fuel'

/--
  Simulación concreta: plazo de 15 días iniciado un lunes (día 0) con 1 feriado
  el segundo miércoles (día 9). Los tres regímenes divergen en días calendario reales.
-/
theorem sabado_magico_divergencia_15_dias :
    let feriado := fun d : Nat => d == 9
    diasCalendarioParaPlazo .cppCorridos 15 feriado = 15 ∧
    diasCalendarioParaPlazo .cpcJudicial 15 feriado = 18 ∧
    diasCalendarioParaPlazo .ley19880Admin 15 feriado = 22 := by
  decide

/-! ## Caso 4: Laboral — Salto 60→90 días y Acantilado 2 años → 6 meses (CT Arts. 168 & 510) -/

def plazoDespidoConInspeccion (reclamoInspeccion : Bool) (diasTramiteInspeccion : Nat) : Nat :=
  if reclamoInspeccion then min 90 (60 + diasTramiteInspeccion) else 60

theorem salto_60_a_90_con_inspeccion :
    plazoDespidoConInspeccion false 0 = 60 ∧
    plazoDespidoConInspeccion true 35 = 90 := by
  decide

theorem acantilado_prescripcion_laboral_art510 :
    LeyChilena.Codigos.CodigoTrabajo.plazoPrescripcionLaboralMeses .derechoGeneralCT = 24 ∧
    LeyChilena.Codigos.CodigoTrabajo.plazoPrescripcionLaboralMeses .accionContratoTerminado = 6 ∧
    24 - 6 = 18 ∧
    LeyChilena.Codigos.CodigoTrabajo.porcentajeRecargoDespido .art161NecesidadesEmpresa = 30 ∧
    LeyChilena.Codigos.CodigoTrabajo.porcentajeRecargoDespido .art160N1_5_6SinMotivoPlausible = 100 := by
  decide

/-! ## Caso 5: Consumidor vs. Civil vs. Comercial — Prescripción contra Incapaces (CCom Art. 822 vs CC Arts. 2509/2520) -/

def prescripcionEfectivaIncapazAnios (esMercantil : Bool) (anosSuspension : Nat) : Nat :=
  if esMercantil then 4 else min 10 (5 + anosSuspension)

theorem asimetria_incapaz_civil_vs_comercial :
    prescripcionEfectivaIncapazAnios false 8 = 10 ∧
    prescripcionEfectivaIncapazAnios true 8 = 4 ∧
    LeyChilena.Codigos.CodigoComercio.prescripcionCorreContraPersona true = true := by
  decide

/-! ## Caso 6: Administrativo vs. SII — Invalidación 1 año vs. Fiscalización 3/6 años (Ley 19.880 Arts. 53/64/65 vs CT Art. 200) -/

def plazoInvalidacionLey19880BCNAnos : Nat := 1  -- Texto vigente BCN XML Art. 53 (idNorma 210676)

theorem asimetria_invalidacion_admin_vs_sii :
    plazoInvalidacionLey19880BCNAnos < 3 ∧
    plazoInvalidacionLey19880BCNAnos < 6 := by
  decide

theorem silencio_positivo_vs_negativo_fiscal :
    LeyChilena.Leyes.Ley19880.evaluarSilencioAdmin
      { plazoVencidoSinResolucion := true, denunciaIncumplimientoRealizada := true,
        diasHabilesTrasDenuncia := 5, afectaPatrimonioFiscal := false } = .positivo ∧
    LeyChilena.Leyes.Ley19880.evaluarSilencioAdmin
      { plazoVencidoSinResolucion := true, denunciaIncumplimientoRealizada := true,
        diasHabilesTrasDenuncia := 5, afectaPatrimonioFiscal := true } = .negativo := by
  decide

/-! ## Caso 7: Asimetrías de Edad y Sexo (CC Arts. 26 & 1447 vs. CT Art. 13) -/

inductive CapacidadLaboral where
  | prohibidoMenores15
  | adolescenteConAutorizacion
  | plenoMayor18
  deriving Repr, DecidableEq, BEq

def capacidadLaboralArt13 (edad : Nat) (_esMujer : Bool) : CapacidadLaboral :=
  if edad < 15 then .prohibidoMenores15
  else if edad < 18 then .adolescenteConAutorizacion
  else .plenoMayor18

theorem brecha_sexuada_cc_vs_uniformidad_laboral :
    LeyChilena.Codigos.CodigoCivil.clasificarEdad 13 false = .impuber ∧
    LeyChilena.Codigos.CodigoCivil.clasificarEdad 13 true = .menorAdulto ∧
    capacidadLaboralArt13 13 false = capacidadLaboralArt13 13 true := by
  decide

end LeyChilena.Analisis.CasosPracticos

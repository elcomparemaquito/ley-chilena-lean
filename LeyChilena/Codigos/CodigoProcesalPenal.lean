/-
  Codigos/CodigoProcesalPenal.lean
  Formalización de reglas del Código Procesal Penal de Chile
  (Ley N° 19.696; idNorma BCN: 176595).
  Incluye:
  - Art. 14°: Días y horas hábiles; no suspensión de plazos por feriados.
  - Art. 17°: Nuevo plazo por fuerza mayor o caso fortuito.
  - Art. 250°: Causales de sobreseimiento definitivo.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Codigos.CodigoProcesalPenal

open LeyChilena.Kernel

/-- Referencia oficial al Código Procesal Penal en BCN. -/
def refCPP (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 176595
    nombreNorma := "Código Procesal Penal"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2000, mes := 10, dia := 12 } }

/--
  Art. 14° inc. 1° y 2° del Código Procesal Penal:
  "Todos los días y horas serán hábiles para las actuaciones del procedimiento penal
  y no se suspenderán los plazos por la interposición de días feriados."
  (Excepción en inc. 3°: si un plazo de días vence en día feriado, se amplía hasta las
  24 horas del día siguiente que no fuere feriado).
-/
def reglaPlazoProcesalPenal : ReglaDerrotable Bool TipoDias :=
  { referencia := refCPP "14" (some "2")
    condicionBase := fun esProcedimientoPenal => esProcedimientoPenal
    excepciones := []
    consecuencia := fun _ => .corridos }

/--
  Art. 17° del Código Procesal Penal:
  Quien se hubiere visto impedido de ejercer un derecho o desarrollar una actividad
  dentro del plazo por un hecho que no le fuere imputable (defecto en notificación,
  fuerza mayor o caso fortuito), podrá solicitar nuevo plazo dentro de 5 días
  siguientes al cese del impedimento.
-/
structure SolicitudNuevoPlazoArt17 where
  impedidoPorFuerzaMayor : Bool
  diasDesdeCeseImpedimento : Nat
  deriving Repr, DecidableEq, BEq

def procedeNuevoPlazoArt17 (s : SolicitudNuevoPlazoArt17) : Bool :=
  s.impedidoPorFuerzaMayor && s.diasDesdeCeseImpedimento <= 5

/--
  Art. 250° del Código Procesal Penal: Causales de sobreseimiento definitivo.
-/
structure CausalesSobreseimientoArt250 where
  hechoNoConstitutivoDeDelito : Bool := false     -- letra a)
  inocenciaClaramenteEstablecida : Bool := false  -- letra b)
  extintaResponsabilidadPenal : Bool := false     -- letra c) (incluye prescripción)
  acontecimientoExtintivo : Bool := false         -- letra d)
  hechoAnteriorSobreseidoOJuzgado : Bool := false  -- letra f) (cosa juzgada)
  deriving Repr, DecidableEq, BEq

def debeDictarseSobreseimientoDefinitivo (c : CausalesSobreseimientoArt250) : Bool :=
  c.hechoNoConstitutivoDeDelito ||
  c.inocenciaClaramenteEstablecida ||
  c.extintaResponsabilidadPenal ||
  c.acontecimientoExtintivo ||
  c.hechoAnteriorSobreseidoOJuzgado

/-- Art. 14° CPP: En procedimiento penal los plazos de días corren sin suspensión por feriados. -/
theorem art14_cpp_plazos_corridos :
    reglaPlazoProcesalPenal.evaluar true = some .corridos := by
  rfl

/-- Art. 250° letra c) CPP: La extinción de la responsabilidad penal obliga al sobreseimiento definitivo. -/
theorem art250_sobreseimiento_por_extincion (c : CausalesSobreseimientoArt250)
    (h : c.extintaResponsabilidadPenal = true) :
    debeDictarseSobreseimientoDefinitivo c = true := by
  simp [debeDictarseSobreseimientoDefinitivo, h]

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Adicionales del Código Procesal Penal
-- ============================================================================

/-- Art. 4° CPP: Presunción de inocencia hasta sentencia condenatoria firme. -/
def refArt4CPP : ReferenciaBCN := refCPP "4"

def puedeTratarseComoCulpableArt4 (condenadoPorSentenciaFirme : Bool) : Bool :=
  condenadoPorSentenciaFirme

theorem art4_sin_sentencia_firme_rige_inocencia :
    puedeTratarseComoCulpableArt4 false = false := by
  rfl

/-- Art. 5° CPP: Legalidad de medidas restrictivas de libertad e interdicción de analogía. -/
def refArt5CPP : ReferenciaBCN := refCPP "5" (some "2")

def esValidaMedidaRestrictivaArt5 (autorizadaExpresamentePorLey : Bool) (aplicadaPorAnalogia : Bool) : Bool :=
  autorizadaExpresamentePorLey && !aplicadaPorAnalogia

theorem art5_prohibe_analogia_en_medidas_restrictivas (a : Bool) :
    esValidaMedidaRestrictivaArt5 a true = false := by
  simp [esValidaMedidaRestrictivaArt5]

/-- Art. 8° CPP: Derecho a defensa letrada desde la primera actuación del procedimiento. -/
def refArt8CPP : ReferenciaBCN := refCPP "8"

def cumpleDerechoDefensaArt8 (cuentaConAbogadoDesdePrimeraActuacion : Bool) : Bool :=
  cuentaConAbogadoDesdePrimeraActuacion

/-- Art. 9° CPP: Autorización judicial previa para actuaciones que afecten derechos constitucionales. -/
def refArt9CPP : ReferenciaBCN := refCPP "9"

structure DiligenciaIntrusivaArt9 where
  privaRestringeOPerturbaGarantia : Bool
  autorizacionJudicialPrevia : Bool
  excepcionLegalFlagranciaOUrgencia : Bool := false
  deriving Repr, DecidableEq, BEq

def esLicitaDiligenciaArt9 (d : DiligenciaIntrusivaArt9) : Bool :=
  if !d.privaRestringeOPerturbaGarantia then true
  else d.autorizacionJudicialPrevia || d.excepcionLegalFlagranciaOUrgencia

/-- Art. 131° CPP: Plazo máximo de detención (24 horas para poner a disposición del juez de garantía). -/
def refArt131CPP : ReferenciaBCN := refCPP "131"

def plazoMaximoDetencionHoras : Nat := 24

def detencionDentroDePlazoArt131 (horasTranscurridas : Nat) : Bool :=
  horasTranscurridas <= plazoMaximoDetencionHoras

theorem art131_detencion_25_horas_ilegal :
    detencionDentroDePlazoArt131 25 = false := by
  rfl

/-- Art. 140° CPP: Requisitos copulativos de la prisión preventiva. -/
def refArt140CPP : ReferenciaBCN := refCPP "140"

structure SolicitudPrisionPreventivaArt140 where
  formalizadaInvestigacion : Bool
  antecedentesJustificanExistenciaDelito : Bool -- letra a)
  presuncionesFundadasParticipacion : Bool      -- letra b)
  necesidadDeCautelaCalificada : Bool           -- letra c)
  deriving Repr, DecidableEq, BEq

def procedePrisionPreventivaArt140 (s : SolicitudPrisionPreventivaArt140) : Bool :=
  s.formalizadaInvestigacion &&
  s.antecedentesJustificanExistenciaDelito &&
  s.presuncionesFundadasParticipacion &&
  s.necesidadDeCautelaCalificada

theorem art140_sin_necesidad_cautela_no_procede_prision_preventiva (f a b : Bool) :
    procedePrisionPreventivaArt140
      { formalizadaInvestigacion := f
        antecedentesJustificanExistenciaDelito := a
        presuncionesFundadasParticipacion := b
        necesidadDeCautelaCalificada := false } = false := by
  simp [procedePrisionPreventivaArt140]

/-- Art. 233° CPP: Efectos de la formalización de la investigación (suspende prescripción penal). -/
def refArt233CPP : ReferenciaBCN := refCPP "233"

def suspendePrescripcionPenalArt233 (investigacionFormalizada : Bool) : Bool :=
  investigacionFormalizada

/-- Art. 247° CPP: Plazo máximo legal de cierre de la investigación (2 años desde la formalización). -/
def refArt247CPP : ReferenciaBCN := refCPP "247"

def plazoMaximoInvestigacionMeses : Nat := 24

def excedePlazoInvestigacionArt247 (mesesDesdeFormalizacion : Nat) : Bool :=
  mesesDesdeFormalizacion > plazoMaximoInvestigacionMeses

/-- Art. 276° inc. 3° CPP: Exclusión de prueba ilícita obtenida con infracción de garantías fundamentales. -/
def refArt276CPP : ReferenciaBCN := refCPP "276" (some "3")

def debeExcluirsePruebaArt276 (obtenidaConInfraccionGarantias : Bool) : Bool :=
  obtenidaConInfraccionGarantias

theorem art276_prueba_ilicita_se_excluye :
    debeExcluirsePruebaArt276 true = true := by
  rfl

/-- Art. 372° y 373° CPP: Recurso de nulidad penal (plazo 10 días corridos). -/
def refArt372CPP : ReferenciaBCN := refCPP "372"

def plazoRecursoNulidadPenalDias : Nat := 10

def esOportunoRecursoNulidadArt372 (diasDesdeNotificacionSentencia : Nat) : Bool :=
  diasDesdeNotificacionSentencia <= plazoRecursoNulidadPenalDias

theorem art372_nulidad_dia_11_extemporanea :
    esOportunoRecursoNulidadArt372 11 = false := by
  rfl

end LeyChilena.Codigos.CodigoProcesalPenal

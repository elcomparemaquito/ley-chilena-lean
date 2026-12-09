/-
  Codigos/CodigoTrabajo.lean
  Formalización de disposiciones clave del Código del Trabajo de Chile
  (DFL 1, 2003, Ministerio del Trabajo y Previsión Social; idNorma BCN: 207436;
  fuente: legalize-cl `CL-207436.md`).
  Incluye:
  - Art. 22: Jornada ordinaria máxima de 40 horas semanales y exclusiones.
  - Art. 168: Reclamación por despido (60 días hábiles, tope 90 días con reclamo, recargos).
  - Art. 510: Prescripción laboral (2 años derechos, 6 meses acciones/horas extra, tope 1 año).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Kernel.Calendario

namespace LeyChilena.Codigos.CodigoTrabajo

open LeyChilena.Kernel

/-- Referencia oficial al Código del Trabajo en BCN. -/
def refCT (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 207436
    nombreNorma := "Código del Trabajo"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-! ## Libro I: Jornada ordinaria de trabajo (Art. 22) -/

/-- Máximo legal de la jornada ordinaria semanal según Art. 22 inc. 1° CT (Ley N° 21.561). -/
def jornadaMaximaSemanalHoras : Nat := 40

/-- Datos laborales para determinar sujeción a la limitación de jornada ordinaria (Art. 22 CT). -/
structure DatosTrabajadorJornada where
  esGerenteOApoderadoAdmin : Bool := false
  sinFiscalizacionSuperiorInmediata : Bool := false
  enNavePesquera : Bool := false
  esDeportistaProfesionalOConexo : Bool := false
  horasSemanalesPactadas : Nat
  deriving Repr, DecidableEq, BEq

/-- Exclusión de la limitación de jornada ordinaria del Art. 22 inc. 2° y ss. CT. -/
def excluidoLimitacionJornada (d : DatosTrabajadorJornada) : Bool :=
  d.esGerenteOApoderadoAdmin ||
  d.sinFiscalizacionSuperiorInmediata ||
  d.enNavePesquera ||
  d.esDeportistaProfesionalOConexo

/--
  Art. 22 CT como regla derrotable: fija el límite de 40 horas semanales salvo que
  concurra alguna de las causales legales de exclusión.
-/
def reglaJornadaOrdinariaArt22 : ReglaDerrotable DatosTrabajadorJornada Nat :=
  { referencia := refCT "22" (some "1")
    condicionBase := fun _ => true
    excepciones :=
      [ { descripcion := "Exclusión Art. 22 inc. 2° y ss. (gerentes, sin fiscalización, naves pesqueras, deportistas)"
          referencia := refCT "22" (some "2")
          aplica := excluidoLimitacionJornada } ]
    consecuencia := fun _ => jornadaMaximaSemanalHoras }

/-- Verifica si la jornada pactada cumple el tope del Art. 22 inc. 1° CT. -/
def jornadaOrdinariaValida (d : DatosTrabajadorJornada) : Bool :=
  match reglaJornadaOrdinariaArt22.evaluar d with
  | some maxHoras => d.horasSemanalesPactadas <= maxHoras
  | none => true

theorem trabajador_sujeto_a_jornada_tope_40 (d : DatosTrabajadorJornada)
    (hNoExcl : excluidoLimitacionJornada d = false) :
    reglaJornadaOrdinariaArt22.evaluar d = some 40 := by
  simp [reglaJornadaOrdinariaArt22, ReglaDerrotable.evaluar, hNoExcl, jornadaMaximaSemanalHoras]

/-! ## Libro I, Título V: Reclamación por despido injustificado (Art. 168) -/

/-- Plazo general para reclamar por despido injustificado, indebido o improcedente (Art. 168 inc. 1°). -/
def plazoReclamoDespidoDiasHabiles : Nat := 60

/-- Tope máximo absoluto considerando suspensión ante la Inspección del Trabajo (Art. 168 inc. final). -/
def topeReclamoDespidoDiasHabiles : Nat := 90

/-- Causal de término invocada por el empleador relevante para los recargos del Art. 168 CT. -/
inductive CausalDespidoInvocada where
  | art161NecesidadesEmpresa
  | art159OSinCausal
  | art160Otras
  | art160N1_5_6SinMotivoPlausible
  deriving Repr, DecidableEq, BEq

/-- Porcentaje de recargo sobre la indemnización por años de servicio según Art. 168 CT. -/
def porcentajeRecargoDespido : CausalDespidoInvocada → Nat
  | .art161NecesidadesEmpresa       => 30
  | .art159OSinCausal               => 50
  | .art160Otras                    => 80
  | .art160N1_5_6SinMotivoPlausible => 100

/-- Antecedentes temporales de la acción de reclamo por despido (Art. 168 CT). -/
structure DatosReclamoDespido where
  diasHabilesDesdeSeparacion : Nat
  reclamoEnInspeccionDentroDe60 : Bool := false
  diasHabilesDescontadaSuspension : Nat
  deriving Repr, DecidableEq, BEq

/--
  Art. 168 inc. 1° e inc. final CT:
  El trabajador puede recurrir dentro de 60 días hábiles desde la separación; si interpuso
  reclamo ante la Inspección dentro de ese plazo, éste se suspende, pero en ningún caso podrá
  recurrirse transcurridos 90 días hábiles desde la separación.
-/
def puedeReclamarDespido (d : DatosReclamoDespido) : Bool :=
  if d.diasHabilesDesdeSeparacion > topeReclamoDespidoDiasHabiles then
    false
  else if d.reclamoEnInspeccionDentroDe60 then
    d.diasHabilesDescontadaSuspension <= plazoReclamoDespidoDiasHabiles
  else
    d.diasHabilesDesdeSeparacion <= plazoReclamoDespidoDiasHabiles

theorem despido_fuera_plazo_90_dias_caduca (d : DatosReclamoDespido)
    (h : d.diasHabilesDesdeSeparacion > 90) :
    puedeReclamarDespido d = false := by
  simp [puedeReclamarDespido, topeReclamoDespidoDiasHabiles, h]

theorem despido_sin_inspeccion_caduca_sobre_60 (d : DatosReclamoDespido)
    (hNoInsp : d.reclamoEnInspeccionDentroDe60 = false)
    (hDias : d.diasHabilesDesdeSeparacion > 60) :
    puedeReclamarDespido d = false := by
  have hnot : ¬ (d.diasHabilesDesdeSeparacion ≤ 60) := by omega
  simp [puedeReclamarDespido, hNoInsp, plazoReclamoDespidoDiasHabiles, hnot]

/-! ## Libro V: Prescripción de derechos y acciones laborales (Art. 510) -/

/-- Tipo de pretensión laboral para efectos de prescripción según el Art. 510 CT. -/
inductive TipoPretensionLaboral where
  | derechoGeneralCT           -- Inc. 1°: 2 años desde exigibilidad
  | accionContratoTerminado    -- Inc. 2°: 6 meses desde terminación de los servicios
  | nulidadDespidoArt162       -- Inc. 3°: 6 meses desde suspensión de los servicios
  | cobroHorasExtraordinarias  -- Inc. 4°: 6 meses desde que debieron pagarse
  deriving Repr, DecidableEq, BEq

/-- Plazo base de prescripción en meses según Art. 510 CT. -/
def plazoPrescripcionLaboralMeses : TipoPretensionLaboral → Nat
  | .derechoGeneralCT          => 24
  | .accionContratoTerminado   => 6
  | .nulidadDespidoArt162      => 6
  | .cobroHorasExtraordinarias => 6

/-- Antecedentes para evaluar prescripción laboral con eventual suspensión (Art. 510 inc. 6°). -/
structure DatosPrescripcionLaboral where
  pretension : TipoPretensionLaboral
  mesesTranscurridos : Nat
  mesesDescontadaSuspensionInspeccion : Nat
  reclamoAdministrativoValido : Bool := false
  interrumpidaJudicialmente : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 510 CT:
  - Regla general: 24 meses (derechos) o 6 meses (acciones post-término, nulidad despido, horas extra).
  - Suspensión por reclamo administrativo ante la Inspección del Trabajo: en ningún caso
    podrá exceder de 1 año (12 meses) contado desde el término de los servicios (inc. 6°).
-/
def accionLaboralPrescrita (d : DatosPrescripcionLaboral) : Bool :=
  if d.interrumpidaJudicialmente then
    false
  else if d.reclamoAdministrativoValido && d.pretension != .derechoGeneralCT then
    d.mesesTranscurridos > 12 ||
      d.mesesDescontadaSuspensionInspeccion >= plazoPrescripcionLaboralMeses d.pretension
  else
    d.mesesTranscurridos >= plazoPrescripcionLaboralMeses d.pretension

theorem prescripcion_derechos_generales_24_meses (d : DatosPrescripcionLaboral)
    (hTipo : d.pretension = .derechoGeneralCT)
    (hNoInt : d.interrumpidaJudicialmente = false)
    (hMeses : d.mesesTranscurridos ≥ 24) :
    accionLaboralPrescrita d = true := by
  have hne : (TipoPretensionLaboral.derechoGeneralCT != .derechoGeneralCT) = false := rfl
  simp [accionLaboralPrescrita, hTipo, hNoInt, plazoPrescripcionLaboralMeses, hMeses, hne]

theorem prescripcion_con_reclamo_tope_12_meses (d : DatosPrescripcionLaboral)
    (hTipo : d.pretension = .accionContratoTerminado)
    (hNoInt : d.interrumpidaJudicialmente = false)
    (hRecl : d.reclamoAdministrativoValido = true)
    (hMeses : d.mesesTranscurridos > 12) :
    accionLaboralPrescrita d = true := by
  have hne : (TipoPretensionLaboral.accionContratoTerminado != .derechoGeneralCT) = true := rfl
  simp [accionLaboralPrescrita, hTipo, hNoInt, hRecl, hMeses, hne]

/-! ## Nivel B: Cobertura Integral del Código del Trabajo (Arts. 1, 3, 7, 13, 35 ter, 42, 67, 159-163, 172, 485) -/

/-- Art. 1° CT: Ámbito de aplicación (excluye funcionarios públicos/municipales salvo vacío estatutario). -/
structure DatosAmbitoCT where
  esSectorPrivado : Bool
  tieneEstatutoEspecial : Bool := false
  materiaReguladaEnEstatuto : Bool := false
  deriving Repr, DecidableEq, BEq

def aplicaCodigoTrabajoArt1 (d : DatosAmbitoCT) : Bool :=
  d.esSectorPrivado || (!d.tieneEstatutoEspecial) || (!d.materiaReguladaEnEstatuto)

def refCT_Art1 : ReferenciaBCN := refCT "1" (some "2-3")

theorem art1_supletorio_en_vacio_estatutario (d : DatosAmbitoCT)
    (hVacio : d.materiaReguladaEnEstatuto = false) :
    aplicaCodigoTrabajoArt1 d = true := by
  simp [aplicaCodigoTrabajoArt1, hVacio]

/-- Art. 3° CT: Definición legal de empleador, trabajador, independiente y empresa. -/
inductive RolSujetoLaboralArt3 where
  | empleador
  | trabajadorDependiente
  | trabajadorIndependiente
  | empresaUnidadEconomica
  deriving Repr, DecidableEq, BEq

def esRelacionSubordinadaArt3 : RolSujetoLaboralArt3 → Bool
  | .empleador             => true
  | .trabajadorDependiente => true
  | _                      => false

def refCT_Art3 : ReferenciaBCN := refCT "3"

/-- Art. 7° CT: Elementos esenciales del contrato individual de trabajo. -/
structure ElementosContratoArt7 where
  serviciosPersonales : Bool
  subordinacionYDependencia : Bool
  remuneracionDeterminada : Bool
  deriving Repr, DecidableEq, BEq

def configuraContratoTrabajoArt7 (e : ElementosContratoArt7) : Bool :=
  e.serviciosPersonales && e.subordinacionYDependencia && e.remuneracionDeterminada

def refCT_Art7 : ReferenciaBCN := refCT "7"

theorem art7_requiere_subordinacion (e : ElementosContratoArt7)
    (hNoSub : e.subordinacionYDependencia = false) :
    configuraContratoTrabajoArt7 e = false := by
  simp [configuraContratoTrabajoArt7, hNoSub]

/-- Art. 13° CT: Capacidad laboral de menores (edad mínima 15 años, autorización y escolaridad). -/
structure DatosCapacidadLaboralArt13 where
  edad : Nat
  autorizacionExpresa : Bool := false
  cumpleEscolaridad : Bool := false
  esTrabajoLigeroSinRiesgo : Bool := false
  deriving Repr, DecidableEq, BEq

def puedeTrabajarMenorArt13 (d : DatosCapacidadLaboralArt13) : Bool :=
  if d.edad >= 18 then true
  else if d.edad >= 15 then
    d.autorizacionExpresa && d.cumpleEscolaridad && d.esTrabajoLigeroSinRiesgo
  else false

def refCT_Art13 : ReferenciaBCN := refCT "13" (some "1-2")

theorem art13_menor_15_prohibido (d : DatosCapacidadLaboralArt13) (h : d.edad < 15) :
    puedeTrabajarMenorArt13 d = false := by
  have h1 : ¬ (d.edad ≥ 18) := by omega
  have h2 : ¬ (d.edad ≥ 15) := by omega
  simp [puedeTrabajarMenorArt13, h1, h2]

/-- Art. 35 ter CT: Feriado adicional de 17 de septiembre o 2 de enero según día de la semana. -/
def activaFeriado17SeptArt35ter (diaSemana18Sept : Fecha.DiaSemana) : Bool :=
  diaSemana18Sept == .martes || diaSemana18Sept == .miercoles

def activaFeriado2EneroArt35ter (diaSemana1Enero : Fecha.DiaSemana) : Bool :=
  diaSemana1Enero == .domingo

def refCT_Art35ter : ReferenciaBCN := refCT "35 ter"

theorem art35ter_18sept_martes_activa_17sept :
    activaFeriado17SeptArt35ter .martes = true := rfl

/-- Art. 42 CT: Categorías legales que constituyen remuneración. -/
inductive TipoRemuneracionArt42 where
  | sueldo        -- Letra a): estipendio obligatorio fijo en dinero por período igual
  | sobresueldo   -- Letra b): remuneración de horas extraordinarias
  | comision      -- Letra c): porcentaje sobre precio de ventas/compras
  | participacion -- Letra d): proporción en utilidades de un negocio determinado
  | gratificacion -- Letra e): parte de utilidades con que el empleador beneficia al sueldo
  deriving Repr, DecidableEq, BEq

def esFijoYPeriodicoArt42a : TipoRemuneracionArt42 → Bool
  | .sueldo => true
  | _       => false

def refCT_Art42 : ReferenciaBCN := refCT "42"

/-- Art. 67 CT: Feriado anual (15 días hábiles remunerados tras > 1 año de servicio). -/
def diasFeriadoAnualBasicoArt67 : Nat := 15
def minimoDiasContinuosFeriadoArt70 : Nat := 10

def tieneDerechoFeriadoAnualArt67 (aniosServicio : Nat) : Bool :=
  aniosServicio >= 1

def diasFeriadoCorrespondientesArt67 (aniosServicio : Nat) : Nat :=
  if tieneDerechoFeriadoAnualArt67 aniosServicio then diasFeriadoAnualBasicoArt67 else 0

def refCT_Art67 : ReferenciaBCN := refCT "67" (some "1")

theorem art67_minimo_15_dias_habiles (a : Nat) (h : a ≥ 1) :
    diasFeriadoCorrespondientesArt67 a = 15 := by
  simp [diasFeriadoCorrespondientesArt67, tieneDerechoFeriadoAnualArt67, h, diasFeriadoAnualBasicoArt67]

/-- Art. 159 CT: Causales objetivas de terminación del contrato de trabajo (N° 1 a 6). -/
inductive CausalArt159 where
  | mutuoAcuerdo        -- N° 1
  | renunciaTrabajador  -- N° 2 (aviso con 30 días de anticipación)
  | muerteTrabajador    -- N° 3
  | vencimientoPlazo    -- N° 4
  | conclusionObraFaena -- N° 5
  | casoFortuito        -- N° 6
  deriving Repr, DecidableEq, BEq

def devengaIndemnizacionAniosArt159 : CausalArt159 → Bool
  | _ => false

def plazoCartaArt159DiasHabiles : CausalArt159 → Option Nat
  | .vencimientoPlazo    => some 3
  | .conclusionObraFaena => some 3
  | .casoFortuito        => some 6
  | _                    => none

def refCT_Art159 : ReferenciaBCN := refCT "159"

/-- Art. 160 CT: Causales subjetivas imputables al trabajador (caducidad sin indemnización). -/
inductive CausalArt160 where
  | conductasIndebidasGraves  -- N° 1 (falta probidad, acoso, vías de hecho, injurias, etc.)
  | negociacionesProhibidas   -- N° 2
  | noConcurrenciaInjustif    -- N° 3 (2 días seguidos, 2 lunes en el mes, o 3 días en el mes)
  | abandonoTrabajo           -- N° 4
  | actosImprudenciaTemeraria -- N° 5
  | perjuicioMaterial         -- N° 6
  | incumplimientoGrave       -- N° 7
  deriving Repr, DecidableEq, BEq

def esCausalCaducidadSinIndemnizacionArt160 (_ : CausalArt160) : Bool := true

def configuraAusenciaArt160N3 (diasSeguidos lunesEnMes diasTotalesMes : Nat) : Bool :=
  diasSeguidos >= 2 || lunesEnMes >= 2 || diasTotalesMes >= 3

def refCT_Art160 : ReferenciaBCN := refCT "160"

theorem art160_no_devenga_indemnizacion (c : CausalArt160) :
    esCausalCaducidadSinIndemnizacionArt160 c = true := rfl

/-- Art. 161 CT: Necesidades de la empresa (inc. 1°) y desahucio escrito (inc. 2°). -/
inductive CausalArt161 where
  | necesidadesEmpresa -- Inc. 1°: racionalización, modernización, bajas de productividad
  | desahucioEscrito   -- Inc. 2°: gerentes, apoderados, cargos de exclusiva confianza
  deriving Repr, DecidableEq, BEq

def avisoPrevioDiasArt161 : Nat := 30
def refCT_Art161 : ReferenciaBCN := refCT "161"

/-- Art. 162 CT: Formalidades de carta de despido y nulidad por cotizaciones impagas (Ley Bustos). -/
structure DatosConvalidacionArt162 where
  cotizacionesPrevisionalesAlDia : Bool
  cartaEnviadaEnPlazo : Bool
  deriving Repr, DecidableEq, BEq

def despidoNuloPorLeyBustosArt162 (d : DatosConvalidacionArt162) : Bool :=
  !d.cotizacionesPrevisionalesAlDia

def refCT_Art162 : ReferenciaBCN := refCT "162" (some "5-7")

theorem art162_cotizaciones_impagas_anula_despido (d : DatosConvalidacionArt162)
    (hImp : d.cotizacionesPrevisionalesAlDia = false) :
    despidoNuloPorLeyBustosArt162 d = true := by
  simp [despidoNuloPorLeyBustosArt162, hImp]

/-- Art. 163 y 172 CT: Topes legales de indemnización por años de servicio (330 días / 11 años y 90 UF). -/
def topeDiasIndemnizacionArt163 : Nat := 330
def topeRemuneracionMensualUFArt172 : Nat := 90
def refCT_Art163 : ReferenciaBCN := refCT "163" (some "2")
def refCT_Art172 : ReferenciaBCN := refCT "172" (some "3")

theorem art163_tope_330_dias_equivale_11_meses :
    topeDiasIndemnizacionArt163 / 30 = 11 := rfl

/-- Arts. 485, 486 y 489 CT: Procedimiento de tutela de derechos fundamentales. -/
def plazoTutelaLaboralDiasHabilesArt486 : Nat := 60
def topeTutelaConInspeccionDiasHabiles : Nat := 90
def indemnizacionTutelaMinMesesArt489 : Nat := 6
def indemnizacionTutelaMaxMesesArt489 : Nat := 11

def indemnizacionTutelaValidaArt489 (meses : Nat) : Bool :=
  indemnizacionTutelaMinMesesArt489 <= meses && meses <= indemnizacionTutelaMaxMesesArt489

def refCT_Art485 : ReferenciaBCN := refCT "485"
def refCT_Art489 : ReferenciaBCN := refCT "489" (some "3")

theorem art489_rango_indemnizacion_tutela (m : Nat) (h1 : 6 ≤ m) (h2 : m ≤ 11) :
    indemnizacionTutelaValidaArt489 m = true := by
  simp [indemnizacionTutelaValidaArt489, indemnizacionTutelaMinMesesArt489, indemnizacionTutelaMaxMesesArt489, h1, h2]

/-- Catálogo estructurado de disposiciones Nivel B del Código del Trabajo. -/
def catalogoDisposicionesCT : List ReferenciaBCN :=
  [ refCT_Art1, refCT_Art3, refCT_Art7, refCT_Art13, refCT "22" (some "1")
  , refCT_Art35ter, refCT_Art42, refCT_Art67, refCT_Art159, refCT_Art160
  , refCT_Art161, refCT_Art162, refCT_Art163, refCT "168" (some "1")
  , refCT_Art172, refCT_Art485, refCT_Art489, refCT "510"
  ]

end LeyChilena.Codigos.CodigoTrabajo

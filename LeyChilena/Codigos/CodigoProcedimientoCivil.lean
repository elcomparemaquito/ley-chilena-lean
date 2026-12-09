/-
  Codigos/CodigoProcedimientoCivil.lean
  Formalización de disposiciones centrales del Código de Procedimiento Civil de Chile
  (Ley N° 1.552; idNorma BCN: 22740; fuente: BCN XML):
  - Art. 64: Fatalidad de los plazos legales del CPC (excepción: actuaciones del tribunal).
  - Art. 66: Cómputo de plazos de días (suspensión durante feriados; sábados hábiles).
  - Art. 152: Abandono del procedimiento (6 meses de inactividad de todas las partes).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Codigos.CodigoCivil

namespace LeyChilena.Codigos.CodigoProcedimientoCivil

open LeyChilena.Kernel
open LeyChilena.Codigos.CodigoCivil

/-- Referencia oficial al Código de Procedimiento Civil en BCN. -/
def refCPC (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 22740
    nombreNorma := "Código de Procedimiento Civil (Ley 1.552)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 1902, mes := 8, dia := 30 } }

-- ============================================================================
-- Art. 64: Fatalidad de los plazos del Código de Procedimiento Civil
-- ============================================================================

/-- Destinatario del plazo procesal en el CPC (Art. 64). -/
inductive DestinatarioPlazoCPC where
  | parte
  | tribunal
  deriving Repr, DecidableEq, BEq

/-- Excepción del Art. 64 CPC: actuaciones propias del tribunal no son fatales. -/
def excActuacionPropiaTribunal : Excepcion DestinatarioPlazoCPC :=
  { descripcion := "Salvo aquellos establecidos para la realización de actuaciones propias del tribunal"
    referencia := refCPC "64" (some "1")
    aplica := fun dest => dest == .tribunal }

/--
  Art. 64 inc. 1° CPC:
  "Los plazos que señala este Código son fatales cualquiera sea la forma en que se exprese,
  salvo aquéllos establecidos para la realización de actuaciones propias del tribunal."
-/
def reglaFatalidadPlazoCPC : ReglaDerrotable DestinatarioPlazoCPC Bool :=
  { referencia := refCPC "64" (some "1")
    condicionBase := fun _ => true
    excepciones := [excActuacionPropiaTribunal]
    consecuencia := fun _ => true }

/-- Determinación directa de fatalidad conforme al Art. 64 CPC. -/
def esPlazoFatalCPC (dest : DestinatarioPlazoCPC) : Bool :=
  match reglaFatalidadPlazoCPC.evaluar dest with
  | some b => b
  | none => false

/-- Art. 64 CPC: Todo plazo señalado para las partes es fatal. -/
theorem plazo_parte_es_fatal :
    reglaFatalidadPlazoCPC.evaluar .parte = some true := by
  decide

/-- Art. 64 CPC: La regla de fatalidad se derrota respecto de actuaciones propias del tribunal. -/
theorem plazo_tribunal_derrotado_no_fatal :
    reglaFatalidadPlazoCPC.evaluar .tribunal = none := by
  decide

/-- Art. 64 CPC: `esPlazoFatalCPC` es verdadero para las partes y falso para el tribunal. -/
theorem fatalidad_cpc_por_destinatario :
    esPlazoFatalCPC .parte = true ∧ esPlazoFatalCPC .tribunal = false := by
  decide

-- ============================================================================
-- Art. 66: Días hábiles judiciales (excluye domingos y feriados; sábado hábil)
-- ============================================================================

/--
  Cómputo de día hábil bajo el Art. 66 CPC:
  A diferencia de la Ley N° 19.880 (Art. 25) y del Código Tributario (Art. 10),
  el día sábado NO es feriado ni inhábil en el procedimiento civil ordinario;
  solo se suspenden los términos de días durante los feriados (incluidos domingos).
-/
def esDiaHabilCPC (dia : Fecha.DiaSemana) (esFeriado : Bool) : Bool :=
  !esFeriado && (dia != .domingo)

/-- En el CPC (Art. 66), el día sábado no feriado es hábil. -/
theorem sabado_no_feriado_es_habil_cpc :
    esDiaHabilCPC .sabado false = true := by
  decide

/-- En el CPC (Art. 66), el día domingo siempre es inhábil. -/
theorem domingo_es_inhabil_cpc :
    esDiaHabilCPC .domingo false = false := by
  decide

/-- En el CPC (Art. 66), todo día feriado es inhábil. -/
theorem feriado_es_inhabil_cpc (dia : Fecha.DiaSemana) :
    esDiaHabilCPC dia true = false := by
  simp [esDiaHabilCPC]

/-- Contexto específico para evaluar la suspensión de feriados del Art. 66 CPC. -/
structure ContextoPlazoDiasCPC where
  habilitacionEspecialTribunal : Bool := false
  deriving Repr, DecidableEq, BEq

/-- Excepción del Art. 66 CPC: habilitación expresa del tribunal por motivos justificados. -/
def excHabilitacionTribunalCPC : Excepcion ContextoPlazoDiasCPC :=
  { descripcion := "Salvo que el tribunal, por motivos justificados, haya dispuesto expresamente lo contrario"
    referencia := refCPC "66" (some "1")
    aplica := fun ctx => ctx.habilitacionEspecialTribunal }

/--
  Art. 66 inc. 1° CPC (con excepción):
  "Los términos de días que establece el presente Código, se entenderán suspendidos
  durante los feriados, salvo que el tribunal, por motivos justificados, haya dispuesto
  expresamente lo contrario."
-/
def reglaPlazoDiasCPC : ReglaDerrotable ContextoPlazoDiasCPC TipoDias :=
  { referencia := refCPC "66" (some "1")
    condicionBase := fun _ => true
    excepciones := [excHabilitacionTribunalCPC]
    consecuencia := fun _ => .habilesJudiciales }

/-- Regla de cómputo judicial del CPC sobre `AmbitoPlazo` para comparación sistemática. -/
def reglaPlazoJudicial : ReglaDerrotable AmbitoPlazo TipoDias :=
  { referencia := refCPC "66" (some "1")
    condicionBase := fun ambito => ambito == .judicial
    excepciones := []
    consecuencia := fun _ => .habilesJudiciales }

/-- Art. 66 CPC: Sin habilitación especial, el plazo de días es de días hábiles judiciales. -/
theorem plazo_cpc_sin_habilitacion :
    reglaPlazoDiasCPC.evaluar { habilitacionEspecialTribunal := false } = some .habilesJudiciales := by
  decide

/-- Art. 66 CPC: La regla general de suspensión en feriados se derrota si el tribunal habilita días. -/
theorem plazo_cpc_con_habilitacion_derrotado :
    reglaPlazoDiasCPC.evaluar { habilitacionEspecialTribunal := true } = none := by
  decide

/-- El Art. 66 CPC colisiona con la regla supletoria de días corridos del Art. 50 CC en ámbito judicial. -/
theorem regla_cpc_colisiona_con_civil_en_judicial :
    hayColision reglaPlazoCivil reglaPlazoJudicial .judicial = true := by
  decide

-- ============================================================================
-- Art. 152: Abandono del procedimiento (6 meses de inactividad)
-- ============================================================================

/-- Plazo legal de inactividad para el abandono del procedimiento (Art. 152 CPC). -/
def plazoAbandonoProcedimientoMeses : Nat := 6

/-- Antecedentes procesales para evaluar el abandono del procedimiento (Art. 152 CPC). -/
structure EstadoProcesoCPC where
  mesesInactividadTodasPartes : Nat
  desdeUltimaGestionUtil : Bool := true
  sentenciaEjecutoriada : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 152 CPC:
  "El procedimiento se entiende abandonado cuando todas las partes que figuran en el juicio
  han cesado en su prosecución durante seis meses, contados desde la fecha de la última
  resolución recaída en alguna gestión útil para dar curso progresivo a los autos."
-/
def procedeAbandonoProcedimiento (e : EstadoProcesoCPC) : Bool :=
  e.desdeUltimaGestionUtil &&
  (e.mesesInactividadTodasPartes >= plazoAbandonoProcedimientoMeses) &&
  !e.sentenciaEjecutoriada

/-- Regla derrotable del Art. 152 CPC sobre procedencia del abandono del procedimiento. -/
def reglaAbandonoProcedimiento : ReglaDerrotable EstadoProcesoCPC Bool :=
  { referencia := refCPC "152"
    condicionBase := fun e => e.desdeUltimaGestionUtil && !e.sentenciaEjecutoriada
    excepciones := []
    consecuencia := fun e => e.mesesInactividadTodasPartes >= plazoAbandonoProcedimientoMeses }

/-- Art. 152 CPC: Con 6 o más meses de inactividad desde gestión útil (sin sentencia ejecutoriada), procede abandono. -/
theorem abandono_a_los_seis_meses (e : EstadoProcesoCPC)
    (hUtil : e.desdeUltimaGestionUtil = true)
    (hNoEjec : e.sentenciaEjecutoriada = false)
    (hMeses : e.mesesInactividadTodasPartes ≥ 6) :
    procedeAbandonoProcedimiento e = true := by
  simp [procedeAbandonoProcedimiento, plazoAbandonoProcedimientoMeses, hUtil, hNoEjec, hMeses]

/-- Art. 152 CPC: Con menos de 6 meses de inactividad, no procede el abandono del procedimiento. -/
theorem sin_abandono_antes_de_seis_meses (e : EstadoProcesoCPC)
    (hMeses : e.mesesInactividadTodasPartes < 6) :
    procedeAbandonoProcedimiento e = false := by
  have hNot : ¬ (e.mesesInactividadTodasPartes ≥ 6) := by omega
  simp [procedeAbandonoProcedimiento, plazoAbandonoProcedimientoMeses, hNot]

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Adicionales del CPC
-- ============================================================================

/-- Art. 6° y 7° CPC / Ley 18.120: Comparecencia con patrocinio de abogado y mandato judicial. -/
def refArt6CPC : ReferenciaBCN := refCPC "6"

structure ComparecenciaCPC where
  tienePatrocinioAbogado : Bool
  tieneMandatoJudicialValido : Bool
  excepcionLegalComparecenciaPersonal : Bool := false
  deriving Repr, DecidableEq, BEq

def esValidaComparecenciaCPC (c : ComparecenciaCPC) : Bool :=
  c.excepcionLegalComparecenciaPersonal || (c.tienePatrocinioAbogado && c.tieneMandatoJudicialValido)

/-- Art. 40° CPC: Notificación personal obligatoria en la primera gestión judicial. -/
def refArt40CPC : ReferenciaBCN := refCPC "40"

def requiereNotificacionPersonalArt40 (esPrimeraGestionJudicial : Bool) : Bool :=
  esPrimeraGestionJudicial

/-- Art. 48° CPC: Resoluciones que deben notificarse por cédula. -/
def refArt48CPC : ReferenciaBCN := refCPC "48"

inductive TipoResolucionNotificacion where
  | sentenciaDefinitivaPrimeraInstancia
  | autoDePrueba
  | comparecenciaPersonalPartes
  | decretoMeroTramite
  deriving Repr, DecidableEq, BEq

def requiereNotificacionPorCedulaArt48 : TipoResolucionNotificacion → Bool
  | .decretoMeroTramite => false
  | _ => true

/-- Art. 158° CPC: Clasificación legal de las resoluciones judiciales. -/
def refArt158CPC : ReferenciaBCN := refCPC "158"

inductive ResolucionJudicialArt158 where
  | sentenciaDefinitiva
  | sentenciaInterlocutoria
  | auto
  | decretoProvidenciaOProveido
  deriving Repr, DecidableEq, BEq

def produceCosaJuzgadaFormalYMaterial : ResolucionJudicialArt158 → Bool
  | .sentenciaDefinitiva => true
  | .sentenciaInterlocutoria => true
  | .auto => false
  | .decretoProvidenciaOProveido => false

/-- Art. 170° CPC: Requisitos estructurales de la sentencia definitiva. -/
def refArt170CPC : ReferenciaBCN := refCPC "170"

structure SentenciaDefinitivaArt170 where
  parteExpositiva : Bool
  parteConsiderativaHechoYDerecho : Bool
  parteResolutivaDecisionAsunto : Bool
  deriving Repr, DecidableEq, BEq

def cumpleRequisitosArt170 (s : SentenciaDefinitivaArt170) : Bool :=
  s.parteExpositiva && s.parteConsiderativaHechoYDerecho && s.parteResolutivaDecisionAsunto

/-- Art. 174° CPC: Firmeza o ejecutoriedad de una resolución judicial. -/
def refArt174CPC : ReferenciaBCN := refCPC "174"

structure EstadoEjecutoriedadArt174 where
  procedenRecursos : Bool
  recursosAgotadosODesistidos : Bool
  plazosVencidosSinInterponer : Bool
  deriving Repr, DecidableEq, BEq

def estaEjecutoriadaArt174 (e : EstadoEjecutoriedadArt174) : Bool :=
  !e.procedenRecursos || e.recursosAgotadosODesistidos || e.plazosVencidosSinInterponer

/-- Art. 182° CPC: Desasimiento del tribunal respecto de sentencias definitivas e interlocutorias notificadas. -/
def refArt182CPC : ReferenciaBCN := refCPC "182"

def operaDesasimientoArt182 (res : ResolucionJudicialArt158) (notificadaAAlgunaParte : Bool) : Bool :=
  notificadaAAlgunaParte &&
  (res == .sentenciaDefinitiva || res == .sentenciaInterlocutoria)

theorem art182_decreto_no_produce_desasimiento (notificada : Bool) :
    operaDesasimientoArt182 .decretoProvidenciaOProveido notificada = false := by
  cases notificada <;> rfl

/-- Art. 189° CPC: Plazo del recurso de apelación (5 días hábiles regla general; 10 días para sentencias definitivas). -/
def refArt189CPC : ReferenciaBCN := refCPC "189"

def plazoApelacionDiasArt189 (esSentenciaDefinitiva : Bool) : Nat :=
  if esSentenciaDefinitiva then 10 else 5

def esOportunaApelacionArt189 (diasHabiles : Nat) (esSentenciaDefinitiva : Bool) : Bool :=
  diasHabiles <= plazoApelacionDiasArt189 esSentenciaDefinitiva

theorem art189_apelacion_definitiva_dia_10_oportuna :
    esOportunaApelacionArt189 10 true = true := by
  rfl

/-- Art. 254° CPC: Requisitos de la demanda en juicio ordinario. -/
def refArt254CPC : ReferenciaBCN := refCPC "254"

structure DemandaOrdinariaArt254 where
  designacionTribunal : Bool
  identificacionDemandanteYDemandado : Bool
  exposicionClaraHechosYFundamentosDerecho : Bool
  peticionesConcretasSometidasAlTribunal : Bool
  deriving Repr, DecidableEq, BEq

def cumpleRequisitosDemandaArt254 (d : DemandaOrdinariaArt254) : Bool :=
  d.designacionTribunal && d.identificacionDemandanteYDemandado &&
  d.exposicionClaraHechosYFundamentosDerecho && d.peticionesConcretasSometidasAlTribunal

/-- Art. 258° CPC (Ley 21.394): Término de emplazamiento en juicio ordinario (18 días en comuna asiento del tribunal). -/
def refArt258CPC : ReferenciaBCN := refCPC "258"

def terminoEmplazamientoBaseDias : Nat := 18

/-- Art. 770° CPC: Plazo del recurso de casación (15 días hábiles judiciales desde notificación de la sentencia). -/
def refArt770CPC : ReferenciaBCN := refCPC "770"

def plazoCasacionDiasArt770 : Nat := 15

def esOportunaCasacionArt770 (diasHabilesDesdeNotificacion : Nat) : Bool :=
  diasHabilesDesdeNotificacion <= plazoCasacionDiasArt770

theorem art770_casacion_dia_16_extemporanea :
    esOportunaCasacionArt770 16 = false := by
  rfl

end LeyChilena.Codigos.CodigoProcedimientoCivil

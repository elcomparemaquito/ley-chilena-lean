/-
  Leyes/Ley19880.lean
  Formalización de la Ley N° 19.880 sobre Bases de los Procedimientos Administrativos
  que rigen los actos de los Órganos de la Administración del Estado
  (idNorma BCN: 210676; promulgada el 22-may-2003, publicada el 29-may-2003).
  Incluye:
  - Art. 25°: Cómputo de plazos en días hábiles administrativos (excluye sábados, domingos y festivos).
  - Art. 53°: Invalidación de actos administrativos contrarios a derecho (plazo de 1 año, Ley N° 21.850).
  - Arts. 64° y 65°: Silencio administrativo positivo y negativo.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Codigos.CodigoCivil

namespace LeyChilena.Leyes.Ley19880

open LeyChilena.Kernel
open LeyChilena.Codigos.CodigoCivil

/-- Referencia oficial a la Ley N° 19.880 en BCN. -/
def refLey19880 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 210676
    nombreNorma := "Ley N° 19.880 (Bases de los Procedimientos Administrativos)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2003, mes := 5, dia := 29 } }

/--
  Art. 25 inc. 1° Ley N° 19.880:
  "Los plazos de días establecidos en esta ley son de días hábiles, entendiéndose
  que son inhábiles los días sábados, los domingos y los festivos."
-/
def reglaPlazoAdministrativo : ReglaDerrotable AmbitoPlazo TipoDias :=
  { referencia := refLey19880 "25" (some "1")
    condicionBase := fun ambito => ambito == .administrativo
    excepciones := []
    consecuencia := fun _ => .habilesAdmin }

/--
  Art. 53° inc. 1° Ley N° 19.880 (reformado por Art. 4 Ley N° 21.850, DO 17-oct-2026):
  La autoridad administrativa podrá invalidar los actos contrarios a derecho,
  previa audiencia del interesado, siempre que lo haga dentro de un año
  contado desde la notificación o publicación del acto.
-/
structure SolicitudInvalidacionArt53 where
  actoContrarioADerecho : Bool
  audienciaPreviaInteresado : Bool
  anosDesdeNotificacion : Nat
  deriving Repr, DecidableEq, BEq

def puedeInvalidarArt53 (s : SolicitudInvalidacionArt53) : Bool :=
  s.actoContrarioADerecho && s.audienciaPreviaInteresado && s.anosDesdeNotificacion <= 1

/--
  Arts. 64° y 65° Ley N° 19.880: Silencio administrativo.
  - Positivo (Art. 64°): si vence el plazo sin resolución, el interesado denuncia
    el incumplimiento y transcurren 5 días hábiles sin pronunciamiento, se entiende
    aceptada la solicitud, *salvo* causales de silencio negativo del Art. 65°.
  - Negativo (Art. 65°): cuando la solicitud afecte el patrimonio fiscal, se trate
    de derecho de petición, impugnaciones/recursos o facultades de oficio.
-/
inductive TipoSilencioAdmin where
  | sinSilencio
  | positivo
  | negativo
  deriving Repr, DecidableEq, BEq

structure EstadoSilencioAdmin where
  plazoVencidoSinResolucion : Bool
  denunciaIncumplimientoRealizada : Bool
  diasHabilesTrasDenuncia : Nat
  afectaPatrimonioFiscal : Bool := false
  esRecursoOPeticionArt65 : Bool := false
  deriving Repr, DecidableEq, BEq

def evaluarSilencioAdmin (e : EstadoSilencioAdmin) : TipoSilencioAdmin :=
  if !e.plazoVencidoSinResolucion then .sinSilencio
  else if e.afectaPatrimonioFiscal || e.esRecursoOPeticionArt65 then .negativo
  else if e.denunciaIncumplimientoRealizada && e.diasHabilesTrasDenuncia >= 5 then .positivo
  else .sinSilencio

/-- Art. 53° Ley 19.880 (Ley N° 21.850): Pasado 1 año desde la notificación, la invalidación administrativa caduca. -/
theorem art53_caduca_despues_de_1_ano (s : SolicitudInvalidacionArt53)
    (h : s.anosDesdeNotificacion > 1) :
    puedeInvalidarArt53 s = false := by
  have hNotLe : ¬ (s.anosDesdeNotificacion <= 1) := Nat.not_le.mpr h
  simp [puedeInvalidarArt53, hNotLe]

/-- Art. 65° Ley 19.880: Si la solicitud afecta el patrimonio fiscal, el silencio es negativo. -/
theorem art65_silencio_negativo_patrimonio_fiscal (e : EstadoSilencioAdmin)
    (hVenc : e.plazoVencidoSinResolucion = true)
    (hFisc : e.afectaPatrimonioFiscal = true) :
    evaluarSilencioAdmin e = .negativo := by
  simp [evaluarSilencioAdmin, hVenc, hFisc]

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Adicionales Ley N° 19.880 (Arts. 1 a 65)
-- ============================================================================

/-- Art. 1° Ley N° 19.880: Aplicación supletoria cuando otra ley establece procedimiento especial. -/
def refArt1_19880 : ReferenciaBCN := refLey19880 "1"

def aplicaSupletoriamenteLey19880 (tieneProcedimientoEspecial vacioNormativo : Bool) : Bool :=
  !tieneProcedimientoEspecial || vacioNormativo

theorem art1_supletoriedad_ante_vacio (esp : Bool) :
    aplicaSupletoriamenteLey19880 esp true = true := by
  simp [aplicaSupletoriamenteLey19880]

/-- Art. 3° Ley N° 19.880: Concepto de acto administrativo (decisión formal de órgano administrativo). -/
def refArt3_19880 : ReferenciaBCN := refLey19880 "3"

structure ActoAdministrativoArt3 where
  emitidoPorOrganoAdmin : Bool
  declaracionFormal : Bool
  enEjercicioPotestadPublica : Bool
  deriving Repr, DecidableEq, BEq

def esActoAdministrativoArt3 (a : ActoAdministrativoArt3) : Bool :=
  a.emitidoPorOrganoAdmin && a.declaracionFormal && a.enEjercicioPotestadPublica

/-- Art. 7° Ley N° 19.880: Principio de celeridad (impulso de oficio en todos sus trámites). -/
def refArt7_19880 : ReferenciaBCN := refLey19880 "7"

def requiereImpulsoDeOficioArt7 : Bool := true

/-- Art. 11° inc. 2° Ley N° 19.880: Deber de fundamentación de los actos que afecten derechos o resuelvan recursos. -/
def refArt11_19880 : ReferenciaBCN := refLey19880 "11" (some "2")

structure FundamentacionActoArt11 where
  afectaDerechosParticulares : Bool
  resuelveRecurso : Bool
  expresaHechosYFundamentosDerecho : Bool
  deriving Repr, DecidableEq, BEq

def cumpleFundamentacionArt11 (f : FundamentacionActoArt11) : Bool :=
  if f.afectaDerechosParticulares || f.resuelveRecurso then
    f.expresaHechosYFundamentosDerecho
  else
    true

theorem art11_acto_gravamen_sin_fundamentacion_invalido (r : Bool) :
    cumpleFundamentacionArt11
      { afectaDerechosParticulares := true, resuelveRecurso := r, expresaHechosYFundamentosDerecho := false } = false := by
  simp [cumpleFundamentacionArt11]

/-- Art. 13° inc. 2° Ley N° 19.880: Principio de no formalización y trascendencia del vicio. -/
def refArt13_19880 : ReferenciaBCN := refLey19880 "13" (some "2")

structure VicioProcedimentalArt13 where
  recaeEnRequisitoEsencial : Bool
  generaPerjuicioAlInteresado : Bool
  deriving Repr, DecidableEq, BEq

/-- El vicio de procedimiento solo afecta la validez del acto si es esencial y causa perjuicio. -/
def vicioAfectaValidezArt13 (v : VicioProcedimentalArt13) : Bool :=
  v.recaeEnRequisitoEsencial && v.generaPerjuicioAlInteresado

theorem art13_vicio_no_esencial_no_invalida (p : Bool) :
    vicioAfectaValidezArt13 { recaeEnRequisitoEsencial := false, generaPerjuicioAlInteresado := p } = false := by
  simp [vicioAfectaValidezArt13]

/-- Art. 15° Ley N° 19.880: Principio de impugnabilidad de los actos administrativos. -/
def refArt15_19880 : ReferenciaBCN := refLey19880 "15"

inductive NaturalezaActoTramite where
  | terminal
  | tramiteImposibilitaContinuar
  | tramiteProduceIndefension
  | tramiteOrdinario
  deriving Repr, DecidableEq, BEq

def esImpugnableArt15 : NaturalezaActoTramite → Bool
  | .terminal => true
  | .tramiteImposibilitaContinuar => true
  | .tramiteProduceIndefension => true
  | .tramiteOrdinario => false

theorem art15_acto_tramite_ordinario_no_impugnable :
    esImpugnableArt15 .tramiteOrdinario = false := by
  rfl

/-- Art. 17° letra d) Ley N° 19.880: Exención de acompañar documentos que ya se encuentren en poder de la Administración. -/
def refArt17_19880 : ReferenciaBCN := refLey19880 "17" (some "d")

def puedeExigirDocumentoYaEnPoderAdmin (enPoderDeLaAdmin : Bool) : Bool :=
  !enPoderDeLaAdmin

/-- Art. 24° Ley N° 19.880: Plazos internos de tramitación (en días hábiles administrativos). -/
def refArt24_19880 : ReferenciaBCN := refLey19880 "24"

inductive ActuacionInternaArt24 where
  | ingresoSolicitudAOficinaCorrespondiente -- 24 horas (1 día)
  | providenciaDeMeroTramite                -- 48 horas (2 días)
  | informesOActuaciones                   -- 10 días
  | decisionDefinitiva                     -- 20 días
  deriving Repr, DecidableEq, BEq

def plazoDiasArt24 : ActuacionInternaArt24 → Nat
  | .ingresoSolicitudAOficinaCorrespondiente => 1
  | .providenciaDeMeroTramite => 2
  | .informesOActuaciones => 10
  | .decisionDefinitiva => 20

/-- Art. 26° Ley N° 19.880: Ampliación de plazos hasta por la mitad, solicitada antes del vencimiento. -/
def refArt26_19880 : ReferenciaBCN := refLey19880 "26"

def plazoMaximoAmpliadoArt26 (plazoOriginal : Nat) (solicitadoAntesVencimiento : Bool) : Nat :=
  if solicitadoAntesVencimiento then plazoOriginal + plazoOriginal / 2
  else plazoOriginal

theorem art26_ampliacion_maxima_mitad :
    plazoMaximoAmpliadoArt26 20 true = 30 := by
  rfl

/-- Art. 27° Ley N° 19.880: Duración máxima del procedimiento administrativo (6 meses salvo caso fortuito o fuerza mayor). -/
def refArt27_19880 : ReferenciaBCN := refLey19880 "27"

def excedePlazoMaximoArt27 (mesesTranscurridos : Nat) (casoFortuitoOFuerzaMayor : Bool) : Bool :=
  !casoFortuitoOFuerzaMayor && mesesTranscurridos > 6

theorem art27_excede_6_meses_sin_fuerza_mayor :
    excedePlazoMaximoArt27 7 false = true := by
  rfl

/-- Art. 46° inc. 2° Ley N° 19.880: Notificación por carta certificada se entiende practicada al 3° día desde recepción en correos. -/
def refArt46_19880 : ReferenciaBCN := refLey19880 "46" (some "2")

def diasParaEntenderNotificadaCartaCertificada : Nat := 3

def diaNotificacionCartaCertificada (diaRecepcionCorreos : Nat) : Nat :=
  diaRecepcionCorreos + diasParaEntenderNotificadaCartaCertificada

/-- Art. 51° Ley N° 19.880: Ejecutoriedad de los actos administrativos. -/
def refArt51_19880 : ReferenciaBCN := refLey19880 "51"

def esExigibleDeInmediatoArt51 (suspendidoPorAutoridadOJuez : Bool) : Bool :=
  !suspendidoPorAutoridadOJuez

/-- Art. 59° Ley N° 19.880: Recurso de reposición y jerárquico (plazo 5 días hábiles administrativos). -/
def refArt59_19880 : ReferenciaBCN := refLey19880 "59"

def plazoReposicionArt59DiasHabiles : Nat := 5

def esOportunaReposicionArt59 (diasHabilesDesdeNotificacion : Nat) : Bool :=
  diasHabilesDesdeNotificacion <= plazoReposicionArt59DiasHabiles

theorem art59_reposicion_dia_6_extemporanea :
    esOportunaReposicionArt59 6 = false := by
  rfl

/-- Art. 60° Ley N° 19.880: Recurso extraordinario de revisión (plazo 1 año). -/
def refArt60_19880 : ReferenciaBCN := refLey19880 "60"

def plazoRevisionExtraordinariaAnos : Nat := 1

/-- Art. 61° inc. 2° Ley N° 19.880: Límites a la revocación de actos administrativos. -/
def refArt61_19880 : ReferenciaBCN := refLey19880 "61" (some "2")

structure SolicitudRevocacionArt61 where
  actoDeclarativoOCreadorDerechosAdquiridos : Bool
  leyAutorizaExpresamente : Bool
  contrarioAInteresPublico : Bool
  deriving Repr, DecidableEq, BEq

def puedeRevocarArt61 (s : SolicitudRevocacionArt61) : Bool :=
  if s.actoDeclarativoOCreadorDerechosAdquiridos then s.leyAutorizaExpresamente
  else s.contrarioAInteresPublico

theorem art61_no_revoca_derechos_adquiridos_sin_ley (ip : Bool) :
    puedeRevocarArt61
      { actoDeclarativoOCreadorDerechosAdquiridos := true
        leyAutorizaExpresamente := false
        contrarioAInteresPublico := ip } = false := by
  simp [puedeRevocarArt61]

end LeyChilena.Leyes.Ley19880

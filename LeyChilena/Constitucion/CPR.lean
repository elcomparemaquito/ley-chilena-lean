/-
  Constitucion/CPR.lean
  Formalización de preceptos de la Constitución Política de la República de Chile
  (Decreto 100, 2005; idNorma BCN: 242302; fuente: legalize-dev/legalize-cl `CL-242302.md`).
  Incluye:
  - Art. 6°: Supremacía constitucional.
  - Art. 10 y 13: Nacionalidad (con excepciones y contraexcepciones) y Ciudadanía.
  - Art. 19 N° 2: Igualdad ante la ley.
  - Art. 66: Quórums de aprobación legislativa.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Kernel.Calendario

namespace LeyChilena.Constitucion

open LeyChilena.Kernel

/-- Referencia oficial de la Constitución Política de la República en BCN. -/
def refCPR (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 242302
    nombreNorma := "Constitución Política de la República"
    articulo := articulo
    inciso := inciso
    jerarquia := .constitucion }

/--
  Art. 6° inc. 1° CPR: Principio de supremacía constitucional.
  Toda norma de rango inferior debe someterse a la Constitución.
-/
def esConformesACPR (j : JerarquiaNormativa) (contradiceCPR : Bool) : Bool :=
  if j == .constitucion then !contradiceCPR
  else !contradiceCPR

/--
  Art. 19 N° 2 CPR: Igualdad ante la ley.
  "Hombres y mujeres son iguales ante la ley. Ni la ley ni autoridad alguna
  podrán establecer diferencias arbitrarias."
  Modela si una clasificación normativa produce resultados idénticos para
  hombres y mujeres en igualdad de condiciones.
-/
def respetaIgualdadSexo {α : Type} [BEq α] (f : Bool → α) : Bool :=
  f true == f false

/-- Datos relevantes para determinar nacionalidad chilena según Art. 10 CPR. -/
structure DatosNacionalidad where
  nacidoEnChile : Bool := false
  hijosExtranjerosServicioGobierno : Bool := false
  hijosExtranjerosTranseuntes : Bool := false
  optaPorNacionalidad : Bool := false
  hijoPadreOMadreChileno : Bool := false
  ascendienteChilenoPorNacimientoONac : Bool := false
  cartaNacionalizacion : Bool := false
  nacionalizacionPorGracia : Bool := false
  perdidaNacionalidadArt11 : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 10 N° 1 CPR (ius soli con excepción y contraexcepción):
  Son chilenos los nacidos en territorio de Chile, *con excepción* de los hijos
  de extranjeros en servicio de su Gobierno o transeúntes, *todos los que,
  sin embargo, podrán optar* por la nacionalidad chilena.
-/
def esChilenoIusSoli (d : DatosNacionalidad) : Bool :=
  if !d.nacidoEnChile then false
  else if d.hijosExtranjerosServicioGobierno || d.hijosExtranjerosTranseuntes then
    d.optaPorNacionalidad
  else
    true

/--
  Art. 10 CPR (consolidado) menos causales de pérdida del Art. 11 CPR.
-/
def esChileno (d : DatosNacionalidad) : Bool :=
  if d.perdidaNacionalidadArt11 then false
  else
    esChilenoIusSoli d ||
    (d.hijoPadreOMadreChileno && d.ascendienteChilenoPorNacimientoONac) ||
    d.cartaNacionalizacion ||
    d.nacionalizacionPorGracia

/--
  Art. 13 inc. 1° CPR:
  "Son ciudadanos los chilenos que hayan cumplido dieciocho años de edad
  y que no hayan sido condenados a pena aflictiva."
-/
def esCiudadano (d : DatosNacionalidad) (edad : Nat) (condenadoPenaAflictiva : Bool) : Bool :=
  esChileno d && (edad >= 18) && !condenadoPenaAflictiva

theorem art10_n1_excepcion_transeunte_sin_opcion :
    esChilenoIusSoli { nacidoEnChile := true, hijosExtranjerosTranseuntes := true, optaPorNacionalidad := false } = false := by
  rfl

theorem art10_n1_contraexcepcion_con_opcion :
    esChilenoIusSoli { nacidoEnChile := true, hijosExtranjerosTranseuntes := true, optaPorNacionalidad := true } = true := by
  rfl

theorem art13_ciudadano_requiere_18_y_sin_pena_aflictiva
    (d : DatosNacionalidad) (edad : Nat) (hCh : esChileno d = true) (hEdad : edad ≥ 18) :
    esCiudadano d edad false = true := by
  simp [esCiudadano, hCh, hEdad]

/-- Art. 66 CPR. Clasificación de la materia independiente del rango normativo. -/
inductive Materia66 where
  | interpretativa | organica | calificada | ordinaria
  deriving Repr, DecidableEq

inductive QuorumAprobacion where
  | cuatroSeptimos    -- miembros en ejercicio
  | mayoriaAbsoluta   -- miembros en ejercicio
  | mayoriaPresentes  -- regla general, salvo arts. 68 y siguientes
  | noAplica
  deriving Repr, DecidableEq, BEq

/-- BCN 242302, art. 66 incs. 1–3, desde la Ley 21.535 de 27-01-2023. -/
def quorumVigente66 : Materia66 → QuorumAprobacion
  | .interpretativa => .cuatroSeptimos
  | .organica => .mayoriaAbsoluta
  | .calificada => .mayoriaAbsoluta
  | .ordinaria => .mayoriaPresentes

/-- Ventana histórica revisada desde la Ley 21.481. Texto anterior en BCN
    242302, versión 2023-01-17. Fechas previas o inválidas quedan sin evaluar. -/
def quorumEnFecha66 (m : Materia66) (fecha : Fecha) : Option QuorumAprobacion :=
  if !fecha.esValida || fecha.lt ⟨2022, 8, 23⟩ then none
  else if fecha.lt ⟨2023, 1, 27⟩ ∧ m = .organica then some .cuatroSeptimos
  else some (quorumVigente66 m)

/-- Adaptador actual para categorías expresables en el catálogo anterior. -/
def quorumExigido : JerarquiaNormativa → QuorumAprobacion
  | .leyOrganicaConst => quorumVigente66 .organica
  | .leyQuorumCalificado => quorumVigente66 .calificada
  | .leyOrdinaria => quorumVigente66 .ordinaria
  | _ => .noAplica

/-- Umbral por cámara. El denominador corresponde al quórum aplicado.
    No evalúa el quórum para sesionar ni las reglas especiales de insistencia. -/
def alcanzaQuorum (q : QuorumAprobacion) (votos miembros : Nat) : Bool :=
  miembros > 0 && votos ≤ miembros &&
    match q with
    | .cuatroSeptimos => decide (7 * votos ≥ 4 * miembros)
    | .mayoriaAbsoluta | .mayoriaPresentes => decide (2 * votos > miembros)
    | .noAplica => false

theorem quorum_actual_loc_y_calificada :
    quorumExigido .leyOrganicaConst = .mayoriaAbsoluta ∧
    quorumExigido .leyQuorumCalificado = .mayoriaAbsoluta ∧
    quorumVigente66 .interpretativa = .cuatroSeptimos := by decide

theorem reforma_21535 :
    quorumEnFecha66 .organica ⟨2023,1,26⟩ = some .cuatroSeptimos ∧
    quorumEnFecha66 .organica ⟨2023,1,27⟩ = some .mayoriaAbsoluta ∧
    quorumEnFecha66 .interpretativa ⟨2023,1,27⟩ = some .cuatroSeptimos ∧
    quorumEnFecha66 .calificada ⟨2023,1,26⟩ = some .mayoriaAbsoluta ∧
    quorumEnFecha66 .organica ⟨2022,8,22⟩ = none := by decide

theorem umbrales_distintos :
    alcanzaQuorum (quorumVigente66 .organica) 50 100 = false ∧
    alcanzaQuorum (quorumVigente66 .organica) 51 100 = true ∧
    alcanzaQuorum (quorumVigente66 .interpretativa) 57 100 = false ∧
    alcanzaQuorum (quorumVigente66 .interpretativa) 58 100 = true := by decide

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Constitucionales Adicionales
-- ============================================================================

/-- Referencia al Art. 1° CPR: Bases de la institucionalidad y servicialidad del Estado. -/
def refArt1CPR : ReferenciaBCN := refCPR "1"

/-- Art. 1° inc. 4° CPR: El Estado está al servicio de la persona humana y su finalidad es promover el bien común. -/
structure EvaluacionServicialidadArt1 where
  alServicioPersonaHumana : Bool
  promueveBienComun : Bool
  respetaDerechosYGarantias : Bool
  deriving Repr, DecidableEq, BEq

def cumpleServicialidadEstadoArt1 (e : EvaluacionServicialidadArt1) : Bool :=
  e.alServicioPersonaHumana && e.promueveBienComun && e.respetaDerechosYGarantias

theorem art1_estado_no_instrumentaliza_persona (b r : Bool) :
    cumpleServicialidadEstadoArt1
      { alServicioPersonaHumana := false, promueveBienComun := b, respetaDerechosYGarantias := r } = false := by
  simp [cumpleServicialidadEstadoArt1]

/-- Referencia al Art. 5° CPR: Soberanía y límite de los derechos esenciales. -/
def refArt5CPR : ReferenciaBCN := refCPR "5" (some "2")

/-- Art. 5° inc. 2° CPR: El ejercicio de la soberanía reconoce como limitación el respeto a los derechos esenciales. -/
structure ActoSoberaniaArt5 where
  respetaDerechosEsenciales : Bool
  respetaTratadosDDHHVigentes : Bool
  deriving Repr, DecidableEq, BEq

def esEjercicioValidoSoberaniaArt5 (a : ActoSoberaniaArt5) : Bool :=
  a.respetaDerechosEsenciales && a.respetaTratadosDDHHVigentes

theorem art5_tratado_ddhh_limita_soberania (r : Bool) :
    esEjercicioValidoSoberaniaArt5 { respetaDerechosEsenciales := r, respetaTratadosDDHHVigentes := false } = false := by
  simp [esEjercicioValidoSoberaniaArt5]

/-- Referencia al Art. 7° CPR: Principio de juridicidad y nulidad de derecho público. -/
def refArt7CPR : ReferenciaBCN := refCPR "7"

/-- Art. 7° CPR: Requisitos copulativos de validez de los actos de los órganos del Estado. -/
structure ActoOrganoEstadoArt7 where
  investiduraRegularPrevia : Bool
  dentroDeCompetencia : Bool
  enFormaPrescritaPorLey : Bool
  deriving Repr, DecidableEq, BEq

def esValidoActoOrganoArt7 (a : ActoOrganoEstadoArt7) : Bool :=
  a.investiduraRegularPrevia && a.dentroDeCompetencia && a.enFormaPrescritaPorLey

/-- Art. 7° inc. 3° CPR: Todo acto en contravención a este artículo es nulo (nulidad de derecho público). -/
def generaNulidadDerechoPublicoArt7 (a : ActoOrganoEstadoArt7) : Bool :=
  !esValidoActoOrganoArt7 a

theorem art7_sin_competencia_es_nulo (inv forma : Bool) :
    generaNulidadDerechoPublicoArt7
      { investiduraRegularPrevia := inv, dentroDeCompetencia := false, enFormaPrescritaPorLey := forma } = true := by
  simp [generaNulidadDerechoPublicoArt7, esValidoActoOrganoArt7]

/-- Referencia al Art. 8° CPR: Probidad y publicidad de los actos del Estado. -/
def refArt8CPR : ReferenciaBCN := refCPR "8" (some "2")

/-- Causales taxativas de reserva o secreto según el Art. 8° inc. 2° CPR. -/
inductive CausalReservaArt8 where
  | debidoCumplimientoFunciones
  | derechosDePersonas
  | seguridadDeLaNacion
  | interesNacional
  deriving Repr, DecidableEq, BEq

structure SolicitudReservaArt8 where
  establecidaPorLeyQuorumCalificado : Bool
  causal : Option CausalReservaArt8
  deriving Repr, DecidableEq, BEq

/-- Art. 8° inc. 2° CPR: Solo una LQC puede establecer reserva o secreto por causales taxativas. -/
def puedeReservarActoArt8 (s : SolicitudReservaArt8) : Bool :=
  s.establecidaPorLeyQuorumCalificado && s.causal.isSome

theorem art8_reglamento_no_puede_establecer_reserva (c : Option CausalReservaArt8) :
    puedeReservarActoArt8 { establecidaPorLeyQuorumCalificado := false, causal := c } = false := by
  simp [puedeReservarActoArt8]

/-- Referencia al Art. 19 N° 1 CPR: Derecho a la vida e integridad física y psíquica. -/
def refArt19N1CPR : ReferenciaBCN := refCPR "19" (some "N° 1")

/-- Art. 19 N° 1 inc. 4° CPR: Se prohíbe la aplicación de todo apremio ilegítimo. -/
def esLicitoApremioArt19N1 (esIlegitimo : Bool) : Bool :=
  !esIlegitimo

theorem art19_n1_prohibe_todo_apremio_ilegitimo :
    esLicitoApremioArt19N1 true = false := by
  rfl

/-- Referencia al Art. 19 N° 3 CPR: Igual protección en el ejercicio de los derechos y debido proceso. -/
def refArt19N3CPR : ReferenciaBCN := refCPR "19" (some "N° 3")

structure GarantiaDebidoProcesoArt19N3 where
  tribunalEstablecidoConAnterioridad : Bool
  procesoPrevioLegalmenteTramitado : Bool
  racionalYJustoProcedimiento : Bool
  leyPenalPromulgadaAntesDelHecho : Bool
  deriving Repr, DecidableEq, BEq

def cumpleDebidoProcesoArt19N3 (g : GarantiaDebidoProcesoArt19N3) : Bool :=
  g.tribunalEstablecidoConAnterioridad &&
  g.procesoPrevioLegalmenteTramitado &&
  g.racionalYJustoProcedimiento &&
  g.leyPenalPromulgadaAntesDelHecho

theorem art19_n3_comision_especial_invalida_proceso (p r l : Bool) :
    cumpleDebidoProcesoArt19N3
      { tribunalEstablecidoConAnterioridad := false
        procesoPrevioLegalmenteTramitado := p
        racionalYJustoProcedimiento := r
        leyPenalPromulgadaAntesDelHecho := l } = false := by
  simp [cumpleDebidoProcesoArt19N3]

/-- Referencia al Art. 19 N° 21 CPR: Derecho a desarrollar cualquier actividad económica. -/
def refArt19N21CPR : ReferenciaBCN := refCPR "19" (some "N° 21")

structure EstadoEmpresarioArt19N21 where
  autorizadoPorLQC : Bool
  sometidoALegislacionComun : Bool
  deriving Repr, DecidableEq, BEq

/-- Art. 19 N° 21 inc. 2° CPR: El Estado solo puede desarrollar actividades empresariales si una LQC lo autoriza. -/
def estadoPuedeEjercerActividadEconomica (e : EstadoEmpresarioArt19N21) : Bool :=
  e.autorizadoPorLQC && e.sometidoALegislacionComun

theorem art19_n21_estado_empresario_requiere_lqc (s : Bool) :
    estadoPuedeEjercerActividadEconomica { autorizadoPorLQC := false, sometidoALegislacionComun := s } = false := by
  simp [estadoPuedeEjercerActividadEconomica]

/-- Referencia al Art. 19 N° 24 CPR: Derecho de propiedad y expropiación. -/
def refArt19N24CPR : ReferenciaBCN := refCPR "19" (some "N° 24")

structure ExpropiacionArt19N24 where
  autorizadaPorLey : Bool
  utilidadPublicaOInteresNacional : Bool
  indemnizacionDanoPatrimonialEfectivo : Bool
  deriving Repr, DecidableEq, BEq

def esExpropiacionConstitucionalArt19N24 (e : ExpropiacionArt19N24) : Bool :=
  e.autorizadaPorLey && e.utilidadPublicaOInteresNacional && e.indemnizacionDanoPatrimonialEfectivo

theorem art19_n24_expropiacion_sin_indemnizacion_invalida (l u : Bool) :
    esExpropiacionConstitucionalArt19N24
      { autorizadaPorLey := l, utilidadPublicaOInteresNacional := u, indemnizacionDanoPatrimonialEfectivo := false } = false := by
  simp [esExpropiacionConstitucionalArt19N24]

/-- Referencia al Art. 20 CPR: Acción constitucional de protección. -/
def refArt20CPR : ReferenciaBCN := refCPR "20"

/-- Plazo de interposición del recurso de protección (30 días corridos, Auto Acordado CS). -/
def plazoRecursoProteccionDias : Nat := 30

structure AccionProteccionArt20 where
  actoUOmisionArbitrarioOIlegal : Bool
  afectaGarantiaArt20 : Bool
  diasCorridosDesdeHechoOConocimiento : Nat
  deriving Repr, DecidableEq, BEq

def esAdmisibleProteccionArt20 (a : AccionProteccionArt20) : Bool :=
  a.actoUOmisionArbitrarioOIlegal &&
  a.afectaGarantiaArt20 &&
  a.diasCorridosDesdeHechoOConocimiento <= plazoRecursoProteccionDias

theorem art20_proteccion_fuera_de_plazo_extemporanea (arb gar : Bool) (d : Nat) (h : d > 30) :
    esAdmisibleProteccionArt20
      { actoUOmisionArbitrarioOIlegal := arb
        afectaGarantiaArt20 := gar
        diasCorridosDesdeHechoOConocimiento := d } = false := by
  have hNot : ¬ (d <= 30) := Nat.not_le.mpr h
  simp [esAdmisibleProteccionArt20, plazoRecursoProteccionDias, hNot]

/-- Referencia al Art. 21 CPR: Acción constitucional de amparo (habeas corpus). -/
def refArt21CPR : ReferenciaBCN := refCPR "21"

structure AccionAmparoArt21 where
  privacionOAmenazaLibertadPersonal : Bool
  conInfraccionCPRoLeyes : Bool
  deriving Repr, DecidableEq, BEq

def procedeAmparoArt21 (a : AccionAmparoArt21) : Bool :=
  a.privacionOAmenazaLibertadPersonal && a.conInfraccionCPRoLeyes

theorem art21_amparo_procede_ante_detencion_ilegal :
    procedeAmparoArt21 { privacionOAmenazaLibertadPersonal := true, conInfraccionCPRoLeyes := true } = true := by
  rfl

/-- Referencia al Art. 32 N° 6 CPR: Potestad reglamentaria presidencial. -/
def refArt32N6CPR : ReferenciaBCN := refCPR "32" (some "N° 6")

def puedeRegularPorReglamentoAutonomo (esMateriaDeLeyArt63 : Bool) : Bool :=
  !esMateriaDeLeyArt63

theorem art32_n6_reglamento_autonomo_no_invade_reserva_legal :
    puedeRegularPorReglamentoAutonomo true = false := by
  rfl

/-- Referencia al Art. 63 CPR: Materias de ley (reserva legal). -/
def refArt63CPR : ReferenciaBCN := refCPR "63"

/-- Referencia al Art. 93 CPR: Atribuciones del Tribunal Constitucional. -/
def refArt93CPR : ReferenciaBCN := refCPR "93"

inductive AtribucionTCArt93 where
  | controlPreventivoLOC         -- N° 1
  | inaplicabilidad              -- N° 6
  | inconstitucionalidad         -- N° 7
  deriving Repr, DecidableEq, BEq

/-- Quórum de ministros del TC exigido para declarar inconstitucionalidad (Art. 93 N° 7: 4/5 de los integrantes). -/
def quorumInconstitucionalidadTC (votosAFavor totalIntegrantes : Nat) : Bool :=
  votosAFavor * 5 >= totalIntegrantes * 4 && totalIntegrantes > 0

theorem art93_n7_inconstitucionalidad_con_8_de_10 :
    quorumInconstitucionalidadTC 8 10 = true := by
  decide

theorem art93_n7_7_de_10_insuficiente :
    quorumInconstitucionalidadTC 7 10 = false := by
  decide

end LeyChilena.Constitucion

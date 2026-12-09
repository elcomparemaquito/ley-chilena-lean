/-
  Leyes/Ley18575.lean
  Formalización de principios de la Ley N° 18.575, Orgánica Constitucional
  de Bases Generales de la Administración del Estado (LOCBGAE)
  (DFL 1-19.653; idNorma BCN: 191865; fuente: legalize-cl `CL-191865.md`).
  Incluye:
  - Art. 3°: Finalidad de bien común y principios rectores de la Administración.
  - Art. 4°: Responsabilidad patrimonial del Estado por daños de sus órganos.
  - Art. 52°: Principio de probidad administrativa.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley18575

open LeyChilena.Kernel

/-- Referencia oficial a la LOCBGAE (Ley N° 18.575) en BCN. -/
def refLey18575 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 191865
    nombreNorma := "Ley N° 18.575 (LOC Bases Generales de la Administración del Estado)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrganicaConst }

/--
  Art. 4° de la Ley N° 18.575:
  "El Estado será responsable por los daños que causen los órganos de la Administración
  en el ejercicio de sus funciones, sin perjuicio de las responsabilidades que pudieren
  afectar al funcionario que los hubiere ocasionado."
-/
structure SupuestoResponsabilidadEstado where
  danoCausadoPorOrganoAdmin : Bool
  enEjercicioDeFunciones : Bool
  deriving Repr, DecidableEq, BEq

def estadoEsResponsableArt4 (s : SupuestoResponsabilidadEstado) : Bool :=
  s.danoCausadoPorOrganoAdmin && s.enEjercicioDeFunciones

/--
  Art. 52° de la Ley N° 18.575:
  El principio de la probidad administrativa consiste en observar una conducta funcionaria
  intachable y un desempeño honesto y leal de la función o cargo, con preeminencia
  del interés general sobre el particular.
-/
structure EvaluacionProbidadArt52 where
  conductaIntachable : Bool
  desempenoHonestoYLeal : Bool
  preeminenciaInteresGeneral : Bool
  deriving Repr, DecidableEq, BEq

def cumpleProbidadArt52 (e : EvaluacionProbidadArt52) : Bool :=
  e.conductaIntachable && e.desempenoHonestoYLeal && e.preeminenciaInteresGeneral

/-- La Ley N° 18.575, por ser LOC, prima jerárquicamente sobre cualquier ley ordinaria o reglamento. -/
theorem locbgae_prima_sobre_ley_ordinaria :
    JerarquiaNormativa.superiorA (refLey18575 "3").jerarquia .leyOrdinaria := by
  decide

/-- Art. 52° LOCBGAE: Anteponer el interés particular vulnera el principio de probidad. -/
theorem art52_interes_particular_vulnera_probidad (c d : Bool) :
    cumpleProbidadArt52 { conductaIntachable := c, desempenoHonestoYLeal := d, preeminenciaInteresGeneral := false } = false := by
  simp [cumpleProbidadArt52]

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Adicionales LOCBGAE (Arts. 1 a 62)
-- ============================================================================

/-- Art. 1° inc. 2° Ley N° 18.575: Órganos que integran la Administración del Estado. -/
def refArt1_18575 : ReferenciaBCN := refLey18575 "1" (some "2")

inductive OrganoIntegranteAdminArt1 where
  | ministerio
  | delegacionPresidencial
  | servicioPublico
  | municipalidad
  | contraloriaGeneral
  | bancoCentral
  | fuerzasArmadasYOrden
  | empresaPublicaCreadaPorLey
  deriving Repr, DecidableEq, BEq

def sujetaALOCBGAE (_ : OrganoIntegranteAdminArt1) : Bool := true

/-- Art. 2° Ley N° 18.575: Principio de legalidad orgánica y competencia expresa. -/
def refArt2_18575 : ReferenciaBCN := refLey18575 "2"

def tieneAtribucionLegalArt2 (conferidaExpresamentePorLey : Bool) : Bool :=
  conferidaExpresamentePorLey

theorem art2_sin_ley_expresa_no_hay_atribucion :
    tieneAtribucionLegalArt2 false = false := by
  rfl

/-- Art. 3° inc. 2° Ley N° 18.575: Catálogo de principios rectores de la Administración del Estado. -/
def refArt3_18575 : ReferenciaBCN := refLey18575 "3" (some "2")

inductive PrincipioAdminArt3 where
  | responsabilidad | eficiencia | eficacia | coordinacion
  | impulsionDeOficio | impugnabilidad | control | probidad
  | transparencia | publicidad | participacionCiudadana
  deriving Repr, DecidableEq, BEq

/-- Art. 5° Ley N° 18.575: Deber de eficiencia, eficacia y coordinación entre órganos. -/
def refArt5_18575 : ReferenciaBCN := refLey18575 "5"

structure ActuacionCoordinadaArt5 where
  velaPorEficaciaYEficiencia : Bool
  evitaDuplicidadEInterferencia : Bool
  deriving Repr, DecidableEq, BEq

def cumpleCoordinacionArt5 (a : ActuacionCoordinadaArt5) : Bool :=
  a.velaPorEficaciaYEficiencia && a.evitaDuplicidadEInterferencia

/-- Art. 8° Ley N° 18.575: Actuación de oficio o a petición y procedimiento ágil. -/
def refArt8_18575 : ReferenciaBCN := refLey18575 "8"

def procedimientoEsAgilYExpeditoArt8 (sinTramitesDilatorios : Bool) : Bool :=
  sinTramitesDilatorios

/-- Art. 9° Ley N° 18.575: Contratos administrativos mediante propuesta pública como regla general. -/
def refArt9_18575 : ReferenciaBCN := refLey18575 "9"

inductive ModalidadContratacionArt9 where
  | propuestaPublica
  | propuestaPrivada
  | tratoDirecto
  deriving Repr, DecidableEq, BEq

structure ProcedimientoContratoArt9 where
  modalidad : ModalidadContratacionArt9
  resolucionFundadaExcepcion : Bool
  deriving Repr, DecidableEq, BEq

def esContratacionValidaArt9 (p : ProcedimientoContratoArt9) : Bool :=
  match p.modalidad with
  | .propuestaPublica => true
  | .propuestaPrivada | .tratoDirecto => p.resolucionFundadaExcepcion

theorem art9_trato_directo_sin_fundamento_invalido :
    esContratacionValidaArt9 { modalidad := .tratoDirecto, resolucionFundadaExcepcion := false } = false := by
  rfl

/-- Art. 11° Ley N° 18.575: Control jerárquico permanente de las autoridades y jefaturas. -/
def refArt11_18575 : ReferenciaBCN := refLey18575 "11"

structure ControlJerarquicoArt11 where
  controlaEficienciaYEficacia : Bool
  controlaLegalidadYOpportunidad : Bool
  deriving Repr, DecidableEq, BEq

def ejerceControlJerarquicoArt11 (c : ControlJerarquicoArt11) : Bool :=
  c.controlaEficienciaYEficacia && c.controlaLegalidadYOpportunidad

/-- Art. 41° Ley N° 18.575: Delegación de atribuciones y facultades. -/
def refArt41_18575 : ReferenciaBCN := refLey18575 "41"

structure DelegacionFacultadesArt41 where
  esParcialYRecaeEnMateriasEspecificas : Bool
  delegatarioDependeDelDelegante : Bool
  publicadaONotificada : Bool
  deriving Repr, DecidableEq, BEq

def esDelegacionValidaArt41 (d : DelegacionFacultadesArt41) : Bool :=
  d.esParcialYRecaeEnMateriasEspecificas && d.delegatarioDependeDelDelegante && d.publicadaONotificada

theorem art41_delegacion_total_es_invalida (dep pub : Bool) :
    esDelegacionValidaArt41
      { esParcialYRecaeEnMateriasEspecificas := false
        delegatarioDependeDelDelegante := dep
        publicadaONotificada := pub } = false := by
  simp [esDelegacionValidaArt41]

/-- Art. 54° Ley N° 18.575: Inhabilidades para ingresar a cargos de la Administración del Estado. -/
def refArt54_18575 : ReferenciaBCN := refLey18575 "54"

structure PostulanteCargoArt54 where
  contratoVigenteDesde200UTM : Bool := false
  litigioPendienteConOrganismo : Bool := false
  parentescoConAutoridadDirectiva : Bool := false
  condenadoPorCrimenOSimpleDelito : Bool := false
  deriving Repr, DecidableEq, BEq

def tieneInhabilidadIngresoArt54 (p : PostulanteCargoArt54) : Bool :=
  p.contratoVigenteDesde200UTM || p.litigioPendienteConOrganismo ||
  p.parentescoConAutoridadDirectiva || p.condenadoPorCrimenOSimpleDelito

theorem art54_contrato_200_utm_inhabilita (l par c : Bool) :
    tieneInhabilidadIngresoArt54
      { contratoVigenteDesde200UTM := true
        litigioPendienteConOrganismo := l
        parentescoConAutoridadDirectiva := par
        condenadoPorCrimenOSimpleDelito := c } = true := by
  simp [tieneInhabilidadIngresoArt54]

/-- Art. 56° Ley N° 18.575: Incompatibilidad y deber de abstención por conflicto de interés. -/
def refArt56_18575 : ReferenciaBCN := refLey18575 "56"

def debeAbstenerseArt56 (tieneInteresDirectoOFamiliar : Bool) : Bool :=
  tieneInteresDirectoOFamiliar

/-- Art. 62° Ley N° 18.575: Contravenciones especiales al principio de probidad administrativa. -/
def refArt62_18575 : ReferenciaBCN := refLey18575 "62"

structure ConductaContravencionProbidadArt62 where
  usaInformacionReservadaEnBeneficio : Bool := false  -- N° 1
  haceValerIndebidamentePosicion : Bool := false      -- N° 2
  empleaBienesPublicosEnFinesParticulares : Bool := false -- N° 3
  aceptaDonativosOVentajas : Bool := false            -- N° 5
  omiteAbstencionEnConflictoInteres : Bool := false   -- N° 6
  deriving Repr, DecidableEq, BEq

def contravieneProbidadArt62 (c : ConductaContravencionProbidadArt62) : Bool :=
  c.usaInformacionReservadaEnBeneficio || c.haceValerIndebidamentePosicion ||
  c.empleaBienesPublicosEnFinesParticulares || c.aceptaDonativosOVentajas ||
  c.omiteAbstencionEnConflictoInteres

theorem art62_aceptar_donativo_contraviene_probidad (u p b o : Bool) :
    contravieneProbidadArt62
      { usaInformacionReservadaEnBeneficio := u
        haceValerIndebidamentePosicion := p
        empleaBienesPublicosEnFinesParticulares := b
        aceptaDonativosOVentajas := true
        omiteAbstencionEnConflictoInteres := o } = true := by
  simp [contravieneProbidadArt62]

end LeyChilena.Leyes.Ley18575

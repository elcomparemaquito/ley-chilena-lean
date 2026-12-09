/-
  Leyes/Ley21325_Migracion.lean
  Formalización de la Ley N° 21.325 de Migración y Extranjería
  (idNorma BCN: 1158549; publicada el 20-abr-2021; vigente desde 12-feb-2022).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley21325

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 21.325 en BCN. -/
def refLey21325 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1158549
    nombreNorma := "Ley N° 21.325 (Migración y Extranjería)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2022, mes := 2, dia := 12 } }

-- ============================================================================
-- Art. 9°: No criminalización de la migración irregular
-- ============================================================================

def refArt9_21325 : ReferenciaBCN := refLey21325 "9"

/-- Art. 9° Ley N° 21.325: La migración irregular no es constitutiva de delito. -/
def migracionIrregularEsDelito : Bool := false

theorem art9_migracion_irregular_no_es_delito :
    migracionIrregularEsDelito = false := by
  rfl

-- ============================================================================
-- Art. 10°: Principio de no devolución (Non-refoulement)
-- ============================================================================

def refArt10_21325 : ReferenciaBCN := refLey21325 "10"

def puedeDevolverAPaisDeOrigenArt10 (riesgoVidaOLibertad : Bool) : Bool :=
  !riesgoVidaOLibertad

theorem art10_prohibe_devolucion_con_riesgo_vida :
    puedeDevolverAPaisDeOrigenArt10 true = false := by
  rfl

-- ============================================================================
-- Arts. 27°, 32° y 33°: Ingreso por pasos habilitados y prohibiciones de ingreso
-- ============================================================================

def refArt27_21325 : ReferenciaBCN := refLey21325 "27"
def refArt32_21325 : ReferenciaBCN := refLey21325 "32"

structure ControlIngresoArt27_32 where
  pasoHabilitado : Bool
  prohibicionImperativaArt32 : Bool := false
  deriving Repr, DecidableEq, BEq

def esIngresoRegularArt27 (c : ControlIngresoArt27_32) : Bool :=
  c.pasoHabilitado && !c.prohibicionImperativaArt32

-- ============================================================================
-- Arts. 69°, 70° y 79°: Categorías migratorias y plazos de residencia
-- ============================================================================

def refArt69_21325 : ReferenciaBCN := refLey21325 "69"
def refArt70_21325 : ReferenciaBCN := refLey21325 "70"
def refArt79_21325 : ReferenciaBCN := refLey21325 "79"

inductive CategoriaMigratoriaArt69 where
  | permanenciaTransitoria
  | residenciaOficial
  | residenciaTemporal
  | residenciaDefinitiva
  deriving Repr, DecidableEq, BEq

/-- Art. 70° Ley N° 21.325: Permanencia transitoria hasta 90 días (prorrogable por otros 90). -/
def plazoPermanenciaTransitoriaDias (prorrogada : Bool) : Nat :=
  if prorrogada then 180 else 90

/-- Art. 79° Ley N° 21.325: Regla general de 24 meses de residencia temporal para postular a definitiva. -/
def mesesMinimosParaResidenciaDefinitiva : Nat := 24

def cumpleTiempoResidenciaDefinitivaArt79 (mesesResidenciaTemporal : Nat) : Bool :=
  mesesResidenciaTemporal >= mesesMinimosParaResidenciaDefinitiva

theorem art79_23_meses_insuficientes_para_definitiva :
    cumpleTiempoResidenciaDefinitivaArt79 23 = false := by
  rfl

-- ============================================================================
-- Arts. 127° y 129°: Expulsión y ponderación de arraigo e interés superior
-- ============================================================================

def refArt127_21325 : ReferenciaBCN := refLey21325 "127"
def refArt129_21325 : ReferenciaBCN := refLey21325 "129"

structure PonderacionExpulsionArt129 where
  causalLegalAcreditada : Bool
  evaluoArraigoFamiliarYResidencia : Bool
  evaluoGravedadYCircunstancias : Bool
  deriving Repr, DecidableEq, BEq

def esFundadaMedidaExpulsionArt129 (p : PonderacionExpulsionArt129) : Bool :=
  p.causalLegalAcreditada && p.evaluoArraigoFamiliarYResidencia && p.evaluoGravedadYCircunstancias

theorem art129_expulsion_sin_evaluar_arraigo_infundada (c g : Bool) :
    esFundadaMedidaExpulsionArt129
      { causalLegalAcreditada := c
        evaluoArraigoFamiliarYResidencia := false
        evaluoGravedadYCircunstancias := g } = false := by
  simp [esFundadaMedidaExpulsionArt129]

-- ============================================================================
-- Art. 139°: Prohibición de expulsiones colectivas
-- ============================================================================

def refArt139_21325 : ReferenciaBCN := refLey21325 "139"

structure ResolucionExpulsionArt139 where
  evaluacionIndividualizada : Bool
  fundamentacionIndividual : Bool
  deriving Repr, DecidableEq, BEq

def cumpleProhibicionExpulsionColectivaArt139 (r : ResolucionExpulsionArt139) : Bool :=
  r.evaluacionIndividualizada && r.fundamentacionIndividual

theorem art139_expulsion_colectiva_sin_evaluacion_individual_prohibida (f : Bool) :
    cumpleProhibicionExpulsionColectivaArt139
      { evaluacionIndividualizada := false, fundamentacionIndividual := f } = false := by
  simp [cumpleProhibicionExpulsionColectivaArt139]

-- ============================================================================
-- Art. 141°: Recurso judicial ante Corte de Apelaciones (10 días corridos, suspensivo)
-- ============================================================================

def refArt141_21325 : ReferenciaBCN := refLey21325 "141"

def plazoReclamoExpulsionArt141DiasCorridos : Nat := 10

structure ReclamoJudicialExpulsionArt141 where
  diasCorridosDesdeNotificacion : Nat
  interpuestoAnteCorteApelaciones : Bool
  deriving Repr, DecidableEq, BEq

def esAdmisibleReclamoArt141 (r : ReclamoJudicialExpulsionArt141) : Bool :=
  r.interpuestoAnteCorteApelaciones &&
  r.diasCorridosDesdeNotificacion <= plazoReclamoExpulsionArt141DiasCorridos

/-- Art. 141° inc. 2° Ley N° 21.325: La interposición del recurso suspende la ejecución de la expulsión. -/
def suspendeEjecucionExpulsionArt141 (reclamoAdmisiblePendiente : Bool) : Bool :=
  reclamoAdmisiblePendiente

theorem art141_reclamo_dia_11_extemporaneo (c : Bool) :
    esAdmisibleReclamoArt141
      { diasCorridosDesdeNotificacion := 11, interpuestoAnteCorteApelaciones := c } = false := by
  simp [esAdmisibleReclamoArt141, plazoReclamoExpulsionArt141DiasCorridos]

-- ============================================================================
-- Art. 179°: Vigencia diferida condicionada a publicación del reglamento
-- ============================================================================

def refArt179_21325 : ReferenciaBCN := refLey21325 "179"

def fechaEntradaEnVigenciaLey21325 : Fecha :=
  { anio := 2022, mes := 2, dia := 12 }

def estaVigenteLey21325 (f : Fecha) : Bool :=
  Fecha.le fechaEntradaEnVigenciaLey21325 f

theorem art179_vigente_desde_reglamento_feb_2022 :
    estaVigenteLey21325 { anio := 2022, mes := 2, dia := 12 } = true := by
  rfl

end LeyChilena.Leyes.Ley21325

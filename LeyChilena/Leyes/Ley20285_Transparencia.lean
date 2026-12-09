/-
  Leyes/Ley20285_Transparencia.lean
  Formalización de la Ley N° 20.285 sobre Acceso a la Información Pública
  (Ley de Transparencia; idNorma BCN: 276363; DO 20-ago-2008).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley20285

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 20.285 en BCN. -/
def refLey20285 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 276363
    nombreNorma := "Ley N° 20.285 (Transparencia y Acceso a la Información Pública)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2009, mes := 4, dia := 20 } }

-- ============================================================================
-- Art. 5°: Principio de transparencia de la función pública
-- ============================================================================

def refArt5_20285 : ReferenciaBCN := refLey20285 "5"

structure InformacionPublicaArt5 where
  elaboradaConPresupuestoPublico : Bool
  obraEnPoderOrganoAdmin : Bool
  sujetaACausalReservaArt21 : Bool := false
  deriving Repr, DecidableEq, BEq

def esPublicaArt5 (i : InformacionPublicaArt5) : Bool :=
  (i.elaboradaConPresupuestoPublico || i.obraEnPoderOrganoAdmin) && !i.sujetaACausalReservaArt21

theorem art5_info_con_presupuesto_publico_sin_reserva_es_publica (p : Bool) :
    esPublicaArt5
      { elaboradaConPresupuestoPublico := true
        obraEnPoderOrganoAdmin := p
        sujetaACausalReservaArt21 := false } = true := by
  simp [esPublicaArt5]

-- ============================================================================
-- Art. 7°: Transparencia activa
-- ============================================================================

def refArt7_20285 : ReferenciaBCN := refLey20285 "7"

/-- Art. 7° inc. final Ley N° 20.285: Actualización mensual obligatoria en sitio electrónico. -/
def cumpleActualizacionTransparenciaActiva (diasDesdeUltimaActualizacion : Nat) : Bool :=
  diasDesdeUltimaActualizacion <= 31

-- ============================================================================
-- Art. 10° y Art. 11°: Derecho de acceso y principios (no discriminación, gratuidad)
-- ============================================================================

def refArt10_20285 : ReferenciaBCN := refLey20285 "10"
def refArt11_20285 : ReferenciaBCN := refLey20285 "11"

structure SolicitudAccesoArt10 where
  identificaSolicitante : Bool
  indicaViaNotificacion : Bool
  identificaInformacionRequerida : Bool
  expresaCausaOMotivo : Bool := false -- No es exigible (Art. 11 letra g)
  deriving Repr, DecidableEq, BEq

def esAdmisibleSolicitudArt10 (s : SolicitudAccesoArt10) : Bool :=
  s.identificaSolicitante && s.indicaViaNotificacion && s.identificaInformacionRequerida

theorem art11_no_requiere_expresar_motivo (s : SolicitudAccesoArt10) :
    esAdmisibleSolicitudArt10 { s with expresaCausaOMotivo := false } =
    esAdmisibleSolicitudArt10 { s with expresaCausaOMotivo := true } := by
  rfl

-- ============================================================================
-- Art. 14°: Plazo de respuesta (20 días hábiles + prórroga excepcional de 10)
-- ============================================================================

def refArt14_20285 : ReferenciaBCN := refLey20285 "14"

def plazoBaseRespuestaArt14DiasHabiles : Nat := 20
def prorrogaExcepcionalArt14DiasHabiles : Nat := 10

def plazoMaximoRespuestaArt14 (prorrogaNotificadaAntesVencimiento : Bool) : Nat :=
  if prorrogaNotificadaAntesVencimiento then
    plazoBaseRespuestaArt14DiasHabiles + prorrogaExcepcionalArt14DiasHabiles
  else
    plazoBaseRespuestaArt14DiasHabiles

def respuestaEnPlazoArt14 (diasHabilesTranscurridos : Nat) (prorrogaNotificada : Bool) : Bool :=
  diasHabilesTranscurridos <= plazoMaximoRespuestaArt14 prorrogaNotificada

theorem art14_sin_prorroga_vence_a_los_20_dias :
    respuestaEnPlazoArt14 21 false = false := by
  rfl

theorem art14_con_prorroga_permite_hasta_30_dias :
    respuestaEnPlazoArt14 30 true = true := by
  rfl

-- ============================================================================
-- Art. 16°: Principio de divisibilidad
-- ============================================================================

def refArt16_20285 : ReferenciaBCN := refLey20285 "16"

structure DocumentoMixtoArt16 where
  contienePartePublica : Bool
  contieneParteReservada : Bool
  deriving Repr, DecidableEq, BEq

def debeEntregarseParcialmenteArt16 (d : DocumentoMixtoArt16) : Bool :=
  d.contienePartePublica

theorem art16_divisibilidad_obliga_entrega_parcial (r : Bool) :
    debeEntregarseParcialmenteArt16 { contienePartePublica := true, contieneParteReservada := r } = true := by
  rfl

-- ============================================================================
-- Art. 20°: Oposición de terceros
-- ============================================================================

def refArt20_20285 : ReferenciaBCN := refLey20285 "20"

def plazoOposicionTerceroArt20DiasHabiles : Nat := 3

def esOportunaOposicionTerceroArt20 (diasHabilesDesdeTraslado : Nat) : Bool :=
  diasHabilesDesdeTraslado <= plazoOposicionTerceroArt20DiasHabiles

-- ============================================================================
-- Art. 21°: Causales taxativas de secreto o reserva
-- ============================================================================

def refArt21_20285 : ReferenciaBCN := refLey20285 "21"

inductive CausalReservaArt21 where
  | debidoCumplimientoFunciones -- N° 1
  | derechosDePersonas          -- N° 2
  | seguridadDeLaNacion         -- N° 3
  | interesNacional             -- N° 4
  | leyQuorumCalificado         -- N° 5
  deriving Repr, DecidableEq, BEq

def puedeDenegarseAccesoArt21 (causal : Option CausalReservaArt21) (acreditadoDanoPresenteYEspecifico : Bool) : Bool :=
  causal.isSome && acreditadoDanoPresenteYEspecifico

theorem art21_denegacion_sin_causal_es_ilegal (dano : Bool) :
    puedeDenegarseAccesoArt21 none dano = false := by
  simp [puedeDenegarseAccesoArt21]

-- ============================================================================
-- Art. 24°: Amparo ante el Consejo para la Transparencia (15 días hábiles)
-- ============================================================================

def refArt24_20285 : ReferenciaBCN := refLey20285 "24"

def plazoAmparoCPLTDiasHabiles : Nat := 15

structure ReclamoAmparoCPLT where
  vencidoPlazoODenegado : Bool
  diasHabilesDesdeVencimientoODenegacion : Nat
  deriving Repr, DecidableEq, BEq

def esAdmisibleAmparoCPLT (r : ReclamoAmparoCPLT) : Bool :=
  r.vencidoPlazoODenegado && r.diasHabilesDesdeVencimientoODenegacion <= plazoAmparoCPLTDiasHabiles

theorem art24_amparo_dia_16_extemporaneo (v : Bool) :
    esAdmisibleAmparoCPLT
      { vencidoPlazoODenegado := v, diasHabilesDesdeVencimientoODenegacion := 16 } = false := by
  simp [esAdmisibleAmparoCPLT, plazoAmparoCPLTDiasHabiles]

-- ============================================================================
-- Art. 28°: Reclamo de ilegalidad ante Corte de Apelaciones (15 días corridos)
-- ============================================================================

def refArt28_20285 : ReferenciaBCN := refLey20285 "28"

def plazoReclamoIlegalidadCorteDiasCorridos : Nat := 15

def esOportunoReclamoCorteArt28 (diasCorridosDesdeNotificacion : Nat) : Bool :=
  diasCorridosDesdeNotificacion <= plazoReclamoIlegalidadCorteDiasCorridos

end LeyChilena.Leyes.Ley20285

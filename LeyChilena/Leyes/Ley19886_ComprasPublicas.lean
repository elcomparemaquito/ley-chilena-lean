/-
  Leyes/Ley19886_ComprasPublicas.lean
  Formalización de la Ley N° 19.886 de Bases sobre Contratos Administrativos de
  Suministro y Prestación de Servicios (idNorma BCN: 213004; DO 30-jul-2003),
  actualizada con las reformas de la Ley N° 21.634 (idNorma BCN: 1198806; DO 11-dic-2023).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley19886

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 19.886 en BCN. -/
def refLey19886 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 213004
    nombreNorma := "Ley N° 19.886 (Compras Públicas)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2003, mes := 7, dia := 30 } }

/--
  Referencia a la reforma de modernización de compras públicas (Ley N° 21.634,
  texto refundido en Ley N° 19.886). Publicada en el D.O. el 11-dic-2023;
  vigencia general desde el 12-dic-2024 (Art. 1° transitorio, salvo Cap. VII
  sobre probidad vigente al publicarse).
-/
def refLey21634 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 213004
    nombreNorma := "Ley N° 19.886 (texto actualizado por Ley N° 21.634)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2024, mes := 12, dia := 12 } }

-- ============================================================================
-- Art. 1°: Ámbito de aplicación
-- ============================================================================

def refArt1_19886 : ReferenciaBCN := refLey19886 "1"

structure ContratoSuministroArt1 where
  esOrganoAdministracion : Bool
  tituloOneroso : Bool
  suministroBienesOServicios : Bool
  deriving Repr, DecidableEq, BEq

def aplicaLey19886 (c : ContratoSuministroArt1) : Bool :=
  c.esOrganoAdministracion && c.tituloOneroso && c.suministroBienesOServicios

theorem art1_contrato_gratuito_excluido (org sum : Bool) :
    aplicaLey19886 { esOrganoAdministracion := org, tituloOneroso := false, suministroBienesOServicios := sum } = false := by
  simp [aplicaLey19886]

-- ============================================================================
-- Art. 4° (Ley 21.634): Inhabilidades para contratar con el Estado
-- ============================================================================

def refArt4_19886 : ReferenciaBCN := refLey19886 "4"

structure ProveedorEvaluacionArt4 where
  condenaPracticasAntisindicalesUltimos2Anos : Bool := false
  condenaDelitosConcursalesOTributarios : Bool := false
  vinculoParentescoDirectivoOrgano : Bool := false
  enRegistroProveedoresHabilitado : Bool := true
  deriving Repr, DecidableEq, BEq

def puedeContratarConEstadoArt4 (p : ProveedorEvaluacionArt4) : Bool :=
  !p.condenaPracticasAntisindicalesUltimos2Anos &&
  !p.condenaDelitosConcursalesOTributarios &&
  !p.vinculoParentescoDirectivoOrgano &&
  p.enRegistroProveedoresHabilitado

theorem art4_condena_antisindical_inhabilita (d v r : Bool) :
    puedeContratarConEstadoArt4
      { condenaPracticasAntisindicalesUltimos2Anos := true
        condenaDelitosConcursalesOTributarios := d
        vinculoParentescoDirectivoOrgano := v
        enRegistroProveedoresHabilitado := r } = false := by
  simp [puedeContratarConEstadoArt4]

-- ============================================================================
-- Arts. 5°, 7° y 8°: Procedimientos de contratación y trato directo (Ley 21.634)
-- ============================================================================

def refArt5_19886 : ReferenciaBCN := refLey19886 "5"
def refArt8_19886 : ReferenciaBCN := refLey19886 "8"

inductive ProcedimientoCompra where
  | licitacionPublica
  | licitacionPrivada
  | tratoDirecto
  | compraAgil
  deriving Repr, DecidableEq, BEq

inductive CausalTratoDirectoArt8 where
  | proveedorUnico
  | emergenciaUrgenciaImprevisto
  | seguridadNacional
  | contratoComplementarioLimitado
  deriving Repr, DecidableEq, BEq

structure SolicitudCompraPublica where
  procedimiento : ProcedimientoCompra
  resolucionFundada : Bool := false
  causalTratoDirecto : Option CausalTratoDirectoArt8 := none
  montoUTM : Nat := 0
  deriving Repr, DecidableEq, BEq

/-- Umbral de Compra Ágil (Ley N° 21.634, Art. 10 bis / Reglamento: hasta 100 UTM). -/
def umbralCompraAgilUTM : Nat := 100

def esProcedimientoValidoArt5_8 (s : SolicitudCompraPublica) : Bool :=
  match s.procedimiento with
  | .licitacionPublica => true
  | .licitacionPrivada => s.resolucionFundada
  | .tratoDirecto => s.resolucionFundada && s.causalTratoDirecto.isSome
  | .compraAgil => s.montoUTM <= umbralCompraAgilUTM

theorem art8_trato_directo_sin_causal_invalido (f : Bool) (m : Nat) :
    esProcedimientoValidoArt5_8
      { procedimiento := .tratoDirecto, resolucionFundada := f, causalTratoDirecto := none, montoUTM := m } = false := by
  simp [esProcedimientoValidoArt5_8]

-- ============================================================================
-- Art. 6° y Art. 10°: Igualdad ante las bases y adjudicación de oferta más ventajosa
-- ============================================================================

def refArt6_19886 : ReferenciaBCN := refLey19886 "6"
def refArt10_19886 : ReferenciaBCN := refLey19886 "10"

structure BasesLicitacionArt6 where
  criteriosObjetivosPublicados : Bool
  sinDiferenciasArbitrarias : Bool
  deriving Repr, DecidableEq, BEq

def sonBasesValidasArt6 (b : BasesLicitacionArt6) : Bool :=
  b.criteriosObjetivosPublicados && b.sinDiferenciasArbitrarias

structure OfertaEvaluadaArt10 where
  cumpleBases : Bool
  puntajeTecnicoEconomico : Nat
  deriving Repr, DecidableEq, BEq

def esAdjudicableArt10 (o : OfertaEvaluadaArt10) : Bool :=
  o.cumpleBases

-- ============================================================================
-- Art. 11°: Garantías de seriedad y fiel cumplimiento
-- ============================================================================

def refArt11_19886 : ReferenciaBCN := refLey19886 "11"

/-- Art. 11° inc. 2° Ley N° 19.886: Exigencia de garantías según umbral de contratación (1.000 UTM). -/
def requiereGarantiaFielCumplimientoArt11 (montoContratoUTM : Nat) : Bool :=
  montoContratoUTM > 1000

theorem art11_contrato_sobre_1000_utm_requiere_garantia :
    requiereGarantiaFielCumplimientoArt11 1500 = true := by
  rfl

-- ============================================================================
-- Art. 18°: Obligación de operar a través de Mercado Público
-- ============================================================================

def refArt18_19886 : ReferenciaBCN := refLey19886 "18"

def cumplePublicidadMercadoPublico (publicadoEnSistema : Bool) (excepcionLegal : Bool) : Bool :=
  publicadoEnSistema || excepcionLegal

-- ============================================================================
-- Arts. 22° y 24° (Ley 21.634): Tribunal de Contratación Pública
-- ============================================================================

def refArt24_19886 : ReferenciaBCN := refLey19886 "24"

/-- Plazo de impugnación ante el Tribunal de Contratación Pública: 10 días hábiles. -/
def plazoImpugnacionTCPDiasHabiles : Nat := 10

def esOportunaImpugnacionTCP (diasHabilesDesdeConocimiento : Nat) : Bool :=
  diasHabilesDesdeConocimiento <= plazoImpugnacionTCPDiasHabiles

theorem art24_impugnacion_dia_11_extemporanea :
    esOportunaImpugnacionTCP 11 = false := by
  rfl

-- ============================================================================
-- Art. 35° quáter (Ley 21.634): Prohibición de fragmentación
-- ============================================================================

def refArt35Quater_21634 : ReferenciaBCN := refLey21634 "35 quáter"

def infringeProhibicionFragmentacion (divideContratoParaEludirUmbral : Bool) : Bool :=
  divideContratoParaEludirUmbral

theorem art35_quater_fragmentacion_prohibida :
    infringeProhibicionFragmentacion true = true := by
  rfl

end LeyChilena.Leyes.Ley19886

/-
  Leyes/Ley19628_21719_Datos.lean
  Formalización de la protección de datos personales en Chile:
  - Ley N° 19.628 sobre Protección de la Vida Privada (idNorma BCN: 141599; DO 28-ago-1999).
  - Ley N° 21.719 que regula la Protección y el Tratamiento de los Datos Personales y crea
    la Agencia de Protección de Datos Personales (idNorma BCN: 1209272; DO 13-dic-2024).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.DatosPersonales

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 19.628 en BCN. -/
def refLey19628 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 141599
    nombreNorma := "Ley N° 19.628 (Protección de la Vida Privada)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 1999, mes := 8, dia := 28 } }

/--
  Referencia oficial a la Ley N° 21.719 en BCN.
  Publicada en el D.O. el 13-dic-2024; en vacancia legal hasta el 14-oct-2027
  (prorrogada por Ley N° 21.855), entrando en vigencia el 15-oct-2027.
-/
def refLey21719 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1209272
    nombreNorma := "Ley N° 21.719 (Protección y Tratamiento de Datos Personales)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 2027, mes := 10, dia := 15 } }

-- ============================================================================
-- Art. 2° (Ley 19.628 / Ley 21.719): Categorías de datos personales y sensibles
-- ============================================================================

def refArt2_19628 : ReferenciaBCN := refLey19628 "2"
def refArt2_21719 : ReferenciaBCN := refLey21719 "2"

inductive CategoriaDatoPersonal where
  | ordinario
  | sensibleSalud
  | sensibleBiometrico
  | sensibleOrigenOConviccion
  | ninosNinasAdolescentes
  deriving Repr, DecidableEq, BEq

def esDatoSensible : CategoriaDatoPersonal → Bool
  | .ordinario => false
  | _ => true

-- ============================================================================
-- Art. 3° (Ley 21.719): Principios del tratamiento de datos personales
-- ============================================================================

def refArt3_21719 : ReferenciaBCN := refLey21719 "3"

structure CumplimientoPrincipiosDatos where
  licitudYLealtad : Bool
  finalidadEspecifica : Bool
  proporcionalidadYMinimizacion : Bool
  seguridadYConfidencialidad : Bool
  deriving Repr, DecidableEq, BEq

def cumplePrincipiosArt3 (c : CumplimientoPrincipiosDatos) : Bool :=
  c.licitudYLealtad && c.finalidadEspecifica &&
  c.proporcionalidadYMinimizacion && c.seguridadYConfidencialidad

-- ============================================================================
-- Art. 4° (Ley 19.628) y Arts. 12°-13° (Ley 21.719): Bases de licitud
-- ============================================================================

def refArt4_19628 : ReferenciaBCN := refLey19628 "4"
def refArt12_21719 : ReferenciaBCN := refLey21719 "12"
def refArt13_21719 : ReferenciaBCN := refLey21719 "13"

inductive BaseLicitudDatos where
  | consentimientoTitular
  | obligacionLegal
  | ejecucionContrato
  | interesLegitimo
  | interesVital
  deriving Repr, DecidableEq, BEq

def esTratamientoLicitoArt12_13 (base : Option BaseLicitudDatos) : Bool :=
  base.isSome

-- ============================================================================
-- Art. 16° (Ley 21.719): Régimen reforzado de datos sensibles
-- ============================================================================

def refArt16_21719 : ReferenciaBCN := refLey21719 "16"

structure SolicitudTratamientoSensible where
  categoria : CategoriaDatoPersonal
  consentimientoExpresoTitular : Bool
  autorizacionLegalExpresa : Bool
  deriving Repr, DecidableEq, BEq

def esLicitoTratamientoSensibleArt16 (s : SolicitudTratamientoSensible) : Bool :=
  if esDatoSensible s.categoria then
    s.consentimientoExpresoTitular || s.autorizacionLegalExpresa
  else
    true

theorem art16_dato_biometrico_sin_consentimiento_ni_ley_ilicito :
    esLicitoTratamientoSensibleArt16
      { categoria := .sensibleBiometrico
        consentimientoExpresoTitular := false
        autorizacionLegalExpresa := false } = false := by
  rfl

-- ============================================================================
-- Arts. 5°-11° (Ley 21.719): Derechos ARCO+ y plazo de respuesta (30 días corridos)
-- ============================================================================

def refArt5_21719 : ReferenciaBCN := refLey21719 "5"
def refArt11_21719 : ReferenciaBCN := refLey21719 "11"

inductive DerechoTitularARCO where
  | acceso
  | rectificacion
  | supresion
  | oposicion
  | portabilidad
  | bloqueo
  deriving Repr, DecidableEq, BEq

def plazoRespuestaARCO_DiasCorridos : Nat := 30

def esOportunaRespuestaARCO (diasCorridos : Nat) (prorrogadoComplejidad : Bool) : Bool :=
  let limite := if prorrogadoComplejidad then 60 else plazoRespuestaARCO_DiasCorridos
  diasCorridos <= limite

theorem art11_respuesta_dia_31_sin_prorroga_extemporanea :
    esOportunaRespuestaARCO 31 false = false := by
  rfl

-- ============================================================================
-- Art. 14° ter (Ley 21.719): Notificación de brechas de seguridad
-- ============================================================================

def refArt14Ter_21719 : ReferenciaBCN := refLey21719 "14 ter"

def requiereNotificarAgenciaBrecha (afectaDatosPersonales : Bool) (riesgoDerechosTitulares : Bool) : Bool :=
  afectaDatosPersonales && riesgoDerechosTitulares

-- ============================================================================
-- Art. 27° (Ley 21.719): Transferencia internacional de datos
-- ============================================================================

def refArt27_21719 : ReferenciaBCN := refLey21719 "27"

structure TransferenciaInternacionalDatos where
  paisDestinoNivelAdecuado : Bool
  clausulasContractualesTipoOGarantias : Bool
  consentimientoExpresoEspecifico : Bool
  deriving Repr, DecidableEq, BEq

def esLicitaTransferenciaInternacionalArt27 (t : TransferenciaInternacionalDatos) : Bool :=
  t.paisDestinoNivelAdecuado ||
  t.clausulasContractualesTipoOGarantias ||
  t.consentimientoExpresoEspecifico

theorem art27_transferencia_sin_nivel_garantias_ni_consentimiento_ilicita :
    esLicitaTransferenciaInternacionalArt27
      { paisDestinoNivelAdecuado := false
        clausulasContractualesTipoOGarantias := false
        consentimientoExpresoEspecifico := false } = false := by
  rfl

-- ============================================================================
-- Arts. 34°-35° (Ley 21.719): Clasificación de infracciones y multas máximas (UTM)
-- ============================================================================

def refArt34_21719 : ReferenciaBCN := refLey21719 "34"
def refArt35_21719 : ReferenciaBCN := refLey21719 "35"

inductive GravedadInfraccionDatos where
  | leve
  | grave
  | gravisima
  deriving Repr, DecidableEq, BEq

def multaMaximaUTMArt35 : GravedadInfraccionDatos → Nat
  | .leve => 5000
  | .grave => 10000
  | .gravisima => 20000

theorem art35_multa_gravisima_doble_que_grave :
    multaMaximaUTMArt35 .gravisima = 2 * multaMaximaUTMArt35 .grave := by
  rfl

end LeyChilena.Leyes.DatosPersonales

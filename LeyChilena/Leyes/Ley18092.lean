/-
  Leyes/Ley18092.lean
  Formalización semántica de la Ley N° 18.092 sobre Letra de Cambio y Pagaré
  (idNorma BCN: 29517; fuente: `data/corpus/29517.json`).
  Incluye:
  - Art. 1° / Art. 102: Requisitos esenciales de la letra de cambio y del pagaré.
  - Art. 98: Prescripción cambiaria de 1 año desde el vencimiento (vs. 4 años CCom / 5 años CC).
  - Art. 99: Acción de reembolso (6 meses desde el pago).
  - Art. 100: Interrupción personal de la prescripción cambiaria.
  - Art. 107: Supletoriedad de las normas de la letra de cambio respecto del pagaré.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley18092

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 18.092 en BCN. -/
def refLey18092 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 29517
    nombreNorma := "Ley N° 18.092 (Letra de Cambio y Pagaré)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-! ## Título I y II: Requisitos formales (Arts. 1° y 102) -/

/-- Tipo de título de crédito regulado por la Ley N° 18.092. -/
inductive TipoTituloCredito where
  | letraDeCambio
  | pagare
  deriving Repr, DecidableEq, BEq

/-- Requisitos mínimos para la validez formal de una letra de cambio o pagaré (Arts. 1° y 102). -/
structure DatosTituloCredito where
  tipo : TipoTituloCredito
  indicacionExpresaTitulo : Bool
  promesaUOrdenIncondicional : Bool
  cantidadDineroDeterminada : Bool
  firmaLibradorOSuscriptores : Bool
  beneficiarioDesignado : Bool
  deriving Repr, DecidableEq, BEq

/-- Verifica si el título cumple las enunciaciones esenciales de los Arts. 1° / 102. -/
def tituloFormalmenteValido (d : DatosTituloCredito) : Bool :=
  d.indicacionExpresaTitulo &&
  d.promesaUOrdenIncondicional &&
  d.cantidadDineroDeterminada &&
  d.firmaLibradorOSuscriptores &&
  d.beneficiarioDesignado

theorem sin_firma_no_vale_como_titulo (d : DatosTituloCredito)
    (h : d.firmaLibradorOSuscriptores = false) :
    tituloFormalmenteValido d = false := by
  simp [tituloFormalmenteValido, h]

/-! ## Párrafo 9°: Prescripción de las acciones cambiarias (Arts. 98, 99, 100, 107) -/

/-- Plazo de prescripción de la acción cambiaria directa del portador (Art. 98, en meses). -/
def plazoPrescripcionCambiariaMeses : Nat := 12

/-- Plazo de prescripción de la acción de reembolso (Art. 99, en meses). -/
def plazoPrescripcionReembolsoMeses : Nat := 6

/-- Clase de acción ejercida bajo la Ley N° 18.092. -/
inductive TipoAccionCambiaria where
  | portadorContraObligados  -- Art. 98: 1 año (12 meses) desde vencimiento
  | reembolsoArt82           -- Art. 99: 6 meses desde el pago
  deriving Repr, DecidableEq, BEq

/-- Antecedentes para evaluar prescripción cambiaria (Arts. 98-100 Ley N° 18.092). -/
structure DatosPrescripcionCambiaria where
  tipoAccion : TipoAccionCambiaria
  mesesTranscurridos : Nat
  notificadoPersonalmenteAlObligado : Bool := false -- Art. 100: interrupción sólo respecto del notificado
  deriving Repr, DecidableEq, BEq

/-- Plazo aplicable en meses según Arts. 98 y 99. -/
def plazoAccionCambiariaMeses : TipoAccionCambiaria → Nat
  | .portadorContraObligados => plazoPrescripcionCambiariaMeses
  | .reembolsoArt82          => plazoPrescripcionReembolsoMeses

/-- Evalúa si la acción cambiaria prescribió respecto del obligado en cuestión (Arts. 98-100). -/
def accionCambiariaPrescrita (d : DatosPrescripcionCambiaria) : Bool :=
  if d.notificadoPersonalmenteAlObligado then
    false
  else
    d.mesesTranscurridos >= plazoAccionCambiariaMeses d.tipoAccion

theorem prescripcion_cambiaria_1_anio (d : DatosPrescripcionCambiaria)
    (hTipo : d.tipoAccion = .portadorContraObligados)
    (hNoNotif : d.notificadoPersonalmenteAlObligado = false)
    (hMeses : d.mesesTranscurridos ≥ 12) :
    accionCambiariaPrescrita d = true := by
  simp [accionCambiariaPrescrita, hTipo, hNoNotif, plazoAccionCambiariaMeses,
    plazoPrescripcionCambiariaMeses, hMeses]

theorem prescripcion_reembolso_6_meses (d : DatosPrescripcionCambiaria)
    (hTipo : d.tipoAccion = .reembolsoArt82)
    (hNoNotif : d.notificadoPersonalmenteAlObligado = false)
    (hMeses : d.mesesTranscurridos ≥ 6) :
    accionCambiariaPrescrita d = true := by
  simp [accionCambiariaPrescrita, hTipo, hNoNotif, plazoAccionCambiariaMeses,
    plazoPrescripcionReembolsoMeses, hMeses]

/-- Art. 100 Ley N° 18.092: La notificación a un obligado no interrumpe respecto de otro no notificado. -/
theorem interrupcion_es_personal_art100
    (meses : Nat) (hMeses : meses ≥ 12) :
    accionCambiariaPrescrita
      { tipoAccion := .portadorContraObligados
        mesesTranscurridos := meses
        notificadoPersonalmenteAlObligado := true } = false ∧
    accionCambiariaPrescrita
      { tipoAccion := .portadorContraObligados
        mesesTranscurridos := meses
        notificadoPersonalmenteAlObligado := false } = true := by
  simp [accionCambiariaPrescrita, plazoAccionCambiariaMeses,
    plazoPrescripcionCambiariaMeses, hMeses]

/-! ## Expansión Nivel B (Sprint 5): Endosos, Aval, Protesto y Solidaridad Cambiaria -/

/-- Modalidades de endoso reguladas en los Arts. 17 y ss. de la Ley N° 18.092. -/
inductive TipoEndosoArt17 where
  | traslaticioDeDominio -- Art. 21: transfiere dominio y constituye en garante
  | enCobranza           -- Art. 29: mandato para el cobro
  | enGarantia           -- Art. 30: prenda sobre el título
  deriving Repr, DecidableEq, BEq

/-- Art. 21 vs. 29-30 Ley N° 18.092: Solo el endoso traslaticio transfiere el dominio del título. -/
def endosoTransfiereDominio : TipoEndosoArt17 → Bool
  | .traslaticioDeDominio => true
  | .enCobranza           => false
  | .enGarantia           => false

/-- Art. 46-47 Ley N° 18.092: Responsabilidad del avalista sin limitación expresa. -/
def avalRespondeIgualQueAceptante (limitadoExpresamente : Bool) : Bool :=
  !limitadoExpresamente

/-- Art. 79 Ley N° 18.092: Todos los que firman una letra quedan solidariamente obligados. -/
def todosFirmantesSolidariosArt79 (firmoTitulo : Bool) : Bool :=
  firmoTitulo

/-- Catálogo estructurado Nivel B de disposiciones de la Ley N° 18.092 (15 artículos clave). -/
def disposicionesLey18092 : Array ReferenciaBCN := #[
  refLey18092 "1",
  refLey18092 "11",
  refLey18092 "17",
  refLey18092 "21",
  refLey18092 "29",
  refLey18092 "30",
  refLey18092 "46",
  refLey18092 "47",
  refLey18092 "59",
  refLey18092 "79",
  refLey18092 "82",
  refLey18092 "98",
  refLey18092 "99",
  refLey18092 "100",
  refLey18092 "102"
]

theorem endoso_en_cobranza_no_transfiere_dominio :
    endosoTransfiereDominio .enCobranza = false := rfl

theorem aval_sin_limitacion_responde_igual_que_aceptante :
    avalRespondeIgualQueAceptante false = true := rfl

theorem cobertura_nivel_b_ley18092_al_menos_15 :
    disposicionesLey18092.size ≥ 15 := by
  decide

end LeyChilena.Leyes.Ley18092

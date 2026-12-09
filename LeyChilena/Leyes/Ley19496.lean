/-
  Leyes/Ley19496.lean
  Formalización de disposiciones clave de la Ley N° 19.496 sobre Protección de los
  Derechos de los Consumidores:
  - idNorma BCN original: 61438 (consistente con `LeyChilena.Catalogo.refLey19496`).
  - Texto refundido, coordinado y sistematizado vigente en `legalize-cl`: `CL-1160403.md`
    (DFL 3, idNorma BCN: 1160403).
  Incluye:
  - Art. 16: Nulidad de cláusulas abusivas en contratos de adhesión (letras a) a h)).
  - Art. 21: Garantía legal de 6 meses (Ley N° 21.398), prevalencia de garantía mayor y perecibles.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley19496

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 19.496 en BCN (idNorma base 61438; texto refundido 1160403). -/
def refLey19496 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 61438
    nombreNorma := "Ley N° 19.496 (Protección de los Derechos de los Consumidores)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-! ## Título II, Párrafo 4°: Normas de equidad en contratos de adhesión (Art. 16) -/

/-- Causales de abusividad en contratos de adhesión enumeradas en el Art. 16 Ley N° 19.496. -/
inductive CausalClausulaAbusiva where
  | modificacionOSuspensionUnilateral   -- Letra a)
  | incrementoPrecioNoAceptableSeparado -- Letra b)
  | erroresAdministrativosACargoConsumidor -- Letra c)
  | inversionCargaPrueba                -- Letra d)
  | limitacionAbsolutaResponsabilidad   -- Letra e)
  | espaciosEnBlancoSinInutilizar       -- Letra f)
  | desequilibrioImportanteBuenaFe      -- Letra g)
  | limitacionMediosEjercicioDerechos   -- Letra h)
  | clausulaValida
  deriving Repr, DecidableEq, BEq

/-- Antecedentes de una estipulación en contrato de adhesión (Art. 16 Ley N° 19.496). -/
structure DatosClausulaAdhesion where
  esContratoAdhesion : Bool := true
  causal : CausalClausulaAbusiva
  excepcionVentaADistanciaComprador : Bool := false  -- Salvedad letra a) para el comprador
  prestacionAdicionalSeparada : Bool := false       -- Salvedad letra b)
  revisadoYAutorizadoPorOrganoAdmin : Bool := false -- Presunción de buena fe letra g)
  deriving Repr, DecidableEq, BEq

/--
  Art. 16 Ley N° 19.496:
  Determina si una cláusula de un contrato de adhesión es abusiva (y, por tanto,
  "no producirá efecto alguno").
-/
def esClausulaAbusivaArt16 (d : DatosClausulaAdhesion) : Bool :=
  if !d.esContratoAdhesion then
    false
  else
    match d.causal with
    | .clausulaValida => false
    | .modificacionOSuspensionUnilateral => !d.excepcionVentaADistanciaComprador
    | .incrementoPrecioNoAceptableSeparado => !d.prestacionAdicionalSeparada
    | .desequilibrioImportanteBuenaFe => !d.revisadoYAutorizadoPorOrganoAdmin
    | _ => true

/-- Una cláusula abusiva en contrato de adhesión no produce efecto alguno (Art. 16). -/
def clausulaProduceEfecto (d : DatosClausulaAdhesion) : Bool :=
  !esClausulaAbusivaArt16 d

theorem inversion_carga_prueba_sin_efecto (d : DatosClausulaAdhesion)
    (hAdh : d.esContratoAdhesion = true)
    (hCausal : d.causal = .inversionCargaPrueba) :
    clausulaProduceEfecto d = false := by
  simp [clausulaProduceEfecto, esClausulaAbusivaArt16, hAdh, hCausal]

theorem limitacion_absoluta_responsabilidad_sin_efecto (d : DatosClausulaAdhesion)
    (hAdh : d.esContratoAdhesion = true)
    (hCausal : d.causal = .limitacionAbsolutaResponsabilidad) :
    clausulaProduceEfecto d = false := by
  simp [clausulaProduceEfecto, esClausulaAbusivaArt16, hAdh, hCausal]

/-! ## Título II, Párrafo 5°: Garantía legal de 6 meses (Art. 21) -/

/-- Plazo general desde la recepción para compras a partir del 24 de marzo de 2022
    (Ley N° 21.398, art. quinto transitorio). Para otras fechas consultar `ley19496-art21`. -/
def plazoGarantiaLegalMeses : Nat := 6

/-- Plazo máximo supletorio en días para productos perecibles (Art. 21 inc. 6°). -/
def plazoMaximoPereciblesDias : Nat := 7

/--
  Art. 21 inc. 1° parte final:
  "Si el producto se hubiere vendido con determinada garantía, prevalecerá el plazo
  por el cual ésta se extendió, si fuere mayor."
-/
def plazoEfectivoGarantiaMeses (garantiaVoluntariaMeses : Option Nat) : Nat :=
  match garantiaVoluntariaMeses with
  | some m => max plazoGarantiaLegalMeses m
  | none   => plazoGarantiaLegalMeses

/-- Antecedentes para verificar la vigencia de la garantía legal del Art. 21 Ley N° 19.496. -/
structure DatosGarantiaLegal where
  mesesDesdeRecepcion : Nat
  diasDesdeRecepcion : Nat
  deterioroImputableAConsumidor : Bool := false
  garantiaVoluntariaMeses : Option Nat := none
  esProductoPerecible : Bool := false
  plazoImpresoPerecibleDias : Option Nat := none
  deriving Repr, DecidableEq, BEq

/--
  Art. 21 Ley N° 19.496:
  Verifica si el consumidor está dentro de plazo y sin deterioro imputable para ejercer
  los derechos de garantía legal (reparación, reposición o devolución).
-/
def garantiaLegalVigente (d : DatosGarantiaLegal) : Bool :=
  if d.deterioroImputableAConsumidor then
    false
  else if d.esProductoPerecible then
    let topeDias :=
      match d.plazoImpresoPerecibleDias with
      | some p => min p plazoMaximoPereciblesDias
      | none   => plazoMaximoPereciblesDias
    d.diasDesdeRecepcion <= topeDias
  else
    d.mesesDesdeRecepcion <= plazoEfectivoGarantiaMeses d.garantiaVoluntariaMeses

theorem garantia_legal_minimo_6_meses (g : Option Nat) :
    plazoEfectivoGarantiaMeses g ≥ 6 := by
  cases g <;> simp [plazoEfectivoGarantiaMeses, plazoGarantiaLegalMeses] <;> omega

theorem garantia_voluntaria_mayor_prevalece (m : Nat) (h : m > 6) :
    plazoEfectivoGarantiaMeses (some m) = m := by
  simp [plazoEfectivoGarantiaMeses, plazoGarantiaLegalMeses]
  omega

theorem deterioro_imputable_excluye_garantia (d : DatosGarantiaLegal)
    (hDet : d.deterioroImputableAConsumidor = true) :
    garantiaLegalVigente d = false := by
  simp [garantiaLegalVigente, hDet]

/-! ## Nivel B: Cobertura Integral de la Ley N° 19.496 (Arts. 1, 3, 4, 19, 20, 24, 26) -/

/-- Art. 1° N° 1 y 2 Ley N° 19.496: Calificación de relación de consumo (consumidor final vs proveedor habitual). -/
structure DatosRelacionConsumoArt1 where
  adquiereComoDestinatarioFinal : Bool
  proveedorHabitualConTarifa : Bool
  actoOneroso : Bool := true
  deriving Repr, DecidableEq, BEq

def configuraRelacionConsumoArt1 (d : DatosRelacionConsumoArt1) : Bool :=
  d.adquiereComoDestinatarioFinal && d.proveedorHabitualConTarifa && d.actoOneroso

def refLPC_Art1 : ReferenciaBCN := refLey19496 "1"

theorem art1_requiere_destinatario_final (d : DatosRelacionConsumoArt1)
    (hNoFinal : d.adquiereComoDestinatarioFinal = false) :
    configuraRelacionConsumoArt1 d = false := by
  simp [configuraRelacionConsumoArt1, hNoFinal]

/-- Art. 3° y Art. 4° Ley N° 19.496: Derechos básicos e irrenunciabilidad anticipada. -/
inductive DerechoBasicoConsumidorArt3 where
  | libreEleccionBienOServicio     -- Letra a)
  | informacionVerazYOportuna      -- Letra b)
  | noDiscriminacionArbitraria     -- Letra c)
  | seguridadEnConsumo             -- Letra d)
  | reparacionEIndemnizacion       -- Letra e)
  | educacionParaConsumo           -- Letra f)
  | retractoComprasADistanciaArt3bis -- Art. 3 bis (10 días)
  deriving Repr, DecidableEq, BEq

def plazoRetractoDistanciaDiasArt3bis : Nat := 10
def derechosConsumidorIrrenunciablesArt4 (_ : DerechoBasicoConsumidorArt3) : Bool := true

def refLPC_Art3 : ReferenciaBCN := refLey19496 "3"
def refLPC_Art4 : ReferenciaBCN := refLey19496 "4"

theorem art4_derechos_irrenunciables (der : DerechoBasicoConsumidorArt3) :
    derechosConsumidorIrrenunciablesArt4 der = true := rfl

/-- Art. 19 Ley N° 19.496: Reposición, bonificación o devolución por diferencia de contenido neto. -/
def procedeReclamoContenidoNetoArt19 (cantidadEntregada cantidadIndicada : Nat) : Bool :=
  cantidadEntregada < cantidadIndicada

def refLPC_Art19 : ReferenciaBCN := refLey19496 "19"

/-- Art. 20 Ley N° 19.496: Causales de garantía legal y derecho a la triple opción del consumidor. -/
inductive CausalGarantiaArt20 where
  | incumpleNormasSeguridadCalidad -- Letra a)
  | defectoMaterialesOElaboracion  -- Letra b)
  | noAptoParaUsoNormaONatural     -- Letra c)
  | diferenciaSustanciasOElementos -- Letra d)
  | deficienciaQueImpideUsoNormal  -- Letra e)
  | viciosOcultos                  -- Letra f)
  | reincidenciaFallaTrasReparacion -- Letra g)
  deriving Repr, DecidableEq, BEq

inductive OpcionGarantiaArt20 where
  | reparacionGratuita
  | reposicionProducto
  | devolucionCantidadPagada
  deriving Repr, DecidableEq, BEq

def consumidorEligeOpcionArt20 (_ : CausalGarantiaArt20) (_ : OpcionGarantiaArt20) : Bool := true
def refLPC_Art20 : ReferenciaBCN := refLey19496 "20"

theorem art20_consumidor_elige_triple_opcion (c : CausalGarantiaArt20) (o : OpcionGarantiaArt20) :
    consumidorEligeOpcionArt20 c o = true := rfl

/-- Art. 24 Ley N° 19.496: Multas infraccionales (tope general 300 UTM; agravadas 1.500 UTM). -/
def multaMaximaGeneralUTMLey19496Art24 : Nat := 300
def multaMaximaAgravadaUTMLey19496Art24 : Nat := 1500

def multaDentroRangoArt24 (esInfraccionAgravada : Bool) (utm : Nat) : Bool :=
  let tope := if esInfraccionAgravada then multaMaximaAgravadaUTMLey19496Art24 else multaMaximaGeneralUTMLey19496Art24
  utm <= tope

def refLPC_Art24 : ReferenciaBCN := refLey19496 "24" (some "1-2")

theorem art24_tope_multa_general_300_utm (u : Nat) (h : u > 300) :
    multaDentroRangoArt24 false u = false := by
  have hnot : ¬ (u ≤ 300) := by omega
  simp [multaDentroRangoArt24, multaMaximaGeneralUTMLey19496Art24, hnot]

/-- Art. 26 Ley N° 19.496 (modificado por Ley N° 21.081): Prescripción infraccional de 2 años. -/
def plazoPrescripcionInfraccionalMesesArt26 : Nat := 24

def accionInfraccionalPrescritaArt26 (mesesDesdeCesacion : Nat) (suspendidaPorSernac : Bool) : Bool :=
  !suspendidaPorSernac && mesesDesdeCesacion >= plazoPrescripcionInfraccionalMesesArt26

def refLPC_Art26 : ReferenciaBCN := refLey19496 "26" (some "1-2")

theorem art26_prescripcion_2_anios_ley21081 (m : Nat) (h : m ≥ 24) :
    accionInfraccionalPrescritaArt26 m false = true := by
  simp [accionInfraccionalPrescritaArt26, plazoPrescripcionInfraccionalMesesArt26, h]

/-- Catálogo estructurado de disposiciones Nivel B de la Ley N° 19.496. -/
def catalogoDisposicionesLey19496 : List ReferenciaBCN :=
  [ refLPC_Art1, refLPC_Art3, refLPC_Art4, refLey19496 "16"
  , refLPC_Art19, refLPC_Art20, refLey19496 "21", refLPC_Art24, refLPC_Art26
  ]

end LeyChilena.Leyes.Ley19496

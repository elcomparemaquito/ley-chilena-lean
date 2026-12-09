/-
  Codigos/CodigoCivil.lean
  Formalización de artículos del Título Preliminar y Libro I del Código Civil de Chile
  (DFL 1, 2000, Ministerio de Justicia; idNorma BCN: 172986; fuente: legalize-cl `CL-172986.md`).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Constitucion.CPR

namespace LeyChilena.Codigos.CodigoCivil

open LeyChilena.Kernel

/-- Referencia oficial al Código Civil en BCN. -/
def refCC (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 172986
    nombreNorma := "Código Civil"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/--
  Art. 14 del Código Civil: Territorialidad de la ley.
  "La ley es obligatoria para todos los habitantes de la República, inclusos los extranjeros."
-/
def aplicaLeyChilena (p : Persona) : Bool :=
  p.domicilioEnChile

/--
  Art. 26 del Código Civil: Clasificación etaria de las personas naturales.
  Texto vigente: "Llámase infante o niño todo el que no ha cumplido siete años;
  impúber, el varón que no ha cumplido catorce años y la mujer que no ha cumplido doce;
  adulto, el que ha dejado de ser impúber; mayor de edad, o simplemente mayor,
  el que ha cumplido dieciocho años; y menor de edad, o simplemente menor,
  el que no ha llegado a cumplirlos."
-/
inductive CategoriaEdad where
  | infante
  | impuber
  | menorAdulto
  | mayorDeEdad
  deriving Repr, DecidableEq, BEq

/-- Clasificación según el texto vigente del Art. 26 CC. -/
def clasificarEdad (edad : Nat) (esMujer : Bool) : CategoriaEdad :=
  let edadPubertad := if esMujer then 12 else 14
  if edad >= 18 then .mayorDeEdad
  else if edad >= edadPubertad then .menorAdulto
  else if edad >= 7 then .impuber
  else .infante

/-- Art. 26 CC: Toda persona con 18 años o más es mayor de edad, sin distinción de sexo. -/
theorem mayoria_edad_a_los_18 (edad : Nat) (esMujer : Bool) (h : edad ≥ 18) :
    clasificarEdad edad esMujer = .mayorDeEdad := by
  simp [clasificarEdad, h]

/-- Unidad temporal en que puede estar expresado un plazo legal. -/
inductive UnidadPlazo where
  | horas
  | dias
  | meses
  | anos
  deriving Repr, DecidableEq, BEq

/--
  Art. 48 del Código Civil:
  "Todos los plazos de días, meses o años de que se haga mención en las leyes o en los
  decretos del Presidente de la República, de los tribunales o juzgados, se entenderá que
  han de ser completos; y correrán además hasta la medianoche del último día del plazo."
  Nótese que el Art. 48 no contempla regla general para plazos de horas.
-/
def reglaPlazosArt48 : ReglaDerrotable UnidadPlazo String :=
  { referencia := refCC "48" (some "1")
    condicionBase := fun u => u != .horas
    excepciones := []
    consecuencia := fun _ => "Plazo completo hasta la medianoche del último día" }

/-- Contexto de cómputo de un plazo legal (ámbito general vs. procedimiento especial). -/
inductive AmbitoPlazo where
  | civilGeneral
  | administrativo
  | judicial
  deriving Repr, DecidableEq, BEq

/--
  Art. 50 del Código Civil: Regla supletoria general de cómputo de plazos en días.
  "En los plazos que se señalaren en las leyes, o en los decretos del Presidente
  de la República, o de los tribunales o juzgados, se comprenderán aun los días feriados;
  a menos que el plazo señalado sea de días útiles, expresándose así..."
-/
def reglaPlazoCivil : ReglaDerrotable AmbitoPlazo TipoDias :=
  { referencia := refCC "50"
    condicionBase := fun _ => true
    excepciones := []
    consecuencia := fun _ => .corridos }

/--
  Art. 56 del Código Civil:
  "Son chilenos los que la Constitución del Estado declara tales. Los demás son extranjeros."
-/
def esChilenoSegunCC (d : LeyChilena.Constitucion.DatosNacionalidad) : Bool :=
  LeyChilena.Constitucion.esChileno d

/-! ## Título Preliminar: Promulgación, publicación y conocimiento de la ley (Arts. 6-8) -/

/-- Datos para evaluar la obligatoriedad y vigencia de una ley según Arts. 6 y 7 CC. -/
structure EstadoPromulgacionLey where
  promulgada : Bool
  publicadaEnDiarioOficial : Bool
  fechaPublicacion : Fecha
  reglaEspecialVigencia : Option Fecha := none
  fechaConsulta : Fecha
  deriving Repr, DecidableEq, BEq

/--
  Arts. 6 y 7 del Código Civil:
  La ley obliga una vez promulgada y publicada en el Diario Oficial, rigiendo desde
  la fecha de su publicación salvo regla especial de entrada en vigencia (Art. 7 inc. 3°).
-/
def leyObliga (e : EstadoPromulgacionLey) : Bool :=
  if e.promulgada && e.publicadaEnDiarioOficial then
    match e.reglaEspecialVigencia with
    | some fechaVigencia => Fecha.le fechaVigencia e.fechaConsulta
    | none => Fecha.le e.fechaPublicacion e.fechaConsulta
  else
    false

/--
  Art. 8 del Código Civil:
  "Nadie podrá alegar ignorancia de la ley después que ésta haya entrado en vigencia."
-/
def alegacionIgnoranciaAdmisible (e : EstadoPromulgacionLey) : Bool :=
  !leyObliga e

/-- Art. 6 CC: Una ley no promulgada no obliga. -/
theorem ley_no_promulgada_no_obliga (e : EstadoPromulgacionLey) (h : e.promulgada = false) :
    leyObliga e = false := by
  simp [leyObliga, h]

/-- Art. 6-7 CC: Una ley no publicada en el Diario Oficial no obliga. -/
theorem ley_no_publicada_no_obliga (e : EstadoPromulgacionLey)
    (h : e.publicadaEnDiarioOficial = false) :
    leyObliga e = false := by
  simp [leyObliga, h]

/-- Art. 8 CC: Si la ley está vigente y obliga, no es admisible alegar ignorancia. -/
theorem nadie_alega_ignorancia_ley_vigente (e : EstadoPromulgacionLey)
    (h : leyObliga e = true) :
    alegacionIgnoranciaAdmisible e = false := by
  simp [alegacionIgnoranciaAdmisible, h]

/-! ## Libro IV: Capacidad de ejercicio e incapacidades (Art. 1447) -/

/-- Grados de capacidad de ejercicio según el Art. 1447 del Código Civil. -/
inductive NivelCapacidad where
  | plenamenteCapaz
  | incapazRelativo
  | incapazAbsoluto
  deriving Repr, DecidableEq, BEq

/-- Antecedentes de una persona natural relevantes para el Art. 1447 CC. -/
structure DatosCapacidad where
  edad : Nat
  esMujer : Bool := false
  esDemente : Bool := false
  esSordoNoSeDaAEntender : Bool := false
  disipadorInterdicto : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 1447 del Código Civil:
  - Absolutamente incapaces: dementes, impúberes y sordos o sordomudos que no pueden
    darse a entender claramente.
  - Relativamente incapaces: menores adultos y disipadores bajo interdicción.
-/
def clasificarCapacidadArt1447 (d : DatosCapacidad) : NivelCapacidad :=
  let catEdad := clasificarEdad d.edad d.esMujer
  if d.esDemente || d.esSordoNoSeDaAEntender ||
      catEdad == .infante || catEdad == .impuber then
    .incapazAbsoluto
  else if catEdad == .menorAdulto || d.disipadorInterdicto then
    .incapazRelativo
  else
    .plenamenteCapaz

/-- Art. 1447 inc. 1° CC: Los actos de los absolutamente incapaces no producen obligaciones naturales. -/
def produceObligacionNatural : NivelCapacidad → Bool
  | .incapazAbsoluto => false
  | .incapazRelativo => true
  | .plenamenteCapaz => true

/-- Art. 1447 inc. 1° CC: Los actos de los absolutamente incapaces no admiten caución. -/
def admiteCaucion : NivelCapacidad → Bool
  | .incapazAbsoluto => false
  | .incapazRelativo => true
  | .plenamenteCapaz => true

theorem incapaz_absoluto_sin_obligacion_natural :
    produceObligacionNatural .incapazAbsoluto = false := rfl

theorem incapaz_absoluto_no_admite_caucion :
    admiteCaucion .incapazAbsoluto = false := rfl

/-- Todo infante (menor de 7 años) es absolutamente incapaz según Art. 1447 CC. -/
theorem infante_es_incapaz_absoluto (d : DatosCapacidad) (h : d.edad < 7) :
    clasificarCapacidadArt1447 d = .incapazAbsoluto := by
  have h1 : ¬ (d.edad ≥ 18) := by omega
  have h2 : ¬ (d.edad ≥ (if d.esMujer then 12 else 14)) := by
    cases d.esMujer <;> simp <;> omega
  have h3 : ¬ (d.edad ≥ 7) := by omega
  have hcat : clasificarEdad d.edad d.esMujer = .infante := by
    simp [clasificarEdad, h1, h2, h3]
  have heq : (CategoriaEdad.infante == CategoriaEdad.infante) = true := rfl
  simp [clasificarCapacidadArt1447, hcat, heq]

/-! ## Libro IV: Prescripción extintiva de las acciones (Arts. 2514 y 2515) -/

/-- Clasificación de las acciones personales según el Art. 2515 del Código Civil. -/
inductive TipoAccionCivil where
  | ordinaria
  | ejecutiva
  deriving Repr, DecidableEq, BEq

/-- Plazo general de prescripción en años según Art. 2515 inc. 1° CC (5 ordinarias, 3 ejecutivas). -/
def plazoPrescripcionCivilAnios : TipoAccionCivil → Nat
  | .ordinaria => 5
  | .ejecutiva => 3

/-- Estado de una acción civil respecto del cómputo de prescripción (Art. 2514-2515 CC). -/
structure EstadoAccionCivil where
  tipo : TipoAccionCivil
  aniosDesdeExigibilidad : Nat
  ejercida : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 2515 inc. 2° CC:
  La acción ejecutiva dura 3 años como tal; luego se convierte en ordinaria y dura otros 2 años
  (total 5 años desde la exigibilidad).
-/
def accionEjecutivaVigente (aniosDesdeExigibilidad : Nat) : Bool :=
  aniosDesdeExigibilidad < 3

/-- Una acción ejecutiva convertida en ordinaria subsiste entre los 3 y los 5 años. -/
def accionOrdinariaConvertidaVigente (aniosDesdeExigibilidad : Nat) : Bool :=
  3 <= aniosDesdeExigibilidad && aniosDesdeExigibilidad < 5

/-- Art. 2514 y 2515 CC: Extinción total de la acción ordinaria (o convertida) a los 5 años. -/
def accionPrescritaCC (e : EstadoAccionCivil) : Bool :=
  !e.ejercida && e.aniosDesdeExigibilidad >= 5

theorem prescripcion_ordinaria_5_anios (e : EstadoAccionCivil)
    (hNoEj : e.ejercida = false) (hAnios : e.aniosDesdeExigibilidad ≥ 5) :
    accionPrescritaCC e = true := by
  simp [accionPrescritaCC, hNoEj, hAnios]

theorem ejecutiva_convertida_a_los_3_anios (anios : Nat)
    (hMin : 3 ≤ anios) (hMax : anios < 5) :
    accionEjecutivaVigente anios = false ∧ accionOrdinariaConvertidaVigente anios = true := by
  simp [accionEjecutivaVigente, accionOrdinariaConvertidaVigente, hMin, hMax]

/-! ## Nivel B: Cobertura Integral del Código Civil (Arts. 1, 9, 19-24, 49, 1445, 1545-1546, 1681-1683, 1866, 2472, 2492, 2509, 2520) -/

/-- Art. 1° CC: Definición legal de ley (declaración de la voluntad soberana que manda, prohíbe o permite). -/
inductive ModalidadLeyArt1 where
  | imperativa -- manda
  | prohibitiva -- prohíbe
  | permisiva  -- permite
  deriving Repr, DecidableEq, BEq

def refCC_Art1 : ReferenciaBCN := refCC "1"

/-- Art. 9° CC: Irretroactividad de la ley y efecto de las leyes interpretativas. -/
structure DatosVigenciaTemporalArt9 where
  esLeyInterpretativa : Bool := false
  hechoAnteriorAPublicacion : Bool
  tieneSentenciaEjecutoriada : Bool := false
  deriving Repr, DecidableEq, BEq

def leyAplicaAHechoArt9 (d : DatosVigenciaTemporalArt9) : Bool :=
  if !d.hechoAnteriorAPublicacion then true
  else d.esLeyInterpretativa && !d.tieneSentenciaEjecutoriada

def refCC_Art9 : ReferenciaBCN := refCC "9" (some "1-2")

theorem art9_no_retroactiva_por_defecto (d : DatosVigenciaTemporalArt9)
    (hAnt : d.hechoAnteriorAPublicacion = true)
    (hNoInterp : d.esLeyInterpretativa = false) :
    leyAplicaAHechoArt9 d = false := by
  simp [leyAplicaAHechoArt9, hAnt, hNoInterp]

/-- Arts. 19-24 CC: Elementos de interpretación de la ley. -/
inductive ElementoInterpretacionCC where
  | gramaticalLiteral     -- Art. 19 inc. 1°: sentido claro de la ley
  | historicoIntencion    -- Art. 19 inc. 2°: intención o espíritu claramente manifestado
  | sentidoNaturalYObvio  -- Art. 20: uso general de las palabras
  | sentidoTecnico        -- Art. 21: palabras técnicas de toda ciencia o arte
  | contextoLogico        -- Art. 22: correspondencia y armonía entre partes de la ley
  | favorableUOdioso      -- Art. 23: no influye para ampliar o restringir interpretación
  | espirituGeneralEquidad -- Art. 24: espíritu general de la legislación y equidad natural
  deriving Repr, DecidableEq, BEq

def interpretaSegunTenorClaroArt19 (tenorClaro : Bool) : ElementoInterpretacionCC :=
  if tenorClaro then .gramaticalLiteral else .historicoIntencion

def refCC_Art19 : ReferenciaBCN := refCC "19"
def refCC_Art20 : ReferenciaBCN := refCC "20"
def refCC_Art21 : ReferenciaBCN := refCC "21"
def refCC_Art22 : ReferenciaBCN := refCC "22"
def refCC_Art23 : ReferenciaBCN := refCC "23"
def refCC_Art24 : ReferenciaBCN := refCC "24"

theorem art19_tenor_claro_prevalece :
    interpretaSegunTenorClaroArt19 true = .gramaticalLiteral := rfl

/-- Art. 49 CC: Actos que deben ejecutarse en o dentro de cierto plazo corren hasta la medianoche. -/
def venceAMedianocheArt49 (hora24 : Nat) : Bool :=
  hora24 < 24

def refCC_Art49 : ReferenciaBCN := refCC "49"

/-- Art. 1445 CC: Cuatro requisitos copulativos de existencia y validez del acto o declaración de voluntad. -/
structure RequisitosActoArt1445 where
  legalmenteCapaz : Bool
  consienteSinVicio : Bool
  objetoLicito : Bool
  causaLicita : Bool
  deriving Repr, DecidableEq, BEq

def actoValidoArt1445 (r : RequisitosActoArt1445) : Bool :=
  r.legalmenteCapaz && r.consienteSinVicio && r.objetoLicito && r.causaLicita

def refCC_Art1445 : ReferenciaBCN := refCC "1445"

theorem art1445_requiere_cuatro_requisitos (r : RequisitosActoArt1445)
    (hValid : actoValidoArt1445 r = true) :
    r.legalmenteCapaz = true ∧ r.consienteSinVicio = true ∧
    r.objetoLicito = true ∧ r.causaLicita = true := by
  simp [actoValidoArt1445, Bool.and_eq_true] at hValid
  exact ⟨hValid.1.1.1, hValid.1.1.2, hValid.1.2, hValid.2⟩

/-- Art. 1545 CC: Fuerza obligatoria del contrato ("es una ley para los contratantes"). -/
structure DatosTerminacionContratoArt1545 where
  legalmenteCelebrado : Bool
  consentimientoMutuo : Bool := false
  causaLegalInvalidacion : Bool := false
  deriving Repr, DecidableEq, BEq

def puedeInvalidarseContratoArt1545 (d : DatosTerminacionContratoArt1545) : Bool :=
  !d.legalmenteCelebrado || d.consentimientoMutuo || d.causaLegalInvalidacion

def refCC_Art1545 : ReferenciaBCN := refCC "1545"

theorem art1545_no_revocable_unilateralmente (d : DatosTerminacionContratoArt1545)
    (hCel : d.legalmenteCelebrado = true)
    (hNoMut : d.consentimientoMutuo = false)
    (hNoCau : d.causaLegalInvalidacion = false) :
    puedeInvalidarseContratoArt1545 d = false := by
  simp [puedeInvalidarseContratoArt1545, hCel, hNoMut, hNoCau]

/-- Art. 1546 CC: Ejecución de buena fe e integración contractual. -/
def obligacionEmanteDeBuenaFeArt1546 (deNaturalezaObligacion porLey porCostumbre : Bool) : Bool :=
  deNaturalezaObligacion || porLey || porCostumbre

def refCC_Art1546 : ReferenciaBCN := refCC "1546"

/-- Arts. 1681, 1682 y 1683 CC: Nulidad absoluta vs relativa y prohibición de alegarla sabiendo el vicio. -/
inductive TipoNulidadCC where
  | absoluta
  | relativa
  deriving Repr, DecidableEq, BEq

inductive CausalVicioNulidad where
  | objetoOCausaIlicita
  | omisionSolemnidadNaturaleza
  | incapacidadAbsoluta
  | vicioConsentimientoOIncapacidadRelativa
  deriving Repr, DecidableEq, BEq

def clasificarNulidadArt1682 : CausalVicioNulidad → TipoNulidadCC
  | .vicioConsentimientoOIncapacidadRelativa => .relativa
  | _                                        => .absoluta

def plazoSaneamientoNulidadAbsolutaAniosArt1683 : Nat := 10

def puedeAlegarNulidadAbsolutaArt1683 (sabiaODebiaSaberVicio : Bool) (aniosTranscurridos : Nat) : Bool :=
  !sabiaODebiaSaberVicio && aniosTranscurridos < plazoSaneamientoNulidadAbsolutaAniosArt1683

def refCC_Art1681 : ReferenciaBCN := refCC "1681"
def refCC_Art1682 : ReferenciaBCN := refCC "1682"
def refCC_Art1683 : ReferenciaBCN := refCC "1683"

theorem art1683_nemo_auditur_propriam_turpitudinem (anios : Nat) :
    puedeAlegarNulidadAbsolutaArt1683 true anios = false := rfl

/-- Art. 1866 CC: Prescripción de la acción redhibitoria (6 meses muebles, 1 año bienes raíces). -/
inductive TipoBienCompraventa where
  | mueble
  | raiz
  deriving Repr, DecidableEq, BEq

def plazoAccionRedhibitoriaMesesArt1866 : TipoBienCompraventa → Nat
  | .mueble => 6
  | .raiz   => 12

def refCC_Art1866 : ReferenciaBCN := refCC "1866"

theorem art1866_muebles_6_meses_inmuebles_12 :
    plazoAccionRedhibitoriaMesesArt1866 .mueble = 6 ∧
    plazoAccionRedhibitoriaMesesArt1866 .raiz = 12 := ⟨rfl, rfl⟩

/-- Art. 2472 CC: Créditos de primera clase (prelación estricta N° 1 a N° 9). -/
inductive CreditoPrimeraClaseArt2472 where
  | costasJudicialesN1
  | expensasFuneralesN2
  | gastosEnfermedadN3
  | gastosProcedimientoConcursalN4
  | remuneracionesTrabajadoresN5
  | cotizacionesPrevisionalesN6
  | articulosSubsistenciaN7
  | indemnizacionesLaboralesN8
  | creditosFiscoN9
  deriving Repr, DecidableEq, BEq

def ordenPrelacionArt2472 : CreditoPrimeraClaseArt2472 → Nat
  | .costasJudicialesN1            => 1
  | .expensasFuneralesN2           => 2
  | .gastosEnfermedadN3            => 3
  | .gastosProcedimientoConcursalN4 => 4
  | .remuneracionesTrabajadoresN5  => 5
  | .cotizacionesPrevisionalesN6   => 6
  | .articulosSubsistenciaN7       => 7
  | .indemnizacionesLaboralesN8    => 8
  | .creditosFiscoN9               => 9

def tienePreferenciaSobreArt2472 (a b : CreditoPrimeraClaseArt2472) : Bool :=
  ordenPrelacionArt2472 a < ordenPrelacionArt2472 b

def refCC_Art2472 : ReferenciaBCN := refCC "2472"

theorem art2472_remuneraciones_antes_que_fisco :
    tienePreferenciaSobreArt2472 .remuneracionesTrabajadoresN5 .creditosFiscoN9 = true := rfl

/-- Art. 2492, 2509 y 2520 CC: Prescripción, suspensión y límite máximo de 10 años. -/
def topeSuspensionPrescripcionExtintivaAniosArt2520 : Nat := 10

def prescripcionSuspendidaExtinguidaArt2520 (aniosDesdeExigibilidad : Nat) : Bool :=
  aniosDesdeExigibilidad >= topeSuspensionPrescripcionExtintivaAniosArt2520

def refCC_Art2492 : ReferenciaBCN := refCC "2492"
def refCC_Art2509 : ReferenciaBCN := refCC "2509"
def refCC_Art2520 : ReferenciaBCN := refCC "2520" (some "2")

theorem art2520_tope_10_anios_suspension (a : Nat) (h : a ≥ 10) :
    prescripcionSuspendidaExtinguidaArt2520 a = true := by
  simp [prescripcionSuspendidaExtinguidaArt2520, topeSuspensionPrescripcionExtintivaAniosArt2520, h]

/-- Catálogo estructurado de disposiciones Nivel B del Código Civil. -/
def catalogoDisposicionesCC : List ReferenciaBCN :=
  [ refCC_Art1, refCC "6", refCC "7", refCC "8", refCC_Art9, refCC "14"
  , refCC_Art19, refCC_Art20, refCC_Art21, refCC_Art22, refCC_Art23, refCC_Art24
  , refCC "26", refCC "48", refCC_Art49, refCC "50", refCC "56"
  , refCC_Art1445, refCC "1447", refCC_Art1545, refCC_Art1546
  , refCC_Art1681, refCC_Art1682, refCC_Art1683, refCC_Art1866
  , refCC_Art2472, refCC_Art2492, refCC_Art2509, refCC "2514", refCC "2515", refCC_Art2520
  ]

end LeyChilena.Codigos.CodigoCivil

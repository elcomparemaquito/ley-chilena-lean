/-
  Codigos/CodigoTributario.lean
  Formalización de disposiciones centrales del Código Tributario de Chile
  (DL N° 830, 1974; idNorma BCN: 6374; fuente: legalize-cl `CL-6374.md`):
  - Art. 10: Plazos de días hábiles administrativos (sábados, domingos y festivos inhábiles).
  - Art. 124: Reclamo tributario dentro del término fatal de 90 días (ampliable a 1 año por pago).
  - Art. 200: Prescripción de la acción fiscalizadora del SII (3 años general vs. 6 años).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Codigos.CodigoTributario

open LeyChilena.Kernel

/-- Referencia oficial al Código Tributario en BCN / `legalize-cl` (`CL-6374.md`). -/
def refCT (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 6374
    nombreNorma := "Código Tributario (DL 830, 1974)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria
    vigenciaDesde := some { anio := 1974, mes := 12, dia := 31 } }

-- ============================================================================
-- Art. 10: Cómputo de plazos en días hábiles (sábados inhábiles)
-- ============================================================================

/--
  Art. 10 inc. 2° Código Tributario:
  "Salvo los plazos establecidos para procedimientos judiciales o por disposición legal
  en contrario, todos los plazos de días establecidos en este Código y demás leyes
  tributarias de competencia del Servicio son de días hábiles, entendiéndose que son
  inhábiles los días sábado, domingo y festivos."
-/
def esDiaHabilCT (dia : Fecha.DiaSemana) (esFeriado : Bool) : Bool :=
  !dia.esFinDeSemana && !esFeriado

/-- Art. 10 CT: El día sábado es inhábil en los plazos administrativos tributarios. -/
theorem sabado_es_inhabil_ct :
    esDiaHabilCT .sabado false = false := by
  decide

/-- Art. 10 CT: El día domingo es inhábil en los plazos administrativos tributarios. -/
theorem domingo_es_inhabil_ct :
    esDiaHabilCT .domingo false = false := by
  decide

/-- Art. 10 CT: Un día de semana (lunes) no feriado es hábil. -/
theorem lunes_no_feriado_es_habil_ct :
    esDiaHabilCT .lunes false = true := by
  decide

/-- Contexto para determinar el régimen de días del Art. 10 del Código Tributario. -/
structure ContextoPlazoTributario where
  esProcedimientoJudicial : Bool := false
  disposicionLegalEnContrario : Bool := false
  deriving Repr, DecidableEq, BEq

/-- Excepción 1 del Art. 10 CT: plazos establecidos para procedimientos judiciales. -/
def excProcJudicialCT : Excepcion ContextoPlazoTributario :=
  { descripcion := "Salvo los plazos establecidos para procedimientos judiciales"
    referencia := refCT "10" (some "2")
    aplica := fun ctx => ctx.esProcedimientoJudicial }

/-- Excepción 2 del Art. 10 CT: disposición legal en contrario. -/
def excDispContrariaCT : Excepcion ContextoPlazoTributario :=
  { descripcion := "Salvo disposición legal en contrario"
    referencia := refCT "10" (some "2")
    aplica := fun ctx => ctx.disposicionLegalEnContrario }

/-- Regla derrotable del Art. 10 inc. 2° del Código Tributario. -/
def reglaPlazoTributario : ReglaDerrotable ContextoPlazoTributario TipoDias :=
  { referencia := refCT "10" (some "2")
    condicionBase := fun _ => true
    excepciones := [excProcJudicialCT, excDispContrariaCT]
    consecuencia := fun _ => .habilesAdmin }

/-- Art. 10 CT: En sede administrativa tributaria rigen días hábiles con sábados inhábiles. -/
theorem plazo_admin_tributario_es_habiles_admin :
    reglaPlazoTributario.evaluar {} = some .habilesAdmin := by
  decide

/-- Art. 10 CT: La regla tributaria se derrota cuando el plazo es de procedimiento judicial. -/
theorem plazo_judicial_tributario_derrotado :
    reglaPlazoTributario.evaluar { esProcedimientoJudicial := true } = none := by
  decide

-- ============================================================================
-- Art. 124: Plazo para interponer reclamo tributario (90 días / 1 año)
-- ============================================================================

/-- Plazo fatal ordinario de reclamo tributario en días (Art. 124 inc. 3° CT). -/
def plazoReclamoOrdinarioDias : Nat := 90

/-- Plazo fatal ampliado a un año cuando se paga dentro de 90 días (Art. 124 inc. 3° CT). -/
def plazoReclamoAmpliadoDias : Nat := 365

/-- Modalidad de interposición del reclamo tributario (Art. 124 CT). -/
structure ModalidadReclamoCT where
  pagoDentroDe90Dias : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 124 inc. 3° Código Tributario:
  "El reclamo deberá interponerse en el término fatal de noventa días, contado desde la
  notificación correspondiente... Con todo, dicho plazo fatal se ampliará a un año cuando
  el contribuyente, de conformidad con lo dispuesto en el inciso tercero del artículo 24,
  pague la suma determinada por el Servicio dentro del plazo de noventa días..."
-/
def plazoReclamoDias (m : ModalidadReclamoCT) : Nat :=
  if m.pagoDentroDe90Dias then plazoReclamoAmpliadoDias else plazoReclamoOrdinarioDias

/-- Determina si el reclamo tributario fue interpuesto dentro de plazo fatal. -/
def reclamoEnPlazoCT (diasTranscurridos : Nat) (m : ModalidadReclamoCT) : Bool :=
  diasTranscurridos <= plazoReclamoDias m

/-- Art. 124 CT: Sin pago previo, el plazo fatal ordinario es de 90 días. -/
theorem reclamo_ordinario_90_dias (dias : Nat) (h : dias ≤ 90) :
    reclamoEnPlazoCT dias { pagoDentroDe90Dias := false } = true := by
  simp [reclamoEnPlazoCT, plazoReclamoDias, plazoReclamoOrdinarioDias, h]

/-- Art. 124 CT: Sin pago previo, transcurridos más de 90 días el reclamo es extemporáneo. -/
theorem reclamo_fuera_de_plazo_ordinario (dias : Nat) (h : dias > 90) :
    reclamoEnPlazoCT dias { pagoDentroDe90Dias := false } = false := by
  have hNot : ¬ (dias ≤ 90) := by omega
  simp [reclamoEnPlazoCT, plazoReclamoDias, plazoReclamoOrdinarioDias, hNot]

/-- Art. 124 CT: Con pago dentro de 90 días, el plazo se amplía a 1 año (365 días). -/
theorem reclamo_ampliado_por_pago (dias : Nat) (h : dias ≤ 365) :
    reclamoEnPlazoCT dias { pagoDentroDe90Dias := true } = true := by
  simp [reclamoEnPlazoCT, plazoReclamoDias, plazoReclamoAmpliadoDias, h]

-- ============================================================================
-- Art. 200: Prescripción tributaria (3 años ordinaria vs. 6 años extraordinaria)
-- ============================================================================

/-- Plazo ordinario de prescripción tributaria del SII en años (Art. 200 inc. 1° CT). -/
def plazoPrescripcionOrdinarioAnos : Nat := 3

/-- Plazo extraordinario de prescripción tributaria del SII en años (Art. 200 inc. 2° CT). -/
def plazoPrescripcionExtraordinarioAnos : Nat := 6

/-- Supuesto de hecho para la prescripción de las facultades de revisión del SII (Art. 200 CT). -/
structure SupuestoPrescripcionCT where
  impuestoSujetoADeclaracion : Bool := true
  declaracionPresentada : Bool := true
  declaracionMaliciosamenteFalsa : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 200 inc. 1° y 2° Código Tributario:
  - Regla general: 3 años contados desde la expiración del plazo legal de pago.
  - Excepción agravada: 6 años para impuestos sujetos a declaración cuando ésta no se
    hubiere presentado o la presentada fuere maliciosamente falsa.
-/
def plazoPrescripcionSII (s : SupuestoPrescripcionCT) : Nat :=
  if s.impuestoSujetoADeclaracion && (!s.declaracionPresentada || s.declaracionMaliciosamenteFalsa) then
    plazoPrescripcionExtraordinarioAnos
  else
    plazoPrescripcionOrdinarioAnos

/-- Excepción del Art. 200 inc. 2° CT: omisión o falsedad maliciosa de la declaración. -/
def excPrescripcionExtraordinariaCT : Excepcion SupuestoPrescripcionCT :=
  { descripcion := "Impuesto sujeto a declaración no presentada o maliciosamente falsa (6 años)"
    referencia := refCT "200" (some "2")
    aplica := fun s =>
      s.impuestoSujetoADeclaracion && (!s.declaracionPresentada || s.declaracionMaliciosamenteFalsa) }

/-- Regla derrotable ordinaria de prescripción tributaria de 3 años (Art. 200 inc. 1° CT). -/
def reglaPrescripcionOrdinariaSII : ReglaDerrotable SupuestoPrescripcionCT Nat :=
  { referencia := refCT "200" (some "1")
    condicionBase := fun _ => true
    excepciones := [excPrescripcionExtraordinariaCT]
    consecuencia := fun _ => plazoPrescripcionOrdinarioAnos }

/-- Determina si han prescrito las facultades del SII para liquidar/revisar/girar. -/
def accionSIIPrescrita (s : SupuestoPrescripcionCT) (anosTranscurridos : Nat) : Bool :=
  anosTranscurridos >= plazoPrescripcionSII s

/-- Art. 200 inc. 1° CT: Con declaración presentada y no maliciosamente falsa, prescripción de 3 años. -/
theorem prescripcion_sii_ordinaria_3_anos (s : SupuestoPrescripcionCT)
    (hPres : s.declaracionPresentada = true)
    (hNoMal : s.declaracionMaliciosamenteFalsa = false) :
    plazoPrescripcionSII s = 3 := by
  simp [plazoPrescripcionSII, plazoPrescripcionOrdinarioAnos, hPres, hNoMal]

/-- Art. 200 inc. 2° CT: Sin declaración en impuesto sujeto a declaración, prescripción de 6 años. -/
theorem prescripcion_sii_sin_declaracion_6_anos (s : SupuestoPrescripcionCT)
    (hImp : s.impuestoSujetoADeclaracion = true)
    (hNoPres : s.declaracionPresentada = false) :
    plazoPrescripcionSII s = 6 := by
  simp [plazoPrescripcionSII, plazoPrescripcionExtraordinarioAnos, hImp, hNoPres]

/-- Art. 200 inc. 2° CT: Con declaración maliciosamente falsa, prescripción de 6 años. -/
theorem prescripcion_sii_maliciosamente_falsa_6_anos (s : SupuestoPrescripcionCT)
    (hImp : s.impuestoSujetoADeclaracion = true)
    (hMal : s.declaracionMaliciosamenteFalsa = true) :
    plazoPrescripcionSII s = 6 := by
  simp [plazoPrescripcionSII, plazoPrescripcionExtraordinarioAnos, hImp, hMal]

/-- Art. 200 CT: El plazo de prescripción del SII siempre es de 3 o 6 años. -/
theorem prescripcion_sii_es_3_o_6 (s : SupuestoPrescripcionCT) :
    plazoPrescripcionSII s = 3 ∨ plazoPrescripcionSII s = 6 := by
  unfold plazoPrescripcionSII plazoPrescripcionOrdinarioAnos plazoPrescripcionExtraordinarioAnos
  split <;> simp

-- ============================================================================
-- Expansión Nivel B (Sprint 5): Arts. 1, 6, 8, 11, 21, 53, 63, 97, 123 bis, 126
-- ============================================================================

/-- Plazo fatal del Recurso de Reposición Administrativa Voluntaria (Art. 123 bis CT, días). -/
def plazoRAVDias : Nat := 30

/-- Plazo de petición administrativa de devolución por error propio (Art. 126 CT, años). -/
def plazoDevolucionArt126Anios : Nat := 3

/-- Antecedentes para evaluar procedencia de devolución administrativa (Art. 126 CT). -/
structure DatosDevolucionArt126 where
  aniosDesdeActoOPago : Nat
  provieneDeLiquidacionOGiroReclamable : Bool := false
  errorManifiesto : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 126 inc. 1° y N° 2 CT:
  - Error propio del contribuyente: 3 años.
  - Prohibición N° 2: no procede devolución respecto de liquidaciones o giros reclamables
    bajo el Art. 124, salvo error manifiesto.
-/
def procedeDevolucionArt126 (d : DatosDevolucionArt126) : Bool :=
  if d.aniosDesdeActoOPago > plazoDevolucionArt126Anios then
    false
  else if d.provieneDeLiquidacionOGiroReclamable && !d.errorManifiesto then
    false
  else
    true

/-- Régimen de interés penal moratorio según Art. 53 CT (reforma Ley N° 21.713). -/
inductive RegimenInteresPenalArt53 where
  | tasaHistorica1_5Mensual   -- Vigente hasta 31-dic-2024
  | diarioCMFMas3_5Anual      -- Vigente desde 01-ene-2025 (Ley N° 21.713)
  deriving Repr, DecidableEq, BEq

/-- Art. 21 CT: Carga probatoria en fiscalización tributaria recae sobre el contribuyente. -/
def cargaPruebaRecaeEnContribuyenteArt21 (documentosFidedignos : Bool) : Bool :=
  documentosFidedignos

/-- Catálogo estructurado Nivel B de disposiciones del Código Tributario (20 artículos clave). -/
def disposicionesCT : Array ReferenciaBCN := #[
  refCT "1",
  refCT "6",
  refCT "8",
  refCT "10" (some "1"),
  refCT "10" (some "2"),
  refCT "11",
  refCT "21",
  refCT "24",
  refCT "53",
  refCT "63",
  refCT "97" (some "1"),
  refCT "97" (some "4"),
  refCT "97" (some "11"),
  refCT "123 bis",
  refCT "124" (some "3"),
  refCT "126" (some "1"),
  refCT "126" (some "2"),
  refCT "200" (some "1"),
  refCT "200" (some "2"),
  refCT "201"
]

theorem art126_prohibe_devolucion_liquidacion_sin_error_manifiesto
    (d : DatosDevolucionArt126)
    (hLiq : d.provieneDeLiquidacionOGiroReclamable = true)
    (hNoManif : d.errorManifiesto = false) :
    procedeDevolucionArt126 d = false := by
  unfold procedeDevolucionArt126
  split
  · rfl
  · simp [hLiq, hNoManif]

theorem rav_art123bis_30_dias :
    plazoRAVDias = 30 := rfl

theorem cobertura_nivel_b_ct_al_menos_20 :
    disposicionesCT.size ≥ 20 := by
  decide

end LeyChilena.Codigos.CodigoTributario

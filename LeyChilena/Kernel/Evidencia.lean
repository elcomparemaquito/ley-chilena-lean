/- Evidencia temporal compartida. Las claves naturales representan fechas civiles
   validadas por el adaptador. «no» exige ausencia acreditada hasta el cierre.
   Los respaldos documentales y la calidad de su clasificación se revisan aparte. -/
set_option autoImplicit false
namespace LeyChilena.Kernel.PruebaTemporal

inductive Evidencia where
  | consta (dia : Nat)           -- documented occurrence
  | sinActoHasta (dia : Nat)    -- independently established absence through end of day
  | desconocida
  deriving DecidableEq, Repr

inductive Valor where
  | si | no | abierto
  deriving DecidableEq, Repr

open Valor

/-- Evaluate only evidence available at the cut-off. A later document alone
    cannot exclude an earlier event. The deadline day itself is still open. -/
def evaluar (vence corte : Nat) : Evidencia → Valor
  | .consta dia => if dia ≤ vence ∧ dia ≤ corte then si else abierto
  | .sinActoHasta dia => if vence < corte ∧ vence ≤ dia ∧ dia ≤ corte then no else abierto
  | .desconocida => abierto

def ambos : Valor → Valor → Valor
  | no, _ | _, no => no
  | si, si => si
  | _, _ => abierto

def refina (a b : Valor) : Prop := a = abierto ∨ a = b

theorem estable {a b c d : Valor} (ha : refina a c) (hb : refina b d)
    (h : ambos a b ≠ abierto) : ambos a b = ambos c d := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · contradiction
  · cases b <;> cases c <;> first | rfl | contradiction
  · cases a <;> cases d <;> first | rfl | contradiction
  · rfl

theorem exige_ambos (a b : Valor) : ambos a b = si ↔ a = si ∧ b = si := by
  cases a <;> cases b <;> decide

theorem no_anticipar (vence corte : Nat) (h : corte ≤ vence) (e : Evidencia) :
    evaluar vence corte e ≠ no := by
  cases e <;> simp [evaluar, Nat.not_lt.mpr h] <;> split <;> decide

theorem futuro (vence corte dia : Nat) (h : corte < dia) :
    evaluar vence corte (.consta dia) = abierto ∧
    evaluar vence corte (.sinActoHasta dia) = abierto := by
  simp [evaluar, Nat.not_le.mpr h]

structure Dato where
  hecho : Evidencia
  conocido : Nat

/-- Separa la fecha del hecho de la fecha en que se incorporó al expediente.
    Los datos incoherentes o posteriores al corte no sustentan una conclusión. -/
def leer (vence corte : Nat) (d : Dato) : Valor :=
  let dia := match d.hecho with
    | .consta t | .sinActoHasta t => t
    | .desconocida => 0
  if dia ≤ d.conocido ∧ d.conocido ≤ corte then evaluar vence corte d.hecho else abierto

def concluir (vs : List Valor) : Valor :=
  if si ∈ vs ∧ no ∉ vs then si else if no ∈ vs ∧ si ∉ vs then no else abierto

def dictamen (vence corte : Nat) (ds : List Dato) : Valor :=
  concluir (ds.map (leer vence corte))

theorem singleton (vence corte : Nat) (d : Dato) :
    dictamen vence corte [d] = leer vence corte d := by
  unfold dictamen
  simp only [List.map]
  cases leer vence corte d <;> decide

theorem incorporacion_tardia (v c : Nat) (d : Dato) (ds : List Dato)
    (h : c < d.conocido) : dictamen v c (d :: ds) = dictamen v c ds := by
  have hd : leer v c d = abierto := by simp [leer, Nat.not_le.mpr h]
  simp [dictamen, hd, concluir]

theorem conflicto (vs : List Valor) (s : si ∈ vs) (n : no ∈ vs) :
    concluir vs = abierto := by simp [concluir, s, n]

theorem negativo_requiere_fuente (v c : Nat) (ds : List Dato)
    (h : dictamen v c ds = no) :
    ∃ d ∈ ds, ∃ t, d.hecho = .sinActoHasta t ∧ v < c ∧ v ≤ t ∧ t ≤ d.conocido ∧ d.conocido ≤ c := by
  have hn : no ∈ ds.map (leer v c) := by
    by_cases hn : no ∈ ds.map (leer v c)
    · exact hn
    simp [dictamen, concluir, hn] at h
    split at h <;> contradiction
  obtain ⟨d, hm, hd⟩ := List.mem_map.mp hn
  refine ⟨d, hm, ?_⟩
  cases e : d.hecho with
  | desconocida => simp [leer, e, evaluar] at hd
  | consta t =>
    simp only [leer, e, evaluar] at hd
    split at hd
    · split at hd <;> contradiction
    · contradiction
  | sinActoHasta t =>
    simp only [leer, e, evaluar] at hd
    split at hd
    · rename_i ok
      split at hd
      · rename_i z
        exact ⟨t, rfl, z.1, z.2.1, ok.1, ok.2⟩
      · contradiction
    · contradiction


/-- El estado explica por qué un resultado puede estar abierto. -/
inductive Estado where
  | acreditado | excluido | conflicto | insuficiente
  deriving DecidableEq, Repr

def estado (vs : List Valor) : Estado :=
  if si ∈ vs then (if no ∈ vs then .conflicto else .acreditado)
  else if no ∈ vs then .excluido else .insuficiente

def Estado.valor : Estado → Valor
  | .acreditado => si
  | .excluido => no
  | .conflicto | .insuficiente => abierto

theorem conserva_valor (vs : List Valor) : (estado vs).valor = concluir vs := by
  by_cases s : si ∈ vs <;> by_cases n : no ∈ vs <;>
    simp [estado, Estado.valor, concluir, s, n]

theorem conflicto_iff (vs : List Valor) :
    estado vs = .conflicto ↔ si ∈ vs ∧ no ∈ vs := by
  by_cases s : si ∈ vs <;> by_cases n : no ∈ vs <;> simp [estado, s, n]

/-- Un antecedente compatible con la interfaz anterior produce el mismo valor. -/
theorem equivalencia_original (v c : Nat) (e : Evidencia) :
    dictamen v c [⟨e, c⟩] = evaluar v c e := by
  rw [singleton]
  cases e with
  | desconocida => simp [leer, evaluar]
  | consta d | sinActoHasta d =>
    by_cases h : d ≤ c <;> simp [leer, evaluar, h]

def revisar (v c : Nat) (ds : List Dato) := estado (ds.map (leer v c))

theorem incorporacion_sin_efecto (v c : Nat) (d : Dato) (ds : List Dato)
    (h : c < d.conocido) : revisar v c (d :: ds) = revisar v c ds := by
  have hd : leer v c d = abierto := by simp [leer, Nat.not_le.mpr h]
  simp [revisar, hd, estado]

theorem vigente_en_borde (v : Nat) : evaluar v v (.consta v) = si ∧
    evaluar v v (.sinActoHasta v) = abierto ∧ evaluar v (v+1) .desconocida = abierto := by
  simp [evaluar]

theorem control_borde : evaluar 13 14 (.consta 13) = si := by decide
theorem control_ausencia : evaluar 13 14 .desconocida = abierto := by decide
theorem control_conocimiento : leer 13 14 ⟨.consta 13, 16⟩ = abierto := by decide

/-- Una ausencia parcial puede refutar un hecho sin abarcar todo el plazo.
    Ambos asertos deben referirse al mismo acto y período inicial. -/
def contradice : Evidencia → Evidencia → Bool
  | .consta t, .sinActoHasta u => decide (t ≤ u)
  | _, _ => false

def visible (c : Nat) (d : Dato) : Bool :=
  match d.hecho with
  | .consta t | .sinActoHasta t => decide (t ≤ d.conocido ∧ d.conocido ≤ c)
  | .desconocida => false

def incompatibles (c : Nat) (ds : List Dato) : Bool :=
  let vistos := ds.filter (visible c)
  vistos.any fun a => vistos.any fun b => contradice a.hecho b.hecho

/-- Conservar las reglas de oportunidad, dando prioridad a contradicciones
    sobre la historia antes de usar los votos sobre el vencimiento. -/
def verificar (v c : Nat) (ds : List Dato) : Estado :=
  if incompatibles c ds then .conflicto else revisar v c ds

theorem contradiccion_amerita_revision (v c : Nat) (ds : List Dato)
    (a b : Dato) (ha : a ∈ ds) (hb : b ∈ ds) (va : visible c a) (vb : visible c b)
    (h : contradice a.hecho b.hecho) :
    verificar v c ds = .conflicto := by
  have hi : incompatibles c ds = true := by
    unfold incompatibles
    exact List.any_eq_true.mpr ⟨a, List.mem_filter.mpr ⟨ha, va⟩,
      List.any_eq_true.mpr ⟨b, List.mem_filter.mpr ⟨hb, vb⟩, h⟩⟩
  simp [verificar, hi]

theorem sin_filtracion (v c : Nat) (ds : List Dato) (d : Dato) (h : c < d.conocido) :
    verificar v c (d :: ds) = verificar v c ds := by
  have hv : visible c d = false := by
    cases hd : d.hecho <;> simp [visible, hd, Nat.not_le.mpr h]
  simp [verificar, incompatibles, List.filter, hv, incorporacion_sin_efecto v c d ds h]

theorem conserva_observacion (v c : Nat) (e : Evidencia) :
    (verificar v c [⟨e,c⟩]).valor = evaluar v c e := by
  have hv : incompatibles c [⟨e,c⟩] = false := by
    cases e with
    | desconocida => rfl
    | consta t | sinActoHasta t =>
      by_cases h : t ≤ c <;> simp [incompatibles, visible, h, contradice, List.filter]
  rw [verificar, if_neg (by simp [hv]), revisar, conserva_valor]
  exact equivalencia_original v c e

theorem control_parcial :
    verificar 13 12 [⟨.consta 10,10⟩, ⟨.sinActoHasta 10,11⟩] = .conflicto ∧
    verificar 13 16 [⟨.consta 10,10⟩, ⟨.sinActoHasta 11,11⟩] = .conflicto ∧
    verificar 13 16 [⟨.consta 10,10⟩, ⟨.sinActoHasta 9,11⟩] = .acreditado := by decide

def compatible (v : Valor) (b : Bool) : Prop :=
  v = abierto ∨ (v = si ∧ b = true) ∨ (v = no ∧ b = false)

instance (v : Valor) (b : Bool) : Decidable (compatible v b) := by
  unfold compatible
  infer_instance

def posible (a b : Valor) (z : Bool) : Prop :=
  ∃ x y : Bool, compatible a x ∧ compatible b y ∧ (x && y) = z

instance (a b : Valor) (z : Bool) : Decidable (posible a b z) := by
  unfold posible
  infer_instance

theorem exacto (a b : Valor) (z : Bool) :
    compatible (ambos a b) z ↔ posible a b z := by
  cases a <;> cases b <;> cases z <;> decide

theorem indeterminado (a b : Valor) :
    ambos a b = abierto ↔ posible a b true ∧ posible a b false := by
  rw [← exacto, ← exacto]
  cases ambos a b <;> decide


end LeyChilena.Kernel.PruebaTemporal

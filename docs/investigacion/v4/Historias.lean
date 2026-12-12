import LeyChilena.Kernel.Evidencia

/- Semántica de historias para un solo acto, tras el cierre.
   Los días son claves ordenadas. Una constancia de ausencia cubre hasta
   el fin del día indicado. El corte y la clasificación son supuestos. -/
set_option autoImplicit false
open LeyChilena.Kernel.PruebaTemporal

namespace Historias
abbrev Historia := Nat → Prop

def visto (c : Nat) (ds : List Dato) (e : Evidencia) : Prop :=
  ∃ d ∈ ds.filter (visible c), d.hecho = e

def prohibido (c : Nat) (ds : List Dato) (t : Nat) : Prop :=
  ∃ u, t ≤ u ∧ visto c ds (.sinActoHasta u)

def compatible (c : Nat) (ds : List Dato) (h : Historia) : Prop :=
  (∀ t, visto c ds (.consta t) → h t) ∧ (∀ t, prohibido c ds t → ¬h t)

def oportuno (v : Nat) (h : Historia) : Prop := ∃ t, t ≤ v ∧ h t

theorem colision (c : Nat) (ds : List Dato) :
    incompatibles c ds = true ↔ ∃ t, visto c ds (.consta t) ∧ prohibido c ds t := by
  simp only [incompatibles, List.any_eq_true]
  constructor
  · rintro ⟨a,ha,b,hb,hab⟩
    cases ea : a.hecho <;> cases eb : b.hecho <;> simp [ea,eb,contradice] at hab
    exact ⟨_,⟨a,ha,ea⟩,_,hab,b,hb,eb⟩
  · rintro ⟨t,⟨a,ha,ea⟩,u,htu,b,hb,eb⟩
    exact ⟨a,ha,b,hb,by simp [contradice,ea,eb,htu]⟩

theorem positivo (v c : Nat) (ds : List Dato) :
    Valor.si ∈ ds.map (leer v c) ↔ ∃ t, t ≤ v ∧ visto c ds (.consta t) := by
  rw [List.mem_map]
  constructor
  · rintro ⟨d,hd,h⟩
    cases e : d.hecho with
    | consta t =>
      simp only [leer,e,evaluar] at h
      split at h
      · rename_i a
        split at h
        · rename_i b
          exact ⟨t,b.1,d,List.mem_filter.mpr ⟨hd,by simp [visible,e,a]⟩,e⟩
        · contradiction
      · contradiction
    | sinActoHasta t => simp [leer,e,evaluar] at h <;> split at h <;> first | contradiction | split at h <;> contradiction
    | desconocida => simp [leer,e,evaluar] at h
  · rintro ⟨t,tv,d,hd,e⟩
    obtain ⟨hm,hv⟩ := List.mem_filter.mp hd
    simp [visible,e] at hv
    exact ⟨d,hm,by simp [leer,e,evaluar,hv,tv,Nat.le_trans hv.1 hv.2]⟩

theorem negativo (v c : Nat) (ds : List Dato) (fin : v < c) :
    Valor.no ∈ ds.map (leer v c) ↔ prohibido c ds v := by
  rw [List.mem_map]
  constructor
  · rintro ⟨d,hd,h⟩
    cases e : d.hecho with
    | sinActoHasta t =>
      simp only [leer,e,evaluar] at h
      split at h
      · rename_i a
        split at h
        · rename_i b
          exact ⟨t,b.2.1,d,List.mem_filter.mpr ⟨hd,by simp [visible,e,a]⟩,e⟩
        · contradiction
      · contradiction
    | consta t => simp [leer,e,evaluar] at h <;> split at h <;> first | contradiction | split at h <;> contradiction
    | desconocida => simp [leer,e,evaluar] at h
  · rintro ⟨t,vt,d,hd,e⟩
    obtain ⟨hm,hv⟩ := List.mem_filter.mp hd
    simp [visible,e] at hv
    exact ⟨d,hm,by simp [leer,e,evaluar,hv,fin,vt,Nat.le_trans hv.1 hv.2]⟩

theorem posible_si (v c : Nat) (ds : List Dato) :
    (∃ h, compatible c ds h ∧ oportuno v h) ↔
    incompatibles c ds ≠ true ∧ ¬prohibido c ds v := by
  simp only [Ne, colision]
  constructor
  · rintro ⟨h,⟨a,b⟩,t,tv,ht⟩
    constructor
    · rintro ⟨u,hu,pu⟩
      exact b u pu (a u hu)
    · rintro ⟨u,vu,hu⟩
      exact b t ⟨u,Nat.le_trans tv vu,hu⟩ ht
  · rintro ⟨ok,libre⟩
    refine ⟨fun t => visto c ds (.consta t) ∨ t = v, ⟨fun _ h => .inl h, ?_⟩, v,Nat.le_refl v,.inr rfl⟩
    rintro t ht (h|rfl)
    · exact ok ⟨t,h,ht⟩
    · exact libre ht

theorem posible_no (v c : Nat) (ds : List Dato) :
    (∃ h, compatible c ds h ∧ ¬oportuno v h) ↔
    incompatibles c ds ≠ true ∧ Valor.si ∉ ds.map (leer v c) := by
  simp only [Ne, colision, positivo]
  constructor
  · rintro ⟨h,⟨a,b⟩,neg⟩
    constructor
    · rintro ⟨u,hu,pu⟩
      exact b u pu (a u hu)
    · rintro ⟨u,hu,p⟩
      exact neg ⟨u,hu,a u p⟩
  · rintro ⟨ok,neg⟩
    exact ⟨fun t => visto c ds (.consta t),⟨fun _ h => h,fun t ht h => ok ⟨t,h,ht⟩⟩,neg⟩

/-- Un resultado determina exactamente qué respuestas siguen siendo posibles.
    Conflicto no admite ninguna historia. Insuficiencia admite ambas. -/
theorem correspondencia (v c : Nat) (ds : List Dato) (fin : v < c) :
    let e := verificar v c ds
    ((∃ h, compatible c ds h ∧ oportuno v h) ↔ e = .acreditado ∨ e = .insuficiente) ∧
    ((∃ h, compatible c ds h ∧ ¬oportuno v h) ↔ e = .excluido ∨ e = .insuficiente) := by
  dsimp only
  rw [posible_si, posible_no, ← negativo v c ds fin]
  by_cases h : incompatibles c ds = true
  · simp [verificar,h]
  have mutua : Valor.si ∈ ds.map (leer v c) → Valor.no ∈ ds.map (leer v c) → False := by
    rw [positivo,negativo v c ds fin]
    rintro ⟨t,tv,ht⟩ ⟨u,vu,hu⟩
    exact h ((colision c ds).mpr ⟨t,ht,u,Nat.le_trans tv vu,hu⟩)
  by_cases a : Valor.si ∈ ds.map (leer v c)
  · have b : Valor.no ∉ ds.map (leer v c) := mutua a
    simp [verificar,revisar,estado,h,-List.mem_map,a,b]
  · by_cases b : Valor.no ∈ ds.map (leer v c) <;> simp [verificar,revisar,estado,h,-List.mem_map,a,b]

end Historias
#print axioms Historias.correspondencia

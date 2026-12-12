import LeyChilena.Codigos.Plazo177

/- Experimento de investigación. Reutiliza la función congelada en 4a9736a.
   Ley 19.880 (BCN 210676), arts. 25 y 59 inc. 1. Solo con régimen general
   aplicable y notificación eficaz ya establecida. No decide admisibilidad.
   Las fechas normalizadas son claves ordenadas. La selección de fuentes y
   la exclusión de situaciones especiales corresponden a quien revisa. -/
set_option autoImplicit false
namespace Estudio
open LeyChilena.Kernel Plazo177 Plazo177.Valor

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

/-- Experimento de transferencia. La evidencia refiere al ingreso efectivo
    ante el órgano emisor. El calendario computa a partir del día siguiente. -/
def reposicion (notificacion : Fecha) : Option Fecha :=
  (plazoConCobertura .habilesAdminLey19880Art25 5 notificacion none .directaEstadoDiario).map
    (·.fechaVencimiento)

def admisible (inicio corte : Nat) (d : Dato) : Bool :=
  if corte < d.conocido then true else
  match d.hecho with
    | .consta t | .sinActoHasta t => decide (inicio ≤ t)
    | .desconocida => true

def presentacion (notificacion : Fecha) (corte : Fecha) (ds : List Dato) : Option Valor := do
  let v ← reposicion notificacion
  guard (calendarioDisponible corte && clave notificacion ≤ clave corte)
  guard (ds.all (admisible (clave notificacion) (clave corte)))
  return dictamen (clave v) (clave corte) ds

theorem sin_filtracion (n c : Fecha) (d : Dato) (ds : List Dato)
    (h : clave c < d.conocido) :
    presentacion n c (d :: ds) = presentacion n c ds := by
  have aceptado : admisible (clave n) (clave c) d = true := by simp [admisible, h]
  simp only [presentacion, List.all_cons, aceptado, Bool.true_and,
    incorporacion_tardia _ _ _ _ h]

-- El cambio de régimen se aísla fijando cinco días en ambos cálculos.
-- El cálculo laboral de cinco días es un control sin efecto jurídico.
#guard (plazoConCobertura .finiquitoArt177 5 ⟨2026,3,6⟩ none .directaEstadoDiario).map
    (·.fechaVencimiento) == some ⟨2026,3,12⟩
#guard reposicion ⟨2026,3,6⟩ == some ⟨2026,3,13⟩
#guard vencimiento ⟨2026,3,6⟩ none == some ⟨2026,3,18⟩
#guard reposicion ⟨2030,12,31⟩ == none
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,5⟩ [] == none
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,14⟩ [⟨.consta 20260305, 20260305⟩] == none
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,14⟩ [⟨.consta 20260305, 20260316⟩] == some abierto
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,14⟩ [⟨.consta 20260313, 20260316⟩] == some abierto
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,16⟩ [⟨.consta 20260313, 20260316⟩] == some si
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,16⟩ [⟨.sinActoHasta 20260313, 20260316⟩] == some no
#guard presentacion ⟨2026,3,6⟩ ⟨2026,3,16⟩
    [⟨.consta 20260313, 20260316⟩, ⟨.sinActoHasta 20260313, 20260316⟩] == some abierto

#print axioms negativo_requiere_fuente
#print axioms incorporacion_tardia
#print axioms sin_filtracion
end Estudio

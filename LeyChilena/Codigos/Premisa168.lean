import Lean.Data.Json
import LeyChilena.Kernel.Evidencia
import LeyChilena.Codigos.CodigoTrabajoFiniquito

/- Art. 168 a) con art. 161. Ejercicio condicional. La persona revisora
   identifica el pronunciamiento pertinente, su eficacia y el sentido del fallo.
   Nunca se elige automáticamente un importe como deuda exigible. -/
namespace LeyChilena.Codigos.Premisa168
open Lean Kernel.PruebaTemporal Finiquito

structure Supuestos where
  sueldoCentUF : Nat
  anios : Nat
  meses : Nat
  diasAdicionales : Bool
  sinAviso : Bool
  deriving FromJson, ToJson

def admitidos (s : Supuestos) : Bool :=
  s.sueldoCentUF > 0 && s.sueldoCentUF ≤ 99999999 && s.anios ≤ 99 && s.meses < 12

structure Comparacion where
  base : Nat
  simulacion : Nat
  diferencia : Nat
  unidad : String := "0.0001 UF"
  deriving ToJson

def comparar (s : Supuestos) : Comparacion :=
  let r := calcularFiniquitoCentUF .art161Necesidades s.sueldoCentUF s.anios s.meses
    .simulacionArt168 true s.sinAviso s.diasAdicionales
  let b := (r.indemnizacionAnios + r.avisoPrevio) * 100
  ⟨b, b + r.recargoDiezMilesimas, r.recargoDiezMilesimas, "0.0001 UF"⟩

theorem base_coincide (s : Supuestos) :
    (comparar s).base =
    (calcularFiniquitoCentUF .art161Necesidades s.sueldoCentUF s.anios s.meses
      .base true s.sinAviso s.diasAdicionales).totalCentUF * 100 := by
  simp [comparar, calcularFiniquitoCentUF]

theorem efecto_exacto (s : Supuestos) :
    (comparar s).simulacion - (comparar s).base = (comparar s).diferencia := by
  simp [comparar]
  omega

structure Lectura where
  sentido : Bool
  confirmado : Bool
  fecha : Nat
  conocido : Nat

def voto (c : Nat) (r : Lectura) : Valor :=
  if r.confirmado ∧ r.fecha ≤ r.conocido ∧ r.conocido ≤ c then
    if r.sentido then .si else .no
  else .abierto

def premisa (c : Nat) (rs : List Lectura) : Estado := estado (rs.map (voto c))

theorem exige_fallo (c : Nat) (rs : List Lectura) (h : premisa c rs = .acreditado) :
    ∃ r ∈ rs, r.sentido = true ∧ r.confirmado = true ∧ r.fecha ≤ r.conocido ∧ r.conocido ≤ c := by
  have hs : Valor.si ∈ rs.map (voto c) := by
    by_cases hn : Valor.si ∈ rs.map (voto c)
    · exact hn
    simp [premisa, estado, hn] at h
    split at h <;> contradiction
  obtain ⟨r, hr, hv⟩ := List.mem_map.mp hs
  refine ⟨r, hr, ?_⟩
  unfold voto at hv
  split at hv
  · rename_i h
    split at hv
    · exact ⟨by assumption,h⟩
    · contradiction
  · contradiction

theorem sin_fallo (c : Nat) : premisa c [] = .insuficiente := rfl

theorem sin_efecto_futuro (c : Nat) (r : Lectura) (rs : List Lectura)
    (h : c < r.conocido) : premisa c (r :: rs) = premisa c rs := by
  have hv : voto c r = .abierto := by simp [voto, Nat.not_le.mpr h]
  simp [premisa, estado, hv]

theorem contraste_297 :
    let p := comparar ⟨12000,14,0,false,true⟩
    p.base = 10800000 ∧ p.simulacion = 13770000 ∧ p.diferencia = 2970000 := by decide

end LeyChilena.Codigos.Premisa168

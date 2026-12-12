import Lean.Data.Json

/- Cotejo aritmético por línea, posterior a la confirmación. No determina
   procedencia, integridad de la transcripción ni independencia documental. -/
namespace LeyChilena.Codigos.Cotejo
open Lean

def efecto (descuento : Bool) (oferta referencia : Nat) : Int :=
  if descuento then (referencia : Int) - oferta else (oferta : Int) - referencia

def diferencia (descuento completa : Bool) (oferta referencia : Option Nat) : Option Int := do
  let r ← referencia
  let p ← if completa then some (oferta.getD 0) else oferta
  return efecto descuento p r

theorem sin_respaldo (d c : Bool) (p : Option Nat) : diferencia d c p none = none := rfl

theorem falta_no_es_cero (d : Bool) (r : Nat) :
    diferencia d false none (some r) = none ∧
    diferencia d false (some 0) (some r) = some (efecto d 0 r) := ⟨rfl, rfl⟩

theorem signo (a b : Nat) : efecto true a b = -efecto false a b := by
  simp [efecto]
  omega

theorem cancelacion (a b : Nat) : efecto true a b + efecto false a b = 0 := by
  rw [signo]
  omega

structure Fila where
  descuento : Bool
  completa : Bool
  oferta : Option Nat
  referencia : Option Nat
  deriving FromJson

def procesar (s : String) : Json :=
  match Json.parse s >>= (fromJson? (α := Fila)) with
  | .ok f => toJson (diferencia f.descuento f.completa f.oferta f.referencia)
  | .error _ => Json.mkObj [("error",toJson "estructura")]

end LeyChilena.Codigos.Cotejo

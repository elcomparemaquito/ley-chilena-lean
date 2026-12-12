import LeyChilena.Codigos.Plazo177

/- Modelo finito, una vez vencido el plazo. Cada acto tiene una respuesta
   binaria verdadera que puede ocultarse. Un dato visible se supone correcto.
   No hay dependencias adicionales entre los dos actos en este experimento. -/
set_option autoImplicit false
namespace Completaciones
open Plazo177 Plazo177.Valor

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

def cerrar (a b : Valor) : Valor := if a = si ∧ b = si then si else no
def exigirTodo (a b : Valor) : Valor := if a = abierto ∨ b = abierto then abierto else ambos a b

def datos : List Valor := [si, no, abierto]
def filas := datos.flatMap fun a => datos.map fun b => (a, b)
def estadistica (f : Valor → Valor → Valor) : Nat × Nat × Nat × Nat :=
  let n := fun (p : Valor → Valor → Bool) => (filas.filter fun r => p r.1 r.2).length
  (n (fun a b => decide (f a b = si)), n (fun a b => decide (f a b = no)),
   n (fun a b => decide (f a b = abierto)),
   n (fun a b => decide (∃ z : Bool, posible a b z ∧ ¬compatible (f a b) z)))

-- En orden, sí, no, abierto y conclusión incompatible con alguna completación.
theorem recuento : estadistica ambos = (1, 5, 3, 0) ∧
    estadistica cerrar = (1, 8, 0, 3) ∧ estadistica exigirTodo = (1, 3, 5, 0) := by decide

def letra : Valor → String
  | si => "Y"
  | no => "N"
  | abierto => "?"
#eval IO.println (String.intercalate "\n" (filas.map fun (a,b) =>
  letra a ++ letra b ++ " " ++ letra (ambos a b) ++ letra (cerrar a b) ++ letra (exigirTodo a b)))
#print axioms exacto
#print axioms indeterminado
#print axioms recuento
end Completaciones

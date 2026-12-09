/-
  Kernel/Reglas.lean
  Primitivas de modelado jurídico inspiradas en Lexifina:
  - Trazabilidad exacta hacia BCN / Ley Chile (`ReferenciaBCN`).
  - Reglas derrotables (*defeasible rules*) con excepciones explícitas
    ("salvo", "sin perjuicio de", "no obstante").
  - Representación de lagunas normativas (*gaps*) y contradicciones.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia

namespace LeyChilena.Kernel

/--
  Referencia oficial a una norma en Biblioteca del Congreso Nacional (BCN / Ley Chile).
  Permite trazar cada definición y teorema en Lean hasta su `idNorma` y artículo exacto.
-/
structure ReferenciaBCN where
  idNorma : Option Nat := none
  nombreNorma : String
  articulo : String
  inciso : Option String := none
  jerarquia : JerarquiaNormativa
  vigenciaDesde : Option Fecha := none
  deriving Repr, DecidableEq, BEq

/--
  Excepción explícita (derrotador / *defeater*) a una regla general.
  Modela cláusulas legales del tipo "salvo que...", "no obstante lo dispuesto en...".
-/
structure Excepcion (α : Type) where
  descripcion : String
  referencia : ReferenciaBCN
  aplica : α → Bool

/--
  Regla jurídica derrotable sobre un supuesto de hecho `α` con consecuencia `β`.
  Retorna `some resultado` si el supuesto cumple la condición base y ninguna excepción
  derrota la regla; retorna `none` si no es aplicable o fue derrotada (posible laguna).
-/
structure ReglaDerrotable (α β : Type) where
  referencia : ReferenciaBCN
  condicionBase : α → Bool
  excepciones : List (Excepcion α) := []
  consecuencia : α → β

/-- Evalúa una regla derrotable verificando primero la condición base y luego las excepciones. -/
def ReglaDerrotable.evaluar {α β : Type} (r : ReglaDerrotable α β) (caso : α) : Option β :=
  if r.condicionBase caso then
    if r.excepciones.any (fun exc => exc.aplica caso) then
      none
    else
      some (r.consecuencia caso)
  else
    none

/--
  Un sistema normativo presenta una **laguna** (*gap*) respecto de un caso `x`
  cuando ninguna regla del sistema produce una consecuencia jurídica para `x`.
-/
def esLaguna {α β : Type} (reglas : List (ReglaDerrotable α β)) (caso : α) : Bool :=
  reglas.all (fun r => (r.evaluar caso).isNone)

/--
  Dos reglas `r1` y `r2` presentan una **colisión** sobre un caso `x`
  cuando ambas son aplicables y producen consecuencias jurídicas distintas.
-/
def hayColision {α β : Type} [BEq β]
    (r1 r2 : ReglaDerrotable α β) (caso : α) : Bool :=
  match r1.evaluar caso, r2.evaluar caso with
  | some v1, some v2 => !(v1 == v2)
  | _, _ => false

end LeyChilena.Kernel

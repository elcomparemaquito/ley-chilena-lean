import Std

/- Historical reconstruction of a single disputed condition under art. 13 of
   Ley 19.728, where art. 161(1) CT was invoked as the dismissal ground.
   See CS Rol 27.722-2019, 9 April 2021, reasons 3, 5–8 and dissent 4.
   https://www.pjud.cl/prensa-y-comunicaciones/docs/download/11264

   The question is whether the *judicial treatment of this ground* bars the
   offset. A positive answer bars it under this reading. A negative answer
   says nothing about the other conditions, eligibility or the amount.
   Neither the dates nor the amount are inferred from a settlement. -/

set_option autoImplicit false
namespace ImputacionAFC

inductive Lectura where
  | mayoria | disidencia
  deriving DecidableEq

inductive Calificacion where
  | improcedente | procedente | desconocida
  deriving DecidableEq

inductive Resultado where
  | obsta | noObstaPorEsteMotivo | abierto
  deriving DecidableEq, Repr

open Lectura Calificacion Resultado

def obstaculo : Lectura → Calificacion → Resultado
  | mayoria, improcedente => obsta
  | mayoria, procedente => noObstaPorEsteMotivo
  | mayoria, desconocida => abierto
  | disidencia, _ => noObstaPorEsteMotivo

/-- If the reading is disputed, report only a common conclusion. -/
def comun (c : Calificacion) : Resultado :=
  let m := obstaculo mayoria c
  if m = obstaculo disidencia c then m else abierto

theorem comun_determinado (c : Calificacion) (h : comun c ≠ abierto) :
    ∀ l : Lectura, obstaculo l c = comun c := by
  intro l
  cases c <;> cases l <;> first | rfl | exact False.elim (h rfl)

theorem mayoria_obsta_iff (c : Calificacion) :
    obstaculo mayoria c = obsta ↔ c = improcedente := by
  cases c <;> decide

end ImputacionAFC

namespace Caso27722
open ImputacionAFC Lectura Calificacion Resultado

-- The trial court's finding is an input. The majority's conclusion is the
-- expected output on the disputed issue, never an input to obstaculo.
def antecedente : Calificacion := improcedente

theorem fallo : obstaculo mayoria antecedente = obsta := by decide
theorem voto : obstaculo disidencia antecedente = noObstaPorEsteMotivo := by decide
theorem lecturas_en_conflicto : comun antecedente = abierto := by decide

-- Synthetic alternatives. These are not additional cases.
theorem contrafactual :
    obstaculo mayoria desconocida = abierto ∧
    comun procedente = noObstaPorEsteMotivo := by decide

#eval obstaculo mayoria antecedente
#eval obstaculo disidencia antecedente
#eval comun antecedente
end Caso27722

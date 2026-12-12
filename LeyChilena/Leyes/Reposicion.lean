import LeyChilena.Kernel.Calendario
import LeyChilena.Kernel.Evidencia

/- Ley 19.880 arts. 1, 25, 45–47 y 59. La clasificación y la eficacia de la
   notificación son premisas. Una hipótesis especial bloquea la vía general. -/
namespace LeyChilena.Leyes.Reposicion
open LeyChilena.Kernel PruebaTemporal

inductive Via where
  | general | especial | sinClasificar
  deriving DecidableEq, Repr

def plazo : Via → Option Nat
  | .general => some 5
  | _ => none

def vencimiento (via : Via) (notificacion : Option Fecha) (zona : Option AmbitoFeriado) :
    Option Fecha := do
  let n ← plazo via
  let f ← notificacion
  let r ← plazoConCobertura .habilesAdminLey19880Art25 n f zona .directaEstadoDiario
  return r.fechaVencimiento

theorem sin_notificacion (v : Via) (z : Option AmbitoFeriado) :
    vencimiento v none z = none := by cases v <;> rfl

theorem desplaza_general (f : Option Fecha) (z : Option AmbitoFeriado) :
    vencimiento .especial f z = none ∧ vencimiento .sinClasificar f z = none :=
  ⟨rfl, rfl⟩

set_option maxRecDepth 8000 in
set_option maxHeartbeats 800000 in
theorem ejemplo_marzo :
    vencimiento .general (some ⟨2026,3,6⟩) none = some ⟨2026,3,13⟩ ∧
    revisar 13 14 [⟨.consta 13,16⟩] = .insuficiente ∧
    revisar 13 16 [⟨.consta 13,16⟩] = .acreditado := by decide

end LeyChilena.Leyes.Reposicion

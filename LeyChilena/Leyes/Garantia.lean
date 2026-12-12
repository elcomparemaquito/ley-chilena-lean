import LeyChilena.Kernel.Calendario
import LeyChilena.Kernel.Vigencia

/- Hipótesis de trabajo para productos durables. La compra elige versión.
   La recepción inicia el plazo. Ley 19.496 art. 21, Ley 21.398 art. quinto
   transitorio y Código Civil art. 48. Sin suspensiones ni extensión pactada. -/
namespace LeyChilena.Leyes.Garantia
open LeyChilena.Kernel

def meses (compra : Fecha) : Option Nat :=
  match seleccionarVersion "ley19496-art21" compra reglasHistoricas.toList with
  | .unica r => r.valorNumerico
  | _ => none

def sumarMeses (f : Fecha) (n : Nat) : Fecha :=
  let i := f.mes - 1 + n
  let a := f.anio + i / 12
  let m := i % 12 + 1
  ⟨a, m, min f.dia (diasEnMes a m)⟩

theorem transicion :
    meses ⟨2022,3,23⟩ = some 3 ∧ meses ⟨2022,3,24⟩ = some 6 := by decide

theorem fin_mes :
    sumarMeses ⟨2023,8,31⟩ 6 = ⟨2024,2,29⟩ ∧
    sumarMeses ⟨2024,8,31⟩ 6 = ⟨2025,2,28⟩ := by decide

end LeyChilena.Leyes.Garantia

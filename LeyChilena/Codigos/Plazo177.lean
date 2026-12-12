import LeyChilena.Kernel.Evidencia
import LeyChilena.Kernel.Calendario

/- Código del Trabajo, BCN 207436, art. 177 inciso primero.
   DT, https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf p. 2.
   Solo vía presencial ordinaria aplicable, sin cuotas. El usuario clasifica los
   respaldos disponibles al corte. Un documento ausente no prueba una omisión.
   Los naturales representan claves cronológicas, nunca duraciones. -/
set_option autoImplicit false
namespace Plazo177
open LeyChilena.Kernel

-- API histórica del primer piloto. Conserva los nombres usados en los estudios.
export LeyChilena.Kernel.PruebaTemporal
  (Valor Evidencia evaluar ambos refina estable exige_ambos no_anticipar futuro)
namespace Valor
export LeyChilena.Kernel.PruebaTemporal.Valor (si no abierto)
end Valor
open Valor

inductive Fase where
  | acreditado | pendiente | faltaEvidencia | omisionAcreditada
  deriving DecidableEq, Repr

open Fase

def fase (vence corte : Nat) (otorgamiento disponibilidad : Evidencia) : Fase :=
  match ambos (evaluar vence corte otorgamiento) (evaluar vence corte disponibilidad) with
  | si => acreditado
  | no => omisionAcreditada
  | abierto => if corte ≤ vence then pendiente else faltaEvidencia

/-- Independent branching order used in the picture. -/
def recorrido (vence corte : Nat) (a b : Valor) : Fase :=
  if a = si ∧ b = si then acreditado
  else if corte ≤ vence then pendiente
  else if a = no ∨ b = no then omisionAcreditada
  else faltaEvidencia

theorem diagrama_coincide (vence corte : Nat) (a b : Evidencia) :
    recorrido vence corte (evaluar vence corte a) (evaluar vence corte b) =
      fase vence corte a b := by
  unfold fase
  by_cases h : corte ≤ vence
  · have ha := no_anticipar vence corte h a
    have hb := no_anticipar vence corte h b
    cases ea : evaluar vence corte a <;> cases eb : evaluar vence corte b <;>
      simp_all [recorrido, ambos]
  · cases evaluar vence corte a <;> cases evaluar vence corte b <;>
      simp [recorrido, ambos, h]

theorem sin_respaldo (vence corte : Nat) (h : vence < corte) :
    fase vence corte .desconocida .desconocida = faltaEvidencia := by
  simp [fase, evaluar, ambos, Nat.not_le.mpr h]

theorem borde (vence : Nat) :
    fase vence vence (.consta vence) (.consta vence) = acreditado ∧
    fase vence vence (.consta vence) (.sinActoHasta vence) = pendiente ∧
    fase vence (vence + 1) (.consta vence) (.sinActoHasta vence) = omisionAcreditada := by
  simp [fase, evaluar, ambos]

/-- Día siguiente a la separación. Domingos y festivos no cuentan. -/
def vencimiento (separacion : Fecha) (ambito : Option AmbitoFeriado) : Option Fecha :=
  (plazoConCobertura .finiquitoArt177 10 separacion ambito .directaEstadoDiario).map
    (·.fechaVencimiento)

def clave (f : Fecha) : Nat := f.anio * 10000 + f.mes * 100 + f.dia

theorem ausencia_no_prueba_omision (vence corte : Nat) (d : Nat) :
    fase vence corte (.consta d) .desconocida ≠ omisionAcreditada := by
  by_cases h : d ≤ vence ∧ d ≤ corte <;> by_cases hc : corte ≤ vence <;>
    simp [fase, evaluar, h, hc, ambos]

/-- Con otorgamiento el día 9, la evidencia de disponibilidad el día 13 decide
    el resultado. La ausencia de evidencia el 14 deja la pregunta abierta. -/
theorem pago_al_limite_y_evidencia_ausente :
    fase 13 14 (.consta 9) (.consta 13) = acreditado ∧
    fase 13 14 (.consta 9) .desconocida = faltaEvidencia ∧
    fase 13 14 (.consta 9) (.sinActoHasta 13) = omisionAcreditada := by decide

#guard vencimiento ⟨2025,4,30⟩ none == some ⟨2025,5,13⟩
#guard vencimiento ⟨2030,12,31⟩ none == none
end Plazo177

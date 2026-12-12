import LeyChilena.Kernel.Calendario

/- Código Tributario, arts. 10, 123 bis letra a y 124. Se presupone la
   calificación del acto y la notificación efectiva. Sin cómputo judicial. -/
namespace LeyChilena.Codigos.ReposicionTributaria
open LeyChilena.Kernel

def vencimiento (acto124 : Option Bool) (notificacion : Fecha)
    (zona : Option AmbitoFeriado) : Option Fecha :=
  if acto124 = some true then
    (plazoConCobertura .habilesTributarioSIIArt10 30 notificacion zona .directaEstadoDiario).map
      (·.fechaVencimiento)
  else none

theorem exige_clasificacion (f : Fecha) (z : Option AmbitoFeriado) :
    vencimiento none f z = none ∧ vencimiento (some false) f z = none := ⟨rfl, rfl⟩
end LeyChilena.Codigos.ReposicionTributaria

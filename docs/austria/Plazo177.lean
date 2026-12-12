import LeyChilena.Codigos.Plazo177
import LeyChilena.Codigos.CodigoTrabajoFiniquito

/- Worked example for a methods report. This file is outside the product.
   CT art. 177, first paragraph, BCN 207436. Only the ordinary in-person route,
   where that paragraph applies, no instalments. The report documents the sources.
   The dates are civil day indices from separation. The deadline is an input.
   A reviewer must establish admissibility and completeness of evidence first.
   A receipt of payment and a signature are not substitutes for the two events. -/
set_option autoImplicit false
namespace Plazo177

open Valor Fase

/- Synthetic illustration only. Assume separation on 30 April 2025, with
   May 1 a holiday, Sundays May 4 and 11, no other applicable holidays.
   Count the ten eligible days in this supplied, finite calendar window. -/
def diasHabiles : List Nat := (List.range 14).filter (fun d => ![0, 1, 4, 11].contains d)
def limite : Nat := diasHabiles.getD 9 0
theorem calendario_ejemplo :
    diasHabiles = [2, 3, 5, 6, 7, 8, 9, 10, 12, 13] ∧ limite = 13 := by decide

def muestra : Fase := fase limite 14 (.consta 9) .desconocida
theorem caso : muestra = faltaEvidencia ∧
    fase limite 14 (.consta 9) (.consta 13) = acreditado ∧
    fase limite 14 (.consta 9) (.sinActoHasta 13) = omisionAcreditada := by decide

/-- Check the equality boundary that distinguishes > 6 from ≥ 6 in the library. -/
theorem fraccion_art163 :
    LeyChilena.Codigos.Finiquito.aniosComputablesArt163 3 6 true = 3 ∧
    LeyChilena.Codigos.Finiquito.aniosComputablesArt163 3 7 true = 4 := by decide

def terminales : List Fase := [acreditado, pendiente, faltaEvidencia, omisionAcreditada]

theorem marca_unica (f : Fase) : terminales.filter (fun t => decide (t = f)) = [f] := by
  cases f <;> decide

def ficha : Fase → String × String × String
  | acreditado => ("ok", "Ambos actos\nen plazo", "#D9F2E2")
  | pendiente => ("wait", "Plazo en curso", "#E6EDF6")
  | faltaEvidencia => ("unknown", "Evidencia\ninsuficiente", "#FFF0C4")
  | omisionAcreditada => ("miss", "Omisión en plazo\nacreditada", "#FCE0DC")

def nodo (actual t : Fase) : String :=
  let (id, label, color) := ficha t
  let style := if t = actual then ",penwidth=3,color=\"#945000\"" else ""
  id ++ " [label=\"" ++ label.replace "\n" "\\n" ++ "\",fillcolor=\"" ++ color ++ "\"" ++ style ++ "];"

-- Explanatory edges for this fixed scope. Only the selected phase comes from
-- the evaluation; the edge labels and their legal reading require review.
def dot (actual : Fase) : String :=
  String.intercalate "\n" ([
    "digraph Art177 {",
    "graph [bgcolor=\"white\",pad=0.25,nodesep=0.32,ranksep=0.45,labelloc=t,fontname=\"Arial\",fontsize=16,fontcolor=\"#10334A\",label=\"Finiquito presencial   ·   Art. 177 del Código del Trabajo\\nEjemplo al 14 de mayo de 2025\\n \"];",
    "node [shape=box,style=\"rounded,filled\",color=\"#547587\",fontcolor=\"#10334A\",fillcolor=\"#EDF4FA\",fontname=\"Arial\",fontsize=13,margin=\"0.20,0.12\"];",
    "edge [fontname=\"Arial\",fontsize=11,fontcolor=\"#28475B\",color=\"#547587\",arrowsize=0.7];",
    "start [label=\"Separación el 30 de abril\\nVencimiento el 13 de mayo\"];",
    "acts [label=\"¿Se acreditan el otorgamiento del finiquito\\ny la disponibilidad del pago dentro del plazo?\"];",
    "time [label=\"¿Venció el plazo?\"];",
    "proof [label=\"¿Se acreditó que faltó al menos\\nuno de los dos actos en plazo?\"];"
  ] ++ terminales.map (nodo actual) ++ [
    "start -> acts;",
    "acts -> ok [label=\" Sí\"];",
    "acts -> time [label=\" Falta acreditar uno o ambos\"];",
    "time -> wait [label=\" No\"];",
    "time -> proof [label=\" Sí\",style=dashed];",
    "proof -> unknown [label=\" No consta\"];",
    "proof -> miss [label=\" Sí\"];",
    "}"])

end Plazo177

def main : IO Unit := IO.println (Plazo177.dot Plazo177.muestra)

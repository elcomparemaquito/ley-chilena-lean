/-
  LintBoletines/AstIndicacion.lean
  AST formal para indicaciones y proyectos de ley del Congreso Nacional de Chile
  (inspirado en el *bill-linting* de Lexifina sobre H.R. 930).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.NormaCompleta
import LeyChilena.Kernel.Lint

namespace LeyChilena.LintBoletines

open LeyChilena.Kernel
open LeyChilena.Kernel.Lint

/-- Régimen de cómputo de días declarado en una indicación legislativa. -/
inductive RegimenDiasIndicacion where
  | diasHabilesAdmin
  | diasHabilesJudiciales
  | diasCorridos
  deriving Repr, DecidableEq, BEq

/-- Operación normativa elemental contenida en una indicación parlamentaria o del Ejecutivo. -/
inductive OperacionIndicacion where
  | derogarInciso (articulo : String) (inciso : String)
  | renumerarSubdivision (articulo : String) (anterior : String) (nuevo : String)
  | agregarNumeral (articulo : String) (numeral : String) (resumen : String)
  | modificarPlazo (articulo : String) (nuevoPlazoDias : Nat) (regimen : RegimenDiasIndicacion)
  | citarNorma (articulo : String) (idNormaCitada : Nat) (subdivisionCitada : Option String := none)
  deriving Repr, DecidableEq, BEq

/-- Indicación individual dentro de un boletín legislativo. -/
structure Indicacion where
  idIndicacion : String
  autor : String
  operacion : OperacionIndicacion
  deriving Repr, DecidableEq, BEq

/-- Proyecto de ley / boletín legislativo con su conjunto de indicaciones. -/
structure BoletinProyecto where
  boletin : String
  titulo : String
  idNormaObjetivo : Nat
  indicaciones : List Indicacion
  deriving Repr, DecidableEq, BEq

end LeyChilena.LintBoletines

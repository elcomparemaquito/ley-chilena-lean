import Lean
import LeyChilena

/- Reproduce the trust-boundary comparison in the accompanying audit.
   Read-only inventory of compiled declarations, including generated helpers.
   Run from the repository root after building the library. -/
open Lean Elab Command

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let mut modules : Nat := 0
  let mut total : Nat := 0
  let mut flagged : Nat := 0
  let mut theorems : Nat := 0
  let mut flaggedTheorems : Nat := 0
  let mut proofDeps : NameSet := {}
  for (modName, contents) in env.header.moduleNames.zip env.header.moduleData do
    if modName.getRoot != `LeyChilena then continue
    modules := modules + 1
    let mut count : Nat := 0
    for decl in contents.constNames do
      total := total + 1
      let axioms ← collectAxioms decl
      let outside := axioms.any (fun ax => ![``propext, ``Classical.choice, ``Quot.sound].contains ax)
      if outside then flagged := flagged + 1
      if let some (.thmInfo _) := env.find? decl then
        theorems := theorems + 1
        for ax in axioms do
          proofDeps := proofDeps.insert ax
        if outside then count := count + 1
    if count > 0 then
      logInfo m!"{modName}: {count} theorem declarations outside the three-axiom policy"
    flaggedTheorems := flaggedTheorems + count
  if total == 0 then throwError "Missing library"
  logInfo m!"Modules including root: {modules}. Declarations: {total}. Outside policy: {flagged}."
  logInfo m!"Theorem declarations: {theorems}. Outside policy: {flaggedTheorems}."
  logInfo m!"Theorem dependencies: {proofDeps.toList}"
  if flaggedTheorems > 0 then throwError "Theorems outside the three-axiom policy"

#print axioms LeyChilena.Analisis.Temporalidad.ley19880_art53_en_2025_es_2_anios
#print axioms LeyChilena.Constitucion.quorum_actual_loc_y_calificada
#eval LeyChilena.Constitucion.quorumExigido .leyOrganicaConst

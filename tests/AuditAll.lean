import Lean
import MyLaw

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let mut publicCount := 0
  let mut privateCount := 0
  let mut noAxioms := 0
  let mut propextOnly := 0
  let mut quotientAndPropext := 0
  for (name, info) in env.constants do
    let .thmInfo _ := info | continue
    let some index := env.getModuleIdxFor? name | continue
    let some owner := env.allImportedModuleNames[index.toNat]? | continue
    if !((`MyLaw).isPrefixOf owner) then continue
    if isPrivateName name then
      privateCount := privateCount + 1
    else
      publicCount := publicCount + 1
    let axioms ← collectAxioms name
    if axioms.isEmpty then
      noAxioms := noAxioms + 1
    else if axioms == #[`propext] then
      propextOnly := propextOnly + 1
    else if axioms.size == 2 && axioms.contains `propext && axioms.contains `Quot.sound then
      quotientAndPropext := quotientAndPropext + 1
    else
      throwError "{name} depends on unexpected axioms: {axioms}"
  if publicCount == 0 then throwError "No project theorems were found"
  logInfo m!"Theorems: {publicCount} public and {privateCount} private. No axioms: {noAxioms}; sole propext: {propextOnly}; propext and Quot.sound: {quotientAndPropext}."

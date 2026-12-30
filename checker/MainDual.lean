import Export
open Lean

/-- Export every constant (internal names included) whose defining module starts with
`--prefix=<P1,P2,...>` (module or module-prefix names; default `Wavetime`), together with its full dependency closure. -/
def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let (opts, mods) := args.partition (fun s => s.startsWith "--" && s.length ≥ 3)
  let pfx := (opts.find? (·.startsWith "--prefix=")).map (·.drop 9 |>.toString) |>.getD "Wavetime"
  let imports := mods.toArray.map fun mod => { module := Syntax.decodeNameLit ("`" ++ mod) |>.get! }
  let env ← importModules imports {}
  let names := env.header.moduleNames
  let pfxs := pfx.splitOn ","
  let inScope (c : Name) : Bool := match env.getModuleIdxFor? c with
    | some i => let m := (names[i.toNat]!).toString; pfxs.any (fun p => m == p || m.startsWith (p ++ "."))
    | none => false
  let constants := env.constants.toList.map Prod.fst |>.filter inScope
  IO.eprintln s!"selected {constants.length} constants from modules with prefix {pfx}"
  M.run env do
    let _ ← initState env opts
    dumpMetadata
    for c in constants do
      modify (fun st => { st with noMDataExprs := {} })
      dumpConstant c

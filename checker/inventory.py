#!/usr/bin/env python3
"""Inventory of a WavetimeP2 lean4export NDJSON export.

usage: inventory.py EXPORT.ndjson OUT.json [Draft.md]
"""
import json, re, sys
from pathlib import Path
from collections import Counter

src, out = Path(sys.argv[1]), Path(sys.argv[2])
draft_path = Path(sys.argv[3]) if len(sys.argv) > 3 else Path("Draft.md")
PFX = "WavetimeP2."

names = {0: ""}
kinds = {}
axioms = []
decls = {}
unsafe = []

for line in src.open():
    o = json.loads(line)
    if "in" in o:
        p = names[o["str"]["pre"]] if "str" in o else names[o["num"]["pre"]]
        s = o["str"]["str"] if "str" in o else str(o["num"]["i"])
        names[o["in"]] = (p + "." + s) if p else s
        continue
    if "axiom" in o:
        n = names[o["axiom"]["name"]]; kinds["axiom"] = kinds.get("axiom", 0) + 1; decls[n] = "axiom"; axioms.append(n)
    for k in ("def", "opaque", "thm", "quot"):
        if k in o:
            n = names[o[k]["name"]]; kinds[k] = kinds.get(k, 0) + 1; decls[n] = k
            if o[k].get("isUnsafe") or o[k].get("safety") in ("unsafe", "partial"):
                unsafe.append(n)
    if "inductive" in o:
        for part, key in (("types", "inductive"), ("ctors", "ctor"), ("recs", "rec")):
            for v in o["inductive"][part]:
                n = names[v["name"]]; kinds[key] = kinds.get(key, 0) + 1; decls[n] = key
                if v.get("isUnsafe"):
                    unsafe.append(n)

draft = draft_path.read_text(encoding="utf-8")
# Resolve project references of the form WavetimeP2.foo (including dotted names).
cited = sorted(set(re.findall(r"\b(WavetimeP2\.[A-Za-z_][A-Za-z0-9_.]*)", draft)))
unresolved = [c for c in cited if c not in decls]

project_names = [n for n in decls if n.startswith(PFX)]
public = [n for n in project_names if ".private." not in n and not n.startswith(PFX + "_private")]
private = [n for n in project_names if n not in public]
res = dict(
    export=str(src.name),
    export_bytes=src.stat().st_size,
    all_declarations=len(decls),
    all_by_kind=kinds,
    declarations=len(project_names),
    project_declarations=len(project_names),
    project_public_declarations=len(public),
    project_private_declarations=len(private),
    project_theorems=sum(1 for n in project_names if decls[n] == "thm"),
    project_public_theorems=sum(1 for n in public if decls[n] == "thm"),
    project_private_theorems=sum(1 for n in private if decls[n] == "thm"),
    project_defs=sum(1 for n in project_names if decls[n] in ("def", "opaque", "quot")),
    project_inductives=sum(1 for n in project_names if decls[n] == "inductive"),
    project_ctors=sum(1 for n in project_names if decls[n] == "ctor"),
    project_recs=sum(1 for n in project_names if decls[n] == "rec"),
    axioms=sorted(axioms),
    unsafe_or_partial=unsafe,
    cited_declarations=len(cited),
    cited_unresolved=unresolved,
    sorry_axiom_present="sorryAx" in decls,
    native_decide_axiom_present="Lean.ofReduceBool" in decls or "Lean.trustCompiler" in decls,
)
out.write_text(json.dumps(res, indent=1) + "\n", encoding="utf-8")
print(json.dumps(res, indent=1))

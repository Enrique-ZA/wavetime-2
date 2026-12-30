#!/usr/bin/env python3
"""Fingerprint the statement (type) of every project (WavetimeP2.*) declaration in a lean4export NDJSON file.

usage: statements.py EXPORT.ndjson OUT.json            -> {declaration name: fingerprint of its type}
       statements.py --compare BEFORE.json AFTER.json  -> differences between two fingerprint files
"""
import json, sys, hashlib, re

PFX = ("WavetimeP2.",)
AUX = re.compile(r"^(_.*|match_\d+|eq_\d+|eq_def|splitter|else_eq|proof_\d+)$")

def H(*parts):
    return hashlib.blake2b(repr(parts).encode(), digest_size=12).digest()

if sys.argv[1] == "--compare":
    a, b = (json.load(open(p)) for p in sys.argv[2:4])
    changed = sorted(n for n in a.keys() & b.keys() if a[n] != b[n])
    res = dict(
        before=len(a),
        after=len(b),
        common=len(a.keys() & b.keys()),
        changed=changed,
        only_before=sorted(a.keys() - b.keys()),
        only_after=sorted(b.keys() - a.keys()),
    )
    print(json.dumps(res, indent=1))
    sys.exit(0 if not changed and not res["only_before"] and not res["only_after"] else 1)

names, levels, exprs, out = {0: ""}, {0: H("zero")}, {}, {}
for line in open(sys.argv[1]):
    o = json.loads(line)
    if "in" in o:
        if "str" in o:
            p = names[o["str"]["pre"]]
            s = o["str"]["str"]
        else:
            p = names[o["num"]["pre"]]
            s = str(o["num"]["i"])
        names[o["in"]] = (p + "." + s) if p else s
    elif "il" in o:
        k = next(k for k in o if k != "il")
        v = o[k]
        levels[o["il"]] = H(k, names[v]) if k == "param" else H(k, *(levels[x] for x in (v if isinstance(v, list) else [v])))
    elif "ie" in o:
        k = next(k for k in o if k != "ie")
        v = o[k]
        if k == "bvar":
            h = H(k, v)
        elif k == "sort":
            h = H(k, levels[v])
        elif k == "const":
            h = H(k, names[v["name"]], *(levels[u] for u in v["us"]))
        elif k == "app":
            h = H(k, exprs[v["fn"]], exprs[v["arg"]])
        elif k in ("lam", "forallE"):
            h = H(k, v["binderInfo"], exprs[v["type"]], exprs[v["body"]])
        elif k == "letE":
            h = H(k, exprs[v["type"]], exprs[v["value"]], exprs[v["body"]], v.get("nondep"))
        elif k == "proj":
            h = H(k, names[v["typeName"]], v["idx"], exprs[v["struct"]])
        elif k in ("natVal", "strVal"):
            h = H(k, v)
        elif k == "mdata":
            h = exprs[v["expr"]]
        else:
            raise SystemExit(f"unknown expression kind {k}")
        exprs[o["ie"]] = h
    else:
        for kind in ("axiom", "def", "opaque", "thm", "quot"):
            if kind in o:
                d = o[kind]
                n = names[d["name"]]
                if n.startswith(PFX) and not any(AUX.match(c) for c in n.split(".")):
                    out[n] = H(kind, tuple(names[x] for x in d["levelParams"]), exprs[d["type"]]).hex()
        if "inductive" in o:
            for part in ("types", "ctors", "recs"):
                for d in o["inductive"][part]:
                    n = names[d["name"]]
                    if n.startswith(PFX) and not any(AUX.match(c) for c in n.split(".")):
                        out[n] = H(part, tuple(names[x] for x in d["levelParams"]), exprs[d["type"]]).hex()

json.dump(out, open(sys.argv[2], "w"), indent=0, sort_keys=True)
print(f"{len(out)} project declarations fingerprinted")

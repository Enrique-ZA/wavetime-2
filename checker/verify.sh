#!/usr/bin/env bash
# Quick verification helper for WavetimeP2.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LOGS="$ROOT/checker"
cd "$ROOT/lean"
lake build WavetimeP2
cd "$ROOT"
python3 - <<'PY' > "$LOGS/sorry.log"
import re
from pathlib import Path
root = Path("lean/WavetimeP2")
files = sorted(root.glob("*.lean")) + [Path("lean/WavetimeP2.lean")]
bad_sorry, bad_admit, bad_native, bad_axiom, bad_unsafe, bad_partial = [], [], [], [], [], []
for f in files:
    src = re.sub(r"/-.*?-/", "", f.read_text(encoding="utf-8"), flags=re.S)
    src = re.sub(r"--[^\n]*", "", src)
    if re.search(r"\bsorry\b", src): bad_sorry.append(str(f))
    if re.search(r"\badmit\b", src): bad_admit.append(str(f))
    if re.search(r"\bnative_decide\b", src): bad_native.append(str(f))
    if re.search(r"^\s*axiom\b", src, re.M): bad_axiom.append(str(f))
    if re.search(r"\bunsafe\b", src): bad_unsafe.append(str(f))
    if re.search(r"\bpartial\b", src): bad_partial.append(str(f))
print(f"files={len(files)} sorry={len(bad_sorry)} {bad_sorry} admit={len(bad_admit)} {bad_admit} native_decide={len(bad_native)} {bad_native} custom_axiom={len(bad_axiom)} {bad_axiom} unsafe={len(bad_unsafe)} partial={len(bad_partial)}")
assert not (bad_sorry or bad_admit or bad_native or bad_axiom or bad_unsafe or bad_partial)
PY
cat "$LOGS/sorry.log"
printf 'VERIFICATION PASSED\n'

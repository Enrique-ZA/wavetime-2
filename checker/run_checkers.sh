#!/usr/bin/env bash
# Independent four-kernel verification of WavetimeP2 (Lean v4.36.0).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
LOGS="$HERE"
WORK="${1:-$HOME/.capy/work/wavetimep2-checker}"
mkdir -p "$WORK" "$LOGS"

LH="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0"
NANODA="$HOME/tools-ext/nanoda_lib/target/release/nanoda_bin"
EXP="$HOME/tools-ext/lean4export-4360/.lake/build/bin/lean4export_dual"
CONLECHE="$LH/bin/con-leche"
CONRON="$LH/bin/con-ron"
OUT="${EXPORT_OUT:-$WORK/wavetimep2.ndjson}"

cd "$ROOT/lean"
lake build WavetimeP2 > "$LOGS/lake-build.log" 2>&1

/usr/bin/time -f "export wall %e s, max RSS %M KiB" \
  lake env "$EXP" WavetimeP2 --prefix=WavetimeP2 > "$OUT" 2> "$LOGS/export.err"
sha256sum "$OUT" | sed "s#$OUT#wavetimep2.ndjson#" > "$LOGS/export.sha256"
stat -c '%s bytes' "$OUT" >> "$LOGS/export.sha256"

cat > "$WORK/wavetimep2-nanoda.json" <<JSON
{"export_file_path": "$OUT", "use_stdin": false, "num_threads": 6, "stack_size_bytes": 268435456,
 "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"], "unpermitted_axiom_hard_error": true,
 "nat_extension": true, "string_extension": true, "print_axioms": true, "pp_to_stdout": true, "print_success_message": true}
JSON

# Kernel 2: nanoda
{ echo "nanoda_lib 0da9f98 (0.4.32); export from $($LH/bin/lean --version)"
  set +e; /usr/bin/time -f "wall %e s, max RSS %M KiB" "$NANODA" "$WORK/wavetimep2-nanoda.json" 2>&1; rc=$?; set -e; echo "exit=$rc"; } > "$LOGS/nanoda.log"

# Kernel 3: con-leche
{ echo "con-leche --verified"
  set +e; CON_LECHE_VERBOSE=1 /usr/bin/time -f "wall %e s, max RSS %M KiB" "$CONLECHE" --verified --jobs=6 --progress=10000 "$OUT" 2>&1; rc=$?; set -e; echo "exit=$rc"; } > "$LOGS/conleche.log"

# Kernel 4: con-ron
{ echo "con-ron --verified"
  set +e; CON_LECHE_VERBOSE=1 /usr/bin/time -f "wall %e s, max RSS %M KiB" "$CONRON" --verified --jobs=6 --progress=10000 "$OUT" 2>&1; rc=$?; set -e; echo "exit=$rc"; } > "$LOGS/conron.log"

# Inventory and statement fingerprints
python3 "$HERE/inventory.py" "$OUT" "$HERE/inventory.json" "$ROOT/Draft.md" > "$LOGS/inventory.log"
python3 "$HERE/statements.py" "$OUT" "$HERE/statements.json" > "$LOGS/statements.log"

# Five negative controls in isolated work tree (never in lean/)
N="$WORK/negctl-4360"; rm -rf "$N"; mkdir -p "$N/NegCtl"
echo 'theorem negctl_sorry : 1 = 2 := sorry' > "$N/NegCtl/Sorry.lean"
echo 'theorem negctl_native : 2 ^ 20 = 1048576 := by native_decide' > "$N/NegCtl/Native.lean"
printf 'axiom negctl_ax : False\ntheorem negctl_false : 1 = 2 := negctl_ax.elim\n' > "$N/NegCtl/Axiom.lean"
echo 'theorem negctl_four : 2 + 2 = 4 := rfl' > "$N/NegCtl/Tamper.lean"
{ for m in Sorry Native Axiom Tamper; do
    (cd "$N" && "$LH/bin/lean" -R . -o "NegCtl/$m.olean" "NegCtl/$m.lean" >/dev/null 2>&1)
    LEAN_PATH="$N:$LH/lib/lean" "$EXP" "NegCtl.$m" --prefix=NegCtl > "$N/$m.ndjson" 2>/dev/null
  done
  lit=$(grep -o '{"ie":[0-9]*,"natVal":"4"}' "$N/Tamper.ndjson" | head -1)
  sed "s/$lit/${lit/\"4\"/\"5\"}/" "$N/Tamper.ndjson" > "$N/Tampered.ndjson"
  for m in Sorry Native Axiom Tamper Tampered; do
    sed "s#$OUT#$N/$m.ndjson#; s/\"num_threads\": 6/\"num_threads\": 1/" "$WORK/wavetimep2-nanoda.json" > "$N/$m.json"
    set +e
    nm=$("$NANODA" "$N/$m.json" 2>&1 | grep -v '^$\|run with\|^axiom' | head -1 | cut -c1-140)
    "$NANODA" "$N/$m.json" >/dev/null 2>&1; nc=$?
    cl=$("$CONLECHE" --verified --jobs=1 "$N/$m.ndjson" 2>&1 | grep -v '^con-leche: \(parse\|install\|check\|done\|1 inductive\)' | tail -1 | cut -c1-160)
    "$CONLECHE" --verified --jobs=1 "$N/$m.ndjson" >/dev/null 2>&1; cc=$?
    cr=$("$CONRON" --verified --jobs=1 "$N/$m.ndjson" 2>&1 | grep -v '^con-ron: \(parse\|install\|check\|done\|1 inductive\)' | tail -1 | cut -c1-160)
    "$CONRON" --verified --jobs=1 "$N/$m.ndjson" >/dev/null 2>&1; rc_cr=$?
    set -e
    echo "$m: nanoda exit=$nc :: $nm"
    echo "$m: con-leche exit=$cc :: $cl"
    echo "$m: con-ron exit=$rc_cr :: $cr"
  done; } > "$LOGS/negative-controls.log"

echo "=== nanoda ==="; tail -n 3 "$LOGS/nanoda.log"
echo "=== con-leche ==="; tail -n 4 "$LOGS/conleche.log"
echo "=== con-ron ==="; tail -n 4 "$LOGS/conron.log"
echo "=== negative controls ==="; cat "$LOGS/negative-controls.log"

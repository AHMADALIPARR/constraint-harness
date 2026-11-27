#!/bin/sh
# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# End-to-end integration test for constraint-harness.
# One document, parallel-example.mxml, through every stage:
#   (a) compile with mxml.wasm -> IR (integration/check.js)
#   (b) run the IR in vm.wasm -> all 3 tasks DONE, ledger chain verifies
#   (c) ASP facts via asp/facts.js + clingo solve -> OPTIMUM makespan 2
#   (d) replay the IR -> ledger hash matches (integration/check.js)
# Exits 0 only when every stage agrees: the VM topological order and
# the ASP rank must both put t3 last, and the replay must reproduce
# the ledger. Run from anywhere; the script resolves the repo root
# from its own path. Requires node and clingo; builds the wasm first
# when it is missing (make all at the repo root).
set -e

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/.." && pwd)
MXML_WASM="$ROOT/mxml/build/mxml.wasm"
VM_WASM="$ROOT/vm/build/vm.wasm"
DOC="$ROOT/mxml/tests/valid/parallel-example.mxml"
NODE=${NODE:-node}
CLINGO=${CLINGO:-clingo}

command -v "$NODE" >/dev/null 2>&1 || { echo "FAIL integration: node not found"; exit 1; }
command -v "$CLINGO" >/dev/null 2>&1 || { echo "FAIL integration: clingo not found"; exit 1; }

if [ ! -f "$MXML_WASM" ] || [ ! -f "$VM_WASM" ]; then
  echo "== integration: wasm missing, building (make all) =="
  make -C "$ROOT" all >/dev/null || { echo "FAIL integration: make all"; exit 1; }
fi

echo "== integration: wasm stages (compile -> VM -> replay) =="
CHECK_OUT=$("$NODE" "$HERE/check.js" --mxml "$MXML_WASM" --vm "$VM_WASM" --doc "$DOC") \
  || { echo "$CHECK_OUT"; echo "FAIL integration: check.js"; exit 1; }
echo "$CHECK_OUT"

VM_ORDER=$(printf '%s\n' "$CHECK_OUT" | sed -n 's/^VM_ORDER=//p')
REPLAY=$(printf '%s\n' "$CHECK_OUT" | sed -n 's/^REPLAY=//p')
FINAL_HASH=$(printf '%s\n' "$CHECK_OUT" | sed -n 's/^LEDGER_FINAL_HASH=//p')
[ "$REPLAY" = "OK" ] || { echo "FAIL integration: replay not OK"; exit 1; }
[ -n "$FINAL_HASH" ] || { echo "FAIL integration: no ledger final hash"; exit 1; }
# VM order must be exactly 0,1,2 (t3 last).
[ "$VM_ORDER" = "0,1,2" ] || { echo "FAIL integration: VM order [$VM_ORDER] != [0,1,2]"; exit 1; }
echo "PASS integration: VM order [${VM_ORDER}], ledger final hash ${FINAL_HASH}"

echo "== integration: ASP stages (facts -> clingo solve) =="
FACTS=$(mktemp --suffix=.lp)
OUT=$(mktemp)
trap 'rm -f "$FACTS" "$OUT"' EXIT INT TERM
"$NODE" "$ROOT/asp/facts.js" --wasm "$MXML_WASM" "$DOC" > "$FACTS" \
  || { echo "FAIL integration: facts.js"; exit 1; }
set +e
"$CLINGO" "$ROOT/asp/constitution.lp" "$ROOT/asp/dependencies.lp" \
  "$ROOT/asp/resources.lp" "$ROOT/asp/temporal.lp" "$ROOT/asp/optimization.lp" \
  "$FACTS" --opt-mode=optN > "$OUT" 2>&1
EC=$?
set -e
[ "$EC" -eq 30 ] || { echo "FAIL integration: clingo exit $EC (want 30 OPTIMUM)"; cat "$OUT"; exit 1; }
grep -q "OPTIMUM FOUND" "$OUT" || { echo "FAIL integration: OPTIMUM FOUND not in output"; cat "$OUT"; exit 1; }
grep -q "makespan(2)" "$OUT" || { echo "FAIL integration: makespan(2) missing"; cat "$OUT"; exit 1; }
grep -q "rank(t1,0)" "$OUT" || { echo "FAIL integration: rank(t1,0) missing"; cat "$OUT"; exit 1; }
grep -q "rank(t2,0)" "$OUT" || { echo "FAIL integration: rank(t2,0) missing"; cat "$OUT"; exit 1; }
grep -q "rank(t3,1)" "$OUT" || { echo "FAIL integration: rank(t3,1) missing"; cat "$OUT"; exit 1; }
grep -q "start(t3,1)" "$OUT" || { echo "FAIL integration: start(t3,1) missing"; cat "$OUT"; exit 1; }
grep -q "end(t3,2)" "$OUT" || { echo "FAIL integration: end(t3,2) missing"; cat "$OUT"; exit 1; }
grep -q "admissible(t3)" "$OUT" || { echo "FAIL integration: admissible(t3) missing"; cat "$OUT"; exit 1; }
echo "PASS integration: ASP OPTIMUM FOUND, makespan 2, t3 after t1 and t2"

# Cross-stage agreement: the ASP rank (t1=0, t2=0, t3=1) and the VM
# topological order (0,1,2) both put t3 last. The solver and the
# runtime agree on the execution order.
echo "PASS integration: VM order and ASP rank agree (t3 last in both)"
echo "all integration stages passed"

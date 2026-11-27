#!/bin/sh
# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# Benchmarks for constraint-harness: wall-clock time for each stage.
# Times the same commands the root Makefile runs, with `date +%s%N`
# (nanosecond resolution, integer arithmetic — no bc needed).
# as3 and formal are timed from a clean state (make clean / rm -rf
# .lake/build) so the numbers are the full build, not a no-op
# incremental run. Every stage must exit 0 or the script fails.
# Usage: ./run.sh [--out <file>] — prints a timing table to stdout,
#   and writes it to <file> when --out is given.
# Requires: node, clingo, xsltproc, xmllint, lake, make, date.

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/.." && pwd)
OUT=""
while [ $# -gt 0 ]; do
  case "$1" in
    --out) OUT="$2"; shift 2 ;;
    *) echo "usage: run.sh [--out <file>]"; exit 2 ;;
  esac
done

LAKE=${LAKE:-$(command -v lake || echo "$HOME/.elan/toolchains/leanprover--lean4---v4.34.1/bin/lake")}
for tool in node clingo xsltproc xmllint make; do
  command -v "$tool" >/dev/null 2>&1 || { echo "FAIL benchmarks: $tool not found"; exit 1; }
done
[ -x "$LAKE" ] || { echo "FAIL benchmarks: lake not found at $LAKE"; exit 1; }

# now_ms: current time in milliseconds since the epoch.
now_ms() { echo $(( $(date +%s%N) / 1000000 )); }

# time_stage <name> <workdir> <command...>
# Runs the command in the workdir, prints its last line as proof it
# ran green, and appends "name<TAB>ms" to the results file.
RESULTS=$(mktemp)
trap 'rm -f "$RESULTS"' EXIT INT TERM
time_stage() {
  name=$1; dir=$2; shift 2
  start=$(now_ms)
  out=$( (cd "$dir" && "$@" 2>&1) ) || { echo "$out"; echo "FAIL benchmarks: $name"; exit 1; }
  end=$(now_ms)
  ms=$(( end - start ))
  last=$(printf '%s\n' "$out" | tail -1)
  printf '%-28s %6d ms  %s\n' "$name" "$ms" "$last"
  printf '%s\t%d\n' "$name" "$ms" >> "$RESULTS"
}

echo "constraint-harness benchmarks"
echo "date: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
echo "host: $(nproc 2>/dev/null || echo '?') CPUs, $(free -m 2>/dev/null | awk '/^Mem:/ {print $2" MiB"}' || echo '?')"
echo "node: $(node --version)"
echo "clingo: $(clingo --version | head -1)"
echo "asc: $("$HOME/workspace/.tools/mxml-asc/node_modules/.bin/asc" --version)"
echo "xsltproc: $(xsltproc --version 2>&1 | head -1)"
echo "xmllint: $(xmllint --version 2>&1 | head -1)"
echo "lake: $("$LAKE" --version)"
echo ""

TOTAL_START=$(now_ms)
time_stage "mxml make test" "$ROOT/mxml" make test
time_stage "mxml make verify-reject" "$ROOT/mxml" make verify-reject
time_stage "vm make test" "$ROOT/vm" make test
time_stage "asp make test" "$ROOT/asp" make test
time_stage "asp make solve" "$ROOT/asp" make solve
time_stage "as3 make all (clean)" "$ROOT/as3" sh -c 'make clean >/dev/null && make all'
time_stage "formal lake build (clean)" "$ROOT/formal" sh -c "rm -rf .lake/build && $LAKE build"
time_stage "integration run.sh" "$ROOT/integration" ./run.sh
TOTAL_END=$(now_ms)
TOTAL_MS=$(( TOTAL_END - TOTAL_START ))

echo ""
printf '%-28s %6d ms\n' "TOTAL" "$TOTAL_MS"
echo ""

if [ -n "$OUT" ]; then
  {
    echo "constraint-harness benchmarks"
    echo "date: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
    while IFS="$(printf '\t')" read -r name ms; do
      printf '%s: %d ms\n' "$name" "$ms"
    done < "$RESULTS"
    printf 'TOTAL: %d ms\n' "$TOTAL_MS"
  } > "$OUT"
  echo "wrote $OUT"
fi

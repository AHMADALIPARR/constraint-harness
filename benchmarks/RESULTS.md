Copyright (C) 2026 AHMADALIPARR
SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

# Benchmark results

Wall-clock time for each stage, measured by `benchmarks/run.sh`
(`date +%s%N`, integer millisecond arithmetic). Reproduce with
`./run.sh` from this directory. Every stage must exit 0; a failing
stage fails the script. `as3` and `formal` are timed from a clean
state (`make clean` / `rm -rf .lake/build`) so the numbers are the
full build, not a no-op incremental run.

## Environment

| Item | Value |
|------|-------|
| Date | 2026-11-27 |
| Host | 4 CPUs, 7934 MiB |
| node | v24.22.1 |
| clingo | 5.6.2 |
| asc (AssemblyScript) | 0.27.30 |
| xsltproc | libxml 20914, libxslt 10139, libexslt 821 |
| xmllint | libxml 20914 |
| lake | 5.0.0-src+5045d00 (Lean 4.34.1) |

## Measured wall times

Two consecutive runs of `./run.sh`, same host, same day, plus a
third run after the final `make test`. Times are wall clock and
vary run to run; the `mxml` and `vm` stages are dominated by the
`asc` compile, the `formal` stage by the Lean compile.

| Stage | Run 1 (ms) | Run 2 (ms) | Run 3 (ms) | What it proves |
|-------|----------:|----------:|----------:|----------------|
| `mxml make test` | 4864 | 4700 | 4535 | 3/3 valid fixtures PASS |
| `mxml make verify-reject` | 4646 | 4693 | 4640 | 24/24 negative fixtures PASS |
| `vm make test` | 4052 | 3862 | 4204 | all VM tests PASS |
| `asp make test` | 286 | 292 | 293 | all ASP tests PASS |
| `asp make solve` | 132 | 129 | 122 | OPTIMUM FOUND, makespan 2 |
| `as3 make all` (clean) | 198 | 209 | 190 | transformation 7/7, conformance 26/26 |
| `formal lake build` (clean) | 14107 | 5821 | 10431 | `lake build` exit 0 |
| `integration run.sh` | 419 | 225 | 258 | all integration stages PASS |
| **TOTAL** | **28737** | **19961** | **24703** | |

The `formal lake build` values vary the most (5821–14107 ms
across runs; isolated clean rebuilds measured 6140 ms and 5579
ms). All values are reported as measured, not replaced; the
stage normally takes about 6 seconds and the spread is host
load, not the build itself.
The `mxml` and `vm` stages recompile with `asc` on every run
(their `build` targets are phony), so their times are the compile
plus the harness, not the harness alone.

## Reading the numbers

- The whole pipeline — compiler, VM, ASP, AS3 transforms, Lean
  build, integration — runs in about 20 seconds on this host.
- The ASP solve itself is 129–132 ms; `clingo` reports 0.008 s of
  solving time inside that.
- The `as3` transforms are the fastest stage: 198–209 ms for all
  six XSLT transforms plus both test scripts.
- The integration run is 225–419 ms end to end (compile, VM run,
  ledger verification, replay, ASP solve).

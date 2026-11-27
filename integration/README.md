Copyright (C) 2026 AHMADALIPARR
SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

# Integration test

End-to-end test for constraint-harness. One document,
`mxml/tests/valid/parallel-example.mxml`, through every stage of
the pipeline, in one flow, with cross-stage agreement checks. The
stages are not tested in isolation here — that is what each
subsystem's own test suite does. This test proves the stages agree
with each other on the same document.

## What it runs

```
parallel-example.mxml
  (a) mxml.wasm run()            -> IR blob (733 bytes, 25 instructions)
  (b) vm.wasm loadIR + run()     -> order [0,1,2], 3 tasks DONE,
                                    ledger 20 entries, trace 9 entries
  (c) asp/facts.js + clingo      -> OPTIMUM FOUND, makespan 2
  (d) vm.wasm replay()           -> ledger reproduced; tampered
                                    replay rejected with E_REPLAY
```

`run.sh` is the driver (POSIX shell). `check.js` is the wasm
driver (node): it loads both modules, compiles the document,
runs the real IR bytes in the VM, verifies the ledger hash chain
with Node's `crypto`, and replays. `run.sh` then generates ASP
facts from the same document with `asp/facts.js`, solves with all
five `.lp` programs (`clingo --opt-mode=optN`), and cross-checks
the results.

## Agreement checks

The test exits 0 only when every stage agrees:

- The IR header is `MIR1`, version 1, and the blob length is
  exactly `16 + instrCount * 24 + poolLen`.
- The VM run returns `E_OK`, all 3 tasks end `DONE`, and the
  topological order is exactly `[0,1,2]`.
- The ledger has 20 entries (1 `SEAL` + 3 `ASSERT` + 5 per task x
  3 + 1 `HALT`) and its hash chain verifies entry by entry against
  an independent recomputation.
- The trace has 9 entries (3 state transitions per task).
- Replay reproduces the ledger (final hash matches); a tampered
  final hash is rejected with `E_REPLAY`.
- The ASP solve finds `OPTIMUM FOUND` with `makespan(2)`,
  `rank(t1,0) rank(t2,0) rank(t3,1)`, `start(t3,1)`, `end(t3,2)`,
  and `admissible(t3)`.
- The VM topological order and the ASP rank agree: both put t3
  last. The runtime and the solver agree on the execution order.

## How to run

```sh
./run.sh            # from integration/
make test           # from the repo root (runs this with the rest)
```

Requires `node` and `clingo`. If either wasm is missing, `run.sh`
builds it first (`make all` at the repo root). The document hash
is `d574d0bddaa9664740148c0df77d86db` (the Python baseline hash);
the ledger final hash for this document is
`8b383757a5be519acc54b24b0f6a0828`.

## Files

| File | What it is |
|------|------------|
| `run.sh` | Shell driver: wasm stages, ASP solve, cross-checks |
| `check.js` | Node driver: compile, VM run, ledger chain, replay |
| `README.md` | This file |

<!-- Copyright (C) 2026 AHMADALIPARR -->
<!-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->

# constraint-harness — formal verification

Lean 4 formal verification of the constraint-harness MXML pipeline.
Plain Lean 4 only (no Mathlib, no external dependencies beyond the
Lean toolchain). Every theorem is proved; there is no `sorry`, no
`admit` tactic, and no `axiom` declaration anywhere.

## Build

```sh
cd formal
lake build
```

Requires Lean 4.34.1 (see `lean-toolchain`). `lake build` exits 0.

## Files

| File | Proves |
|---|---|
| `Formal/Schema.lean` | The MXML document model (`Limits`, `CommandDecl`, `TaskDecl`, `RuntimeConfig`, `MXMLDocument`) and the 30 error codes as an inductive type. Error codes are distinct and injectively numbered 0–29 (`ErrorCode.toNat_injective`, `ErrorCode.distinct`); the limits check is decidable (`limitsOk_decidable`) and `validateLimits` returns none exactly when the limits hold (`validateLimits_none_iff`). |
| `Formal/Semantics.lean` | Operational semantics: task states (Pending, Admitted, Running, Done, Rejected) and the `Step` transition relation. Admission soundness: a task is admitted only if its command exists and all its dependencies are Done (`admission_soundness`); admission requires Pending (`admit_requires_pending`) and a declared command (`admit_requires_command`); a Rejected task never transitions to Done (`rejected_never_done`). Admissibility `Admit` is the conjunction of the constitutional axiom predicates, with `Admit_nil`, `Admit_cons`, `Admit_append`, `Admit_mono`, `Admit_singleton`. |
| `Formal/DAG.lean` | The dependency DAG: reachability (`Reaches`, transitive closure), acyclicity, and topological orderings. (a) An acyclic graph has a topological ordering (`exists_topoOrder`, via source removal). (b) Every topological ordering respects `∀ (u,v) ∈ E, τ(u) < τ(v)` (`topoOrder_respects_edges`). |
| `Formal/Resources.lean` | Resource conservation: budget `(maxWorkers, maxToolCalls)`, `reserve`/`release`, and the invariant that active consumption never exceeds the budget. `reserve` preserves the invariant when the new consumption fits (`reserve_preserves`); `release` always preserves it (`release_preserves`); the invariant is maintained over any valid sequence of steps (`invariant_maintained`, induction on the step list). |
| `Formal/Determinism.lean` | Deterministic compilation: the compiler `emitIR : MXMLDocument → IR` is a pure function of the document fields (one ASSERT per axiom, per-task DEPEND/BIND/RESERVE/ADMIT/DISPATCH/VERIFY/RELEASE, then SEAL, HALT). Equal documents emit equal IR (`emitIR_congr`, `emitIR_fields`, `emitIR_runtime`); every program ends in SEAL then HALT (`emitIR_ends_seal_halt`); the ledger hash is a pure fold over the IR, so replay is deterministic (`replay_congr`, `replay_emitIR`, `replay_fields`). |
| `Formal.lean` | Root module; imports all five files. |
| `Audit.lean` | `#print axioms` for the 21 main theorems. Run with `lake env lean Audit.lean`. |
| `lakefile.lean` | Lean project `constraint-harness-formal`, Lean v4.34.1, no dependencies. |

## Axiom audit

Run: `lake env lean Audit.lean`. Result: **no `sorryAx`**.
Every theorem depends only on the standard Lean axioms `propext`
and `Quot.sound`, or on no axioms at all.

| Theorem | Axioms |
|---|---|
| `ErrorCode.toNat_injective` | none |
| `ErrorCode.distinct` | none |
| `validateLimits_none_iff` | propext, Quot.sound |
| `MXMLDocument.ext` | propext |
| `admission_soundness` | none |
| `admit_requires_pending` | none |
| `admit_requires_command` | none |
| `rejected_never_done` | propext |
| `Admit_mono` | none |
| `exists_topoOrder` | propext, Quot.sound |
| `topoOrder_respects_edges` | propext, Quot.sound |
| `exists_source` | propext, Quot.sound |
| `reserve_preserves` | propext |
| `release_preserves` | propext, Quot.sound |
| `invariant_maintained` | propext, Quot.sound |
| `emitIR_congr` | none |
| `emitIR_fields` | propext |
| `emitIR_runtime` | none |
| `replay_congr` | none |
| `replay_emitIR` | none |
| `emitIR_ends_seal_halt` | propext |

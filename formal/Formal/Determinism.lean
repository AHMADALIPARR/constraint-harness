-- Copyright (C) 2026 AHMADALIPARR
-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
-- Deterministic compilation for constraint-harness.
--
-- The compiler is a pure function emitIR : MXMLDocument -> IR, defined
-- only from the document's fields. The IR mirrors the instruction set
-- in mxml/ir.as: ADMIT, REJECT, ASSERT, DEPEND, BIND, RESERVE,
-- RELEASE, DISPATCH, VERIFY, SEAL, HALT. Emission is one ASSERT per
-- constitutional axiom, then per task DEPEND per dep, BIND per input,
-- RESERVE, ADMIT, DISPATCH, VERIFY, RELEASE, then SEAL and HALT.
-- The ledger hash is a pure fold over the IR, so replay is
-- deterministic: equal documents emit equal IR, and equal IR replays
-- to equal ledger hashes. There is no hidden state anywhere in the
-- pipeline.

import Formal.Schema

namespace ConstraintHarness

/-- The IR instruction set. Mirrors the opcodes in mxml/ir.as. -/
inductive Instr where
  | admit (task : String)
  | reject (task : String)
  | assert (ax : String)
  | depend (task dep : String)
  | bind (task field : String)
  | reserve (task : String)
  | release (task : String)
  | dispatch (task : String)
  | verify (task : String)
  | seal
  | halt
  deriving DecidableEq, Repr

/-- The emitted program: a list of instructions. -/
abbrev IR := List Instr

/-- Emit the instructions for one task: DEPEND per dep, BIND per
    input, then RESERVE, ADMIT, DISPATCH, VERIFY, RELEASE. -/
def emitTask (t : TaskDecl) : IR :=
  (t.deps.map fun d => Instr.depend t.id d) ++
  (t.inputs.map fun i => Instr.bind t.id i.1) ++
  [Instr.reserve t.id, Instr.admit t.id, Instr.dispatch t.id,
   Instr.verify t.id, Instr.release t.id]

/-- Emit the whole document: one ASSERT per constitutional axiom,
    then the per-task instructions, then SEAL and HALT. -/
def emitIR (d : MXMLDocument) : IR :=
  (d.runtime.axioms.map Instr.assert) ++
  (d.runtime.tasks.flatMap emitTask) ++
  [Instr.seal, Instr.halt]

/-- The compiler is a function: equal documents emit equal IR. -/
theorem emitIR_congr {x y : MXMLDocument} (h : x = y) :
    emitIR x = emitIR y := by rw [h]

/-- Emission depends only on the document fields: two documents with
    equal fields emit equal IR. -/
theorem emitIR_fields {x y : MXMLDocument}
    (hv : x.version = y.version) (hr : x.runtime = y.runtime)
    (hh : x.hash = y.hash) : emitIR x = emitIR y :=
  emitIR_congr (MXMLDocument.ext hv hr hh)

/-- Emission depends only on the runtime config it reads: equal
    runtime configs give equal IR, whatever the version or hash. -/
theorem emitIR_runtime {x y : MXMLDocument}
    (hr : x.runtime = y.runtime) : emitIR x = emitIR y := by
  unfold emitIR
  rw [hr]

/-- Emission reads only the axiom list and the task list. -/
theorem emitIR_axioms_tasks {x y : MXMLDocument}
    (hax : x.runtime.axioms = y.runtime.axioms)
    (ht : x.runtime.tasks = y.runtime.tasks) :
    emitIR x = emitIR y := by
  unfold emitIR
  rw [hax, ht]

/-- Every emitted program ends in SEAL then HALT. -/
theorem emitIR_ends_seal_halt (d : MXMLDocument) :
    ∃ pre, emitIR d = pre ++ [Instr.seal, Instr.halt] := by
  refine ⟨(d.runtime.axioms.map Instr.assert) ++
    (d.runtime.tasks.flatMap emitTask), ?_⟩
  rw [emitIR, List.append_assoc]

/-- Mix one value into an accumulator. -/
def mix (acc n : Nat) : Nat := acc * 31 + n

/-- The code of one instruction. -/
def instrCode : Instr → Nat
  | .admit _ => 1
  | .reject _ => 2
  | .assert _ => 3
  | .depend _ _ => 4
  | .bind _ _ => 5
  | .reserve _ => 6
  | .release _ => 7
  | .dispatch _ => 8
  | .verify _ => 9
  | .seal => 10
  | .halt => 11

/-- The ledger hash of an IR program: a pure fold over the
    instruction codes, seeded at 0. -/
def ledgerHash (ir : IR) : Nat :=
  ir.foldl (fun acc i => mix acc (instrCode i)) 0

/-- Replay is a function of the IR: equal programs replay to equal
    ledger hashes. -/
theorem replay_congr {ir₁ ir₂ : IR} (h : ir₁ = ir₂) :
    ledgerHash ir₁ = ledgerHash ir₂ := by rw [h]

/-- Deterministic replay of compilation: equal documents replay to
    equal ledger hashes. -/
theorem replay_emitIR {x y : MXMLDocument} (h : x = y) :
    ledgerHash (emitIR x) = ledgerHash (emitIR y) :=
  replay_congr (emitIR_congr h)

/-- Deterministic replay from the fields: documents with equal fields
    replay to equal ledger hashes. -/
theorem replay_fields {x y : MXMLDocument}
    (hv : x.version = y.version) (hr : x.runtime = y.runtime)
    (hh : x.hash = y.hash) :
    ledgerHash (emitIR x) = ledgerHash (emitIR y) :=
  replay_emitIR (MXMLDocument.ext hv hr hh)

end ConstraintHarness

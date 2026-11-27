-- Copyright (C) 2026 AHMADALIPARR
-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
-- Operational semantics of the constraint VM, mirroring the MXML
-- document model (Formal/Schema.lean) and the IR opcodes (mxml/ir.as).
-- Task states, the transition relation, and the constitutional
-- admissibility predicate Admit(s, a).

import Formal.Schema

namespace ConstraintHarness

/-- The lifecycle of a task. Mirrors the VM's per-task state machine:
    a task is Pending, then Admitted, then Running, then Done, or
    Rejected at any point. -/
inductive TaskState where
  | Pending
  | Admitted
  | Running
  | Done
  | Rejected
  deriving DecidableEq, Repr

/-- The actions the VM can take on a task. Mirrors the IR opcodes
    ADMIT / DISPATCH / VERIFY / REJECT in mxml/ir.as. -/
inductive Action where
  | admit (task : String)
  | start (task : String)
  | verify (task : String)
  | reject (task : String) (code : ErrorCode)
  deriving DecidableEq, Repr

/-- The VM state. `decls` are the task declarations (from the document),
    `commands` the declared command ids, `states` the per-task state
    (a total function, defaulting to Pending for undeclared ids),
    and the two budget counters. -/
structure VMState where
  decls : List TaskDecl
  commands : List String
  states : String → TaskState
  workersUsed : Nat
  workersMax : Nat
  toolCallsUsed : Nat
  toolCallsMax : Nat

/-- Look up a task declaration by id. -/
def lookupDecl : List TaskDecl → String → Option TaskDecl
  | [], _ => none
  | d :: rest, id => if d.id = id then some d else lookupDecl rest id

/-- The dependencies of a task, from its declaration. -/
def depsOf (s : VMState) (t : String) : List String :=
  match lookupDecl s.decls t with
  | some d => d.deps
  | none => []

/-- Update one task's state, leaving every other task untouched. -/
def updateState (s : VMState) (id : String) (st : TaskState) : VMState :=
  { s with states := fun u => if u = id then st else s.states u }

theorem states_update_self (s : VMState) (id : String) (st : TaskState) :
    (updateState s id st).states id = st := by
  simp [updateState]

theorem states_update_ne (s : VMState) {id u : String} {st : TaskState}
    (h : u ≠ id) :
    (updateState s id st).states u = s.states u := by
  simp [updateState, h]

/-- The transition relation. A task may go Pending -> Admitted only if
    its command exists and its dependencies are Done; Admitted ->
    Running only if budget allows; Running -> Done on VERIFY; any
    state -> Rejected on REJECT. -/
inductive Step : VMState → Action → VMState → Prop where
  | admit {s : VMState} {t : String}
      (hPending : s.states t = .Pending)
      (hCmd : ∃ d, lookupDecl s.decls t = some d ∧ d.command ∈ s.commands)
      (hDeps : ∀ d ∈ depsOf s t, s.states d = .Done) :
      Step s (.admit t) (updateState s t .Admitted)
  | start {s : VMState} {t : String}
      (hAdm : s.states t = .Admitted)
      (hBudget : s.workersUsed < s.workersMax) :
      Step s (.start t)
        { updateState s t .Running with workersUsed := s.workersUsed + 1 }
  | verify {s : VMState} {t : String}
      (hRun : s.states t = .Running) :
      Step s (.verify t)
        { updateState s t .Done with workersUsed := s.workersUsed - 1 }
  | reject {s : VMState} {t : String} {c : ErrorCode} :
      Step s (.reject t c) (updateState s t .Rejected)

/-- Admission soundness: a task cannot be Admitted unless all of its
    dependencies are Done. -/
theorem admission_soundness {s s' : VMState} {t : String}
    (h : Step s (.admit t) s') :
    ∀ d ∈ depsOf s t, s.states d = .Done := by
  cases h with
  | admit _ _ hD => exact hD

/-- Admission requires the task to be Pending. -/
theorem admit_requires_pending {s s' : VMState} {t : String}
    (h : Step s (.admit t) s') : s.states t = .Pending := by
  cases h with
  | admit hP _ _ => exact hP

/-- Admission requires the task's command to exist. -/
theorem admit_requires_command {s s' : VMState} {t : String}
    (h : Step s (.admit t) s') :
    ∃ d, lookupDecl s.decls t = some d ∧ d.command ∈ s.commands := by
  cases h with
  | admit _ hC _ => exact hC

/-- A Rejected task never transitions to Done. -/
theorem rejected_never_done {s s' : VMState} {t : String} {a : Action}
    (hRej : s.states t = .Rejected) (h : Step s a s') :
    s'.states t ≠ .Done := by
  cases a with
  | admit u =>
    cases h with
    | admit hP _ _ =>
      by_cases hEq : t = u
      · subst hEq
        rw [hRej] at hP
        simp at hP
      · have h2 : (updateState s u .Admitted).states t = s.states t :=
          states_update_ne s hEq
        rw [h2, hRej]
        simp
  | start u =>
    cases h with
    | start hA _ =>
      by_cases hEq : t = u
      · subst hEq
        rw [hRej] at hA
        simp at hA
      · show (updateState s u .Running).states t ≠ .Done
        rw [states_update_ne s hEq, hRej]
        simp
  | verify u =>
    cases h with
    | verify hR =>
      by_cases hEq : t = u
      · subst hEq
        rw [hRej] at hR
        simp at hR
      · show (updateState s u .Done).states t ≠ .Done
        rw [states_update_ne s hEq, hRej]
        simp
  | reject u _ =>
    cases h with
    | reject =>
      by_cases hEq : t = u
      · subst hEq
        rw [states_update_self]
        simp
      · have h2 : (updateState s u .Rejected).states t = s.states t :=
          states_update_ne s hEq
        rw [h2, hRej]
        simp

/-- A constitutional axiom is a predicate over a state and an action. -/
def AxiomPred := VMState → Action → Prop

/-- Admit(s, a) iff every constitutional axiom predicate holds.
    `Admit(s, a) ↔ ⋀ᵢ Pᵢ(s, a)`. -/
def Admit (axioms : List AxiomPred) (s : VMState) (a : Action) : Prop :=
  ∀ p ∈ axioms, p s a

/-- With no axioms, everything is admissible. -/
theorem Admit_nil (s : VMState) (a : Action) : Admit [] s a := by
  simp [Admit]

/-- Admissibility over a cons list splits into the head and the tail. -/
theorem Admit_cons {p : AxiomPred} {ps : List AxiomPred} {s : VMState}
    {a : Action} :
    Admit (p :: ps) s a ↔ p s a ∧ Admit ps s a := by
  constructor
  · intro h
    constructor
    · exact h p (by simp)
    · intro q hq
      exact h q (by simp [hq])
  · intro h q hq
    simp at hq
    rcases hq with rfl | hq
    · exact h.1
    · exact h.2 q hq

/-- Admissibility over a concatenation splits into both parts. -/
theorem Admit_append {ps qs : List AxiomPred} {s : VMState} {a : Action} :
    Admit (ps ++ qs) s a ↔ Admit ps s a ∧ Admit qs s a := by
  constructor
  · intro h
    constructor
    · intro p hp
      exact h p (by simp [hp])
    · intro q hq
      exact h q (by simp [hq])
  · intro h p hmem
    simp at hmem
    rcases hmem with hmem | hmem
    · exact h.1 p hmem
    · exact h.2 p hmem

/-- Admissibility is monotone: fewer axioms can only admit more. -/
theorem Admit_mono {ps qs : List AxiomPred} (h : ps ⊆ qs) {s : VMState}
    {a : Action} :
    Admit qs s a → Admit ps s a := by
  intro hAd p hp
  exact hAd p (h hp)

/-- Admissibility over a single axiom is that axiom. -/
theorem Admit_singleton {p : AxiomPred} {s : VMState} {a : Action} :
    Admit [p] s a ↔ p s a := by
  simp [Admit_cons, Admit_nil]

end ConstraintHarness

-- Copyright (C) 2026 AHMADALIPARR
-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
-- Resource conservation for constraint-harness.
--
-- A budget is a pair of capacities (maxWorkers, maxToolCalls). A
-- resource state is a budget plus the list of active reservations,
-- each carrying its own worker and tool-call consumption. The
-- invariant is that the sum of the active reservations' consumption
-- never exceeds the budget, in either dimension. `reserve` adds a
-- reservation (and preserves the invariant when the new consumption
-- fits); `release` drops a reservation by id (and always preserves
-- the invariant, since removing consumption only lowers the sums).
-- The invariant is maintained over any sequence of steps in which
-- every `reserve` fits at the moment it is applied.

import Formal.Schema

namespace ConstraintHarness

/-- A resource budget: the two capacities from the document limits. -/
structure Budget where
  maxWorkers : Nat
  maxToolCalls : Nat
  deriving DecidableEq, Repr

/-- The budget induced by a document's `Limits`. -/
def Budget.ofLimits (l : Limits) : Budget :=
  { maxWorkers := l.maxWorkers, maxToolCalls := l.maxToolCalls }

/-- One active reservation: the task id and what it consumes. -/
structure Reservation where
  id : String
  workers : Nat
  toolCalls : Nat
  deriving DecidableEq, Repr

/-- Total worker consumption of a reservation list. -/
def sumW (l : List Reservation) : Nat :=
  (l.map fun r => r.workers).sum

/-- Total tool-call consumption of a reservation list. -/
def sumT (l : List Reservation) : Nat :=
  (l.map fun r => r.toolCalls).sum

theorem sumW_nil : sumW [] = 0 := rfl

theorem sumT_nil : sumT [] = 0 := rfl

theorem sumW_cons (r : Reservation) (l : List Reservation) :
    sumW (r :: l) = r.workers + sumW l := by
  simp [sumW, List.map_cons, List.sum_cons]

theorem sumT_cons (r : Reservation) (l : List Reservation) :
    sumT (r :: l) = r.toolCalls + sumT l := by
  simp [sumT, List.map_cons, List.sum_cons]

/-- Filtering a list can only lower the worker sum. -/
theorem sumW_filter_le (l : List Reservation) (p : Reservation → Bool) :
    sumW (l.filter p) ≤ sumW l := by
  induction l with
  | nil => simp [sumW]
  | cons r l ih =>
    by_cases hp : p r = true
    · have hfl : (r :: l).filter p = r :: l.filter p := by simp [hp]
      rw [hfl, sumW_cons, sumW_cons]
      omega
    · have hp' : p r = false := by
        cases h : p r with
        | true => exact absurd h hp
        | false => rfl
      have hfl : (r :: l).filter p = l.filter p := by simp [hp']
      rw [hfl, sumW_cons]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- Filtering a list can only lower the tool-call sum. -/
theorem sumT_filter_le (l : List Reservation) (p : Reservation → Bool) :
    sumT (l.filter p) ≤ sumT l := by
  induction l with
  | nil => simp [sumT]
  | cons r l ih =>
    by_cases hp : p r = true
    · have hfl : (r :: l).filter p = r :: l.filter p := by simp [hp]
      rw [hfl, sumT_cons, sumT_cons]
      omega
    · have hp' : p r = false := by
        cases h : p r with
        | true => exact absurd h hp
        | false => rfl
      have hfl : (r :: l).filter p = l.filter p := by simp [hp']
      rw [hfl, sumT_cons]
      exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- A resource state: a budget and the active reservations. -/
structure ResState where
  budget : Budget
  active : List Reservation

/-- The conservation invariant: the active consumption never exceeds
    the budget, in either dimension. -/
def Invariant (s : ResState) : Prop :=
  sumW s.active ≤ s.budget.maxWorkers ∧
  sumT s.active ≤ s.budget.maxToolCalls

/-- A reservation fits the remaining budget. -/
def fits (s : ResState) (r : Reservation) : Prop :=
  sumW s.active + r.workers ≤ s.budget.maxWorkers ∧
  sumT s.active + r.toolCalls ≤ s.budget.maxToolCalls

/-- Reserve: add a reservation to the active list. -/
def reserve (s : ResState) (r : Reservation) : ResState :=
  { budget := s.budget, active := r :: s.active }

/-- Release: drop every reservation with the given id. -/
def release (s : ResState) (id : String) : ResState :=
  { budget := s.budget,
    active := s.active.filter (fun r => !(r.id == id)) }

/-- `reserve` preserves the invariant when the new consumption fits. -/
theorem reserve_preserves {s : ResState} {r : Reservation}
    (hInv : Invariant s) (hFit : fits s r) :
    Invariant (reserve s r) := by
  obtain ⟨hW, hT⟩ := hInv
  obtain ⟨hFW, hFT⟩ := hFit
  constructor
  · rw [reserve, sumW_cons]
    exact Nat.add_comm r.workers (sumW s.active) ▸ hFW
  · rw [reserve, sumT_cons]
    exact Nat.add_comm r.toolCalls (sumT s.active) ▸ hFT

/-- `release` always preserves the invariant. -/
theorem release_preserves {s : ResState} {id : String}
    (hInv : Invariant s) : Invariant (release s id) := by
  obtain ⟨hW, hT⟩ := hInv
  constructor
  · exact Nat.le_trans (sumW_filter_le s.active _) hW
  · exact Nat.le_trans (sumT_filter_le s.active _) hT

/-- One resource step: reserve a new reservation, or release by id. -/
inductive RStep where
  | reserve (r : Reservation)
  | release (id : String)

/-- Apply one step to a resource state. -/
def applyStep (s : ResState) : RStep → ResState
  | .reserve r => reserve s r
  | .release id => release s id

/-- Apply a list of steps, in order. -/
def applySteps (s : ResState) (steps : List RStep) : ResState :=
  steps.foldl applyStep s

/-- A step is valid at a state: a reserve must fit; a release always is. -/
def ValidStep (s : ResState) : RStep → Prop
  | .reserve r => fits s r
  | .release _ => True

/-- A step sequence is valid from a state when every step is valid at
    the state reached by the steps before it. -/
inductive ValidSeq : ResState → List RStep → Prop where
  | nil (s : ResState) : ValidSeq s []
  | cons {s : ResState} {step : RStep} {rest : List RStep} :
      ValidStep s step → ValidSeq (applyStep s step) rest →
      ValidSeq s (step :: rest)

/-- One valid step preserves the invariant. -/
theorem step_preserves {s : ResState} {step : RStep}
    (hInv : Invariant s) (hValid : ValidStep s step) :
    Invariant (applyStep s step) := by
  cases step with
  | reserve r => exact reserve_preserves hInv hValid
  | release id => exact release_preserves hInv

/-- The conservation invariant is maintained over any valid sequence
    of reserve/release steps. -/
theorem invariant_maintained {s : ResState} {steps : List RStep}
    (hInv : Invariant s) (hValid : ValidSeq s steps) :
    Invariant (applySteps s steps) := by
  induction hValid with
  | nil => exact hInv
  | cons hstep hvalid ih =>
    exact ih (step_preserves hInv hstep)

end ConstraintHarness

-- Copyright (C) 2026 AHMADALIPARR
-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
-- MXML document model, mirroring mxml/schema.as.
-- Limits, CommandDecl, TaskDecl, RuntimeConfig, MXMLDocument, and the
-- error codes (0-29). Bounds from schema.as: MAX_COMMANDS 128,
-- MAX_TASKS 256, MAX_AXIOMS 16, MAX_DEPS 16, MAX_INPUTS 16.

namespace ConstraintHarness

/-- Error codes. 0 is success. Parse errors are 1-15, validation errors
    16-21, hardening / IR / VM errors are 22-29. Mirrors schema.as. -/
inductive ErrorCode where
  | E_OK
  | E_XML
  | E_WRONG_ROOT
  | E_MISSING_VERSION
  | E_MISSING_CHILD
  | E_MISSING_ATTR
  | E_BAD_INT
  | E_NEG_INT
  | E_DUP_CMD_ID
  | E_DUP_TASK_ID
  | E_BAD_ISOLATION
  | E_NO_COMMAND
  | E_NO_TASK
  | E_BOUNDS
  | E_UNKNOWN_TAG
  | E_BAD_REVISION
  | E_MAX_WORKERS
  | E_TIMEOUT
  | E_TOO_MANY_TASKS
  | E_UNKNOWN_COMMAND
  | E_SELF_DEP
  | E_CYCLE
  | E_UNKNOWN_DEP
  | E_INT_OVERFLOW
  | E_EXPR
  | E_BUDGET
  | E_IR
  | E_VM
  | E_STATE
  | E_REPLAY
  deriving DecidableEq, Repr

/-- The numeric code of each error, as in schema.as. -/
def ErrorCode.toNat : ErrorCode → Nat
  | .E_OK => 0
  | .E_XML => 1
  | .E_WRONG_ROOT => 2
  | .E_MISSING_VERSION => 3
  | .E_MISSING_CHILD => 4
  | .E_MISSING_ATTR => 5
  | .E_BAD_INT => 6
  | .E_NEG_INT => 7
  | .E_DUP_CMD_ID => 8
  | .E_DUP_TASK_ID => 9
  | .E_BAD_ISOLATION => 10
  | .E_NO_COMMAND => 11
  | .E_NO_TASK => 12
  | .E_BOUNDS => 13
  | .E_UNKNOWN_TAG => 14
  | .E_BAD_REVISION => 15
  | .E_MAX_WORKERS => 16
  | .E_TIMEOUT => 17
  | .E_TOO_MANY_TASKS => 18
  | .E_UNKNOWN_COMMAND => 19
  | .E_SELF_DEP => 20
  | .E_CYCLE => 21
  | .E_UNKNOWN_DEP => 22
  | .E_INT_OVERFLOW => 23
  | .E_EXPR => 24
  | .E_BUDGET => 25
  | .E_IR => 26
  | .E_VM => 27
  | .E_STATE => 28
  | .E_REPLAY => 29

/-- Inverse of `toNat` on the valid range. -/
def ErrorCode.fromNat : Nat → Option ErrorCode
  | 0 => some .E_OK
  | 1 => some .E_XML
  | 2 => some .E_WRONG_ROOT
  | 3 => some .E_MISSING_VERSION
  | 4 => some .E_MISSING_CHILD
  | 5 => some .E_MISSING_ATTR
  | 6 => some .E_BAD_INT
  | 7 => some .E_NEG_INT
  | 8 => some .E_DUP_CMD_ID
  | 9 => some .E_DUP_TASK_ID
  | 10 => some .E_BAD_ISOLATION
  | 11 => some .E_NO_COMMAND
  | 12 => some .E_NO_TASK
  | 13 => some .E_BOUNDS
  | 14 => some .E_UNKNOWN_TAG
  | 15 => some .E_BAD_REVISION
  | 16 => some .E_MAX_WORKERS
  | 17 => some .E_TIMEOUT
  | 18 => some .E_TOO_MANY_TASKS
  | 19 => some .E_UNKNOWN_COMMAND
  | 20 => some .E_SELF_DEP
  | 21 => some .E_CYCLE
  | 22 => some .E_UNKNOWN_DEP
  | 23 => some .E_INT_OVERFLOW
  | 24 => some .E_EXPR
  | 25 => some .E_BUDGET
  | 26 => some .E_IR
  | 27 => some .E_VM
  | 28 => some .E_STATE
  | 29 => some .E_REPLAY
  | _ => none

/-- `ofNat` is the inverse of `toNat`. -/
theorem ErrorCode.fromNat_toNat (c : ErrorCode) :
    ErrorCode.fromNat c.toNat = some c := by
  cases c <;> rfl

/-- Every error code maps to a distinct number, so the codes are distinct. -/
theorem ErrorCode.toNat_injective : Function.Injective ErrorCode.toNat := by
  intro a b h
  have ha := ErrorCode.fromNat_toNat a
  have hb := ErrorCode.fromNat_toNat b
  rw [h] at ha
  exact Option.some.inj (ha.symm.trans hb)

/-- Distinct codes have distinct numbers. -/
theorem ErrorCode.distinct {a b : ErrorCode} (h : a ≠ b) :
    a.toNat ≠ b.toNat :=
  fun h' => h (ErrorCode.toNat_injective h')

/-- Every code number is in range. -/
theorem ErrorCode.toNat_lt (c : ErrorCode) : c.toNat < 30 := by
  cases c <;> decide

/-- Spot checks: the success code is 0 and distinct codes differ. -/
theorem ErrorCode.ok_eq_zero : ErrorCode.E_OK.toNat = 0 := rfl
theorem ErrorCode.ok_ne_xml : ErrorCode.E_OK ≠ ErrorCode.E_XML := by decide
theorem ErrorCode.cycle_ne_unknown_dep :
    ErrorCode.E_CYCLE ≠ ErrorCode.E_UNKNOWN_DEP := by decide

/-- Runtime limits. Mirrors `Limits` in schema.as. Defaults in the
    implementation are maxTasks 256 and maxToolCalls 64. -/
structure Limits where
  maxWorkers : Nat
  maxRevisions : Nat
  timeoutSeconds : Nat
  maxTasks : Nat
  maxToolCalls : Nat
  deriving DecidableEq, Repr

/-- A command declaration. `cmdType` is the `type` attribute
    (`type` is a Lean keyword). Mirrors `CommandDecl` in schema.as. -/
structure CommandDecl where
  id : String
  cmdType : String
  isolation : String
  version : String
  deriving DecidableEq, Repr

/-- A task declaration. `revisionLimit` is `none` when the attribute is
    absent, mirroring `hasRevisionLimit` in schema.as. Negative limits
    are stored, mirroring Python `int(rev)`. -/
structure TaskDecl where
  id : String
  command : String
  deps : List String
  inputs : List (String × String)
  revisionLimit : Option Int
  deriving DecidableEq, Repr

/-- A runtime configuration: id, limits, constitutional axiom refs,
    commands, tasks. Mirrors `RuntimeConfig` in schema.as. -/
structure RuntimeConfig where
  id : String
  limits : Limits
  axioms : List String
  commands : List CommandDecl
  tasks : List TaskDecl
  deriving DecidableEq, Repr

/-- A parsed document: version, runtime, and the raw hash (32 hex chars,
    the first 32 of the SHA-256 hex digest). Mirrors `MXMLDocument`. -/
structure MXMLDocument where
  version : String
  runtime : RuntimeConfig
  hash : String
  deriving DecidableEq, Repr

/-- The limits check from `validateMXML` in validator.as: maxWorkers and
    timeoutSeconds must each be at least 1. -/
def limitsOk (l : Limits) : Prop :=
  1 ≤ l.maxWorkers ∧ 1 ≤ l.timeoutSeconds

instance : DecidablePred limitsOk := fun l =>
  inferInstanceAs (Decidable (1 ≤ l.maxWorkers ∧ 1 ≤ l.timeoutSeconds))

/-- The limits check is decidable: the instance is available, and the
    excluded-middle form states it as a proposition. -/
def limitsOkDecidable (l : Limits) : Decidable (limitsOk l) :=
  inferInstance

theorem limitsOk_decidable (l : Limits) : limitsOk l ∨ ¬ limitsOk l :=
  Decidable.em _

theorem limitsOk_intro {l : Limits} (hw : 1 ≤ l.maxWorkers)
    (ht : 1 ≤ l.timeoutSeconds) : limitsOk l :=
  ⟨hw, ht⟩

theorem limitsOk_iff {l : Limits} :
    limitsOk l ↔ 1 ≤ l.maxWorkers ∧ 1 ≤ l.timeoutSeconds :=
  Iff.rfl

/-- The executable form of the limits check, returning the error code
    from validator.as when a bound fails. -/
def validateLimits (l : Limits) : Option ErrorCode :=
  if l.maxWorkers < 1 then some .E_MAX_WORKERS
  else if l.timeoutSeconds < 1 then some .E_TIMEOUT
  else none

/-- `validateLimits` succeeds exactly when the limits are OK. -/
theorem validateLimits_none_iff {l : Limits} :
    validateLimits l = none ↔ limitsOk l := by
  constructor
  · intro h
    unfold validateLimits at h
    by_cases hw : l.maxWorkers < 1
    · rw [ite_eq_left hw] at h
      simp at h
    · rw [ite_eq_right hw] at h
      by_cases ht : l.timeoutSeconds < 1
      · rw [ite_eq_left ht] at h
        simp at h
      · rw [ite_eq_right ht] at h
        constructor <;> omega
  · intro h
    obtain ⟨hw, ht⟩ := h
    unfold validateLimits
    rw [ite_eq_right (by omega : ¬ l.maxWorkers < 1)]
    rw [ite_eq_right (by omega : ¬ l.timeoutSeconds < 1)]

/-- The failure cases of `validateLimits` name the right error. -/
theorem validateLimits_maxWorkers {l : Limits} (h : l.maxWorkers < 1) :
    validateLimits l = some .E_MAX_WORKERS := by
  simp [validateLimits, h]

theorem validateLimits_timeout {l : Limits} (hw : ¬ l.maxWorkers < 1)
    (h : l.timeoutSeconds < 1) :
    validateLimits l = some .E_TIMEOUT := by
  simp [validateLimits, hw, h]

/-- Two documents are equal when all their fields agree. -/
theorem MXMLDocument.ext {d₁ d₂ : MXMLDocument}
    (hv : d₁.version = d₂.version) (hr : d₁.runtime = d₂.runtime)
    (hh : d₁.hash = d₂.hash) : d₁ = d₂ := by
  cases d₁ with
  | mk v₁ r₁ h₁ =>
  cases d₂ with
  | mk v₂ r₂ h₂ =>
  simp_all

end ConstraintHarness

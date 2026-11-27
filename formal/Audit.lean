-- Copyright (C) 2026 AHMADALIPARR
-- SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
-- Axiom audit for the constraint-harness formal verification.
-- Run with: lake env lean Audit.lean
-- Expected result: every theorem depends only on the standard Lean
-- axioms (propext, Classical.choice, Quot.sound). No sorryAx.

import Formal

open ConstraintHarness

#print axioms ErrorCode.toNat_injective
#print axioms ErrorCode.distinct
#print axioms validateLimits_none_iff
#print axioms MXMLDocument.ext
#print axioms admission_soundness
#print axioms admit_requires_pending
#print axioms admit_requires_command
#print axioms rejected_never_done
#print axioms Admit_mono
#print axioms exists_topoOrder
#print axioms topoOrder_respects_edges
#print axioms exists_source
#print axioms reserve_preserves
#print axioms release_preserves
#print axioms invariant_maintained
#print axioms emitIR_congr
#print axioms emitIR_fields
#print axioms emitIR_runtime
#print axioms replay_congr
#print axioms replay_emitIR
#print axioms emitIR_ends_seal_halt

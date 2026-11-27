// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Constitutional admissibility. The ASSERT instructions in the IR are
// the document's constitution: every axiom they name is mandatory.
// An action is admissible only when every asserted axiom is present
// in the constitution. loadConstitution collects the axiom refs from
// the IR's ASSERT instructions into the predicate table; evaluateAsserts
// checks each ASSERT against that table. A compiler-produced IR always
// passes; a hand-built IR with an ASSERT for an axiom outside the
// constitution (an empty or unknown ref) fails, and the failing axiom
// is reported through getFailingAxiomOff / getFailingAxiomLen.

import { E_OK, E_VM, E_IR } from "../mxml/schema";
import { VM_AXIOM_PTR, AXIOM_MAX, AX_OFF, AX_LEN } from "./schema";
import { OP_ASSERT, instrCount, instrOp, instrA, instrB, poolStart } from "./instructions";

let axiomCount: i32 = 0;
let poolBase: i32 = 0;
let assertsOk: bool = false;
let failingOff: i32 = 0;
let failingLen: i32 = 0;

function poolEq(aOff: i32, aLen: i32, bOff: i32, bLen: i32): bool {
  if (aLen != bLen) return false;
  for (let i: i32 = 0; i < aLen; i++) {
    if (load<u8>(poolBase + aOff + i) != load<u8>(poolBase + bOff + i)) return false;
  }
  return true;
}

// Collect the constitution from the IR's ASSERT instructions.
// Returns E_OK, or E_IR when there are more axioms than the table holds.
export function loadConstitution(blobPtr: i32): i32 {
  axiomCount = 0;
  poolBase = poolStart(blobPtr);
  assertsOk = false;
  failingOff = 0;
  failingLen = 0;
  let count: i32 = instrCount(blobPtr);
  for (let i: i32 = 0; i < count; i++) {
    if (instrOp(blobPtr, i) == OP_ASSERT) {
      if (axiomCount >= AXIOM_MAX) return E_IR;
      let p: i32 = VM_AXIOM_PTR + axiomCount * 8;
      store<i32>(p + AX_OFF, instrA(blobPtr, i));
      store<i32>(p + AX_LEN, instrB(blobPtr, i));
      axiomCount++;
    }
  }
  return E_OK;
}

export function getAxiomCount(): i32 {
  return axiomCount;
}

// True when the axiom (pool-relative off/len) is in the constitution.
export function checkAxiom(off: i32, len: i32): bool {
  if (len <= 0) return false;
  for (let i: i32 = 0; i < axiomCount; i++) {
    let p: i32 = VM_AXIOM_PTR + i * 8;
    if (poolEq(off, len, load<i32>(p + AX_OFF), load<i32>(p + AX_LEN))) return true;
  }
  return false;
}

// Evaluate every ASSERT in the IR. Returns E_OK when all hold, or E_VM
// when one fails; the failing axiom is reported by the getters below.
export function evaluateAsserts(blobPtr: i32): i32 {
  assertsOk = false;
  let count: i32 = instrCount(blobPtr);
  for (let i: i32 = 0; i < count; i++) {
    if (instrOp(blobPtr, i) == OP_ASSERT) {
      let off: i32 = instrA(blobPtr, i);
      let len: i32 = instrB(blobPtr, i);
      if (!checkAxiom(off, len)) {
        failingOff = off;
        failingLen = len;
        return E_VM;
      }
    }
  }
  assertsOk = true;
  return E_OK;
}

export function assertsPassed(): bool {
  return assertsOk;
}

export function getFailingAxiomOff(): i32 {
  return failingOff;
}

export function getFailingAxiomLen(): i32 {
  return failingLen;
}

// ADMIT gate: a task is admissible only when every ASSERT held.
// Returns E_OK, or E_VM when the constitution failed.
export function admitTask(taskIdx: i32): i32 {
  if (!assertsOk) return E_VM;
  return E_OK;
}

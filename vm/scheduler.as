// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Deterministic topological scheduler (Kahn's algorithm) over the
// dependency graph declared by DEPEND instructions in the IR.
// Tie-break by lowest task index, so the order is deterministic:
// the same IR always schedules the same order.
// schedule() returns E_OK, E_CYCLE when a cycle is found, E_UNKNOWN_DEP
// when a dependency target is out of range, or E_IR for a malformed blob.
// The order is written to VM_ORDER_PTR; read it with getOrderLen /
// getOrderAt. Task count is the number of ADMIT instructions: every
// task the compiler emits has exactly one ADMIT, with indices 0..n-1.

import {
  E_OK, E_IR, E_CYCLE, E_UNKNOWN_DEP, MAX_TASKS
} from "../mxml/schema";
import { VM_ORDER_PTR, VM_INDEG_PTR, VM_EMITTED_PTR } from "./schema";
import {
  OP_ADMIT, OP_REJECT, OP_BIND, OP_DEPEND, OP_RESERVE, OP_RELEASE,
  OP_DISPATCH, OP_VERIFY,
  validateBlob, instrCount, instrOp, instrA, instrB
} from "./instructions";

let schedTaskCount: i32 = 0;
let schedOrderLen: i32 = 0;

// Count ADMIT instructions: the declared tasks.
export function taskCount(blobPtr: i32): i32 {
  let n: i32 = 0;
  let count: i32 = instrCount(blobPtr);
  for (let i: i32 = 0; i < count; i++) {
    if (instrOp(blobPtr, i) == OP_ADMIT) n++;
  }
  return n;
}

export function getSchedTaskCount(): i32 {
  return schedTaskCount;
}

export function getOrderLen(): i32 {
  return schedOrderLen;
}

export function getOrderAt(i: i32): i32 {
  if (i < 0 || i >= schedOrderLen) return -1;
  return load<i32>(VM_ORDER_PTR + i * 4);
}

export function schedule(blobPtr: i32, blobLen: i32): i32 {
  let code: i32 = validateBlob(blobPtr, blobLen);
  if (code != E_OK) return code;
  let n: i32 = taskCount(blobPtr);
  if (n <= 0 || n > MAX_TASKS) return E_IR;
  schedTaskCount = n;
  schedOrderLen = 0;
  let count: i32 = instrCount(blobPtr);
  // Validate every task index. DEPEND targets out of range are
  // E_UNKNOWN_DEP; any other out-of-range task index is E_IR.
  for (let i: i32 = 0; i < count; i++) {
    let op: i32 = instrOp(blobPtr, i);
    if (op == OP_DEPEND) {
      let a: i32 = instrA(blobPtr, i);
      let b: i32 = instrB(blobPtr, i);
      if (a < 0 || a >= n) return E_IR;
      if (b < 0 || b >= n) return E_UNKNOWN_DEP;
    } else if (
      op == OP_ADMIT || op == OP_BIND || op == OP_RESERVE ||
      op == OP_RELEASE || op == OP_DISPATCH || op == OP_VERIFY ||
      op == OP_REJECT
    ) {
      let a: i32 = instrA(blobPtr, i);
      if (a < 0 || a >= n) return E_IR;
    }
  }
  // In-degree: number of DEPENDs per task.
  for (let i: i32 = 0; i < n; i++) {
    store<i32>(VM_INDEG_PTR + i * 4, 0);
    store<u8>(VM_EMITTED_PTR + i, 0);
  }
  for (let i: i32 = 0; i < count; i++) {
    if (instrOp(blobPtr, i) == OP_DEPEND) {
      let a: i32 = instrA(blobPtr, i);
      store<i32>(VM_INDEG_PTR + a * 4, load<i32>(VM_INDEG_PTR + a * 4) + 1);
    }
  }
  // Kahn's algorithm, picking the smallest ready index each step.
  // A self-dependency (a depends on a) keeps in-degree > 0 forever,
  // so it is reported as E_CYCLE.
  for (let step: i32 = 0; step < n; step++) {
    let pick: i32 = -1;
    for (let i: i32 = 0; i < n; i++) {
      if (load<u8>(VM_EMITTED_PTR + i) == 0 && load<i32>(VM_INDEG_PTR + i * 4) == 0) {
        pick = i;
        break;
      }
    }
    if (pick < 0) return E_CYCLE;
    store<i32>(VM_ORDER_PTR + schedOrderLen * 4, pick);
    schedOrderLen++;
    store<u8>(VM_EMITTED_PTR + pick, 1);
    // Every task that depended on `pick` loses one prerequisite.
    for (let i: i32 = 0; i < count; i++) {
      if (instrOp(blobPtr, i) == OP_DEPEND && instrB(blobPtr, i) == pick) {
        let a: i32 = instrA(blobPtr, i);
        store<i32>(VM_INDEG_PTR + a * 4, load<i32>(VM_INDEG_PTR + a * 4) - 1);
      }
    }
  }
  return E_OK;
}

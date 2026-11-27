// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Deterministic constraint virtual machine. Entry point.
// Pipeline: loadIR validates the IR blob (validateIR) and copies it
// into the VM's own buffer; run() executes it.
// Execution order: SEAL check, ASSERTs (constitution), then tasks in
// topological order (scheduler), each doing
// RESERVE -> ADMIT -> DISPATCH -> VERIFY -> RELEASE, with every
// transition recorded in the evidence ledger and the state trace.
// DISPATCH marks the task RUNNING (the invocation is recorded in the
// ledger); VERIFY marks it DONE. The VM enforces ordering,
// permissions, resources, and state; it does not execute the generated
// .as handler source (that is ActionScript source, not wasm).
// Returns E_OK, or the first error code (E_IR, E_CYCLE, E_UNKNOWN_DEP,
// E_BUDGET, E_STATE, E_EXPR, E_VM). Deterministic: the same IR and
// limits always produce the same ledger.

import {
  E_OK, E_IR, E_VM, E_STATE, MAX_TASKS
} from "../mxml/schema";
import {
  VM_IR_PTR, VM_IR_MAX, VM_RESERVE_PTR, RSV_WORKERS, RSV_TOOL_CALLS,
  VM_REPLAY_PTR
} from "./schema";
import {
  OP_ADMIT, OP_REJECT, OP_ASSERT, OP_BIND, OP_RESERVE, OP_RELEASE,
  OP_DISPATCH, OP_VERIFY, OP_SEAL, OP_HALT,
  validateBlob, instrCount, instrOp, instrA, instrB, instrC, instrD,
  instrE, poolStart
} from "./instructions";
import {
  schedule, getOrderLen, getOrderAt, taskCount
} from "./scheduler";
import {
  ST_ADMITTED, ST_RUNNING, ST_DONE, ST_REJECTED,
  getState, transition, resetStates
} from "./state";
import { tick, resetClock } from "./clock";
import {
  setLimits as resSetLimits, reserve, release, resetUsage
} from "./resources";
import {
  loadConstitution, evaluateAsserts, admitTask
} from "./permissions";
import {
  append, resetLedger, getEntryCount
} from "../evidence/ledger";
import {
  record, resetTrace, traceCount
} from "../evidence/trace";
import {
  evalBinding, clearBindings
} from "./expressions_eval";

export { replay } from "../evidence/replay";
export { getOrderLen, getOrderAt };
export { getTick } from "./clock";
export { getMaxWorkers, getMaxToolCalls } from "./resources";
export { getFailingAxiomOff, getFailingAxiomLen } from "./permissions";
export { getLedgerPtr, getLedgerLen, getFinalHashPtr } from "../evidence/ledger";
export { getTracePtr, getTraceLen } from "../evidence/trace";
export {
  getEvalType, getEvalInt, getEvalStrOff, getEvalStrLen,
  getExprLen, getExprType, getBindingCount
} from "./expressions_eval";

let irLoaded: bool = false;
let irLen: i32 = 0;
let taskCount_: i32 = 0;
let resultCode: i32 = E_OK;

export function getInputPtr(): i32 {
  return VM_IR_PTR;
}

export function getReplayPtr(): i32 {
  return VM_REPLAY_PTR;
}

export function setLimits(
  maxWorkers: i32, maxRevisions: i32, timeoutSeconds: i32,
  maxTasks: i32, maxToolCalls: i32
): void {
  resSetLimits(maxWorkers, maxRevisions, timeoutSeconds, maxTasks, maxToolCalls);
}

export function getTaskCount(): i32 {
  return taskCount_;
}

export function getResultCode(): i32 {
  return resultCode;
}

export function getTaskState(i: i32): i32 {
  return getState(i);
}

export function getLedgerCount(): i32 {
  return getEntryCount();
}

export function getTraceCount(): i32 {
  return traceCount();
}

// Load and validate an IR blob at (irPtr, len). Copies it into the
// VM's own buffer and resets all VM state. Returns E_OK or E_IR.
export function loadIR(irPtr: i32, len: i32): i32 {
  let code: i32 = validateBlob(irPtr, len);
  if (code != E_OK) {
    irLoaded = false;
    resultCode = code;
    return code;
  }
  if (len > VM_IR_MAX) {
    irLoaded = false;
    resultCode = E_IR;
    return E_IR;
  }
  if (irPtr != VM_IR_PTR) {
    for (let i: i32 = 0; i < len; i++) {
      store<u8>(VM_IR_PTR + i, load<u8>(irPtr + i));
    }
  }
  irLen = len;
  irLoaded = true;
  resultCode = E_OK;
  resetClock();
  resetLedger();
  resetTrace();
  resetUsage();
  clearBindings();
  let n: i32 = taskCount(VM_IR_PTR);
  taskCount_ = n;
  if (n > 0 && n <= MAX_TASKS) resetStates(n);
  for (let i: i32 = 0; i < MAX_TASKS; i++) {
    store<i32>(VM_RESERVE_PTR + i * 8 + RSV_WORKERS, 0);
    store<i32>(VM_RESERVE_PTR + i * 8 + RSV_TOOL_CALLS, 0);
  }
  return E_OK;
}

// Record one ledger event, advancing the logical clock once.
function recordEvent(op: i32, taskIdx: i32): void {
  let t: i32 = tick();
  append(op, taskIdx, t);
}

// Perform a state transition and record it in the ledger and trace.
// Returns E_OK or E_STATE.
function doTransition(t: i32, toState: i32, op: i32): i32 {
  let from: i32 = getState(t);
  let rc: i32 = transition(t, toState);
  if (rc != E_OK) return rc;
  let tickVal: i32 = tick();
  append(op, t, tickVal);
  record(tickVal, t, from, toState);
  return E_OK;
}

// Reject a task (best effort): transition to REJECTED and record it.
function rejectTask(t: i32): void {
  let from: i32 = getState(t);
  if (transition(t, ST_REJECTED) == E_OK) {
    let tickVal: i32 = tick();
    append(OP_REJECT, t, tickVal);
    record(tickVal, t, from, ST_REJECTED);
  }
}

// Execute the loaded IR. Returns E_OK or the first error code.
export function run(): i32 {
  if (!irLoaded) {
    resultCode = E_VM;
    return resultCode;
  }
  // Topological order (also validates dependency targets).
  let code: i32 = schedule(VM_IR_PTR, irLen);
  if (code != E_OK) {
    resultCode = code;
    return resultCode;
  }
  // SEAL: the first instruction must seal the document hash.
  if (instrCount(VM_IR_PTR) == 0 || instrOp(VM_IR_PTR, 0) != OP_SEAL) {
    resultCode = E_IR;
    return resultCode;
  }
  if (instrB(VM_IR_PTR, 0) <= 0) {
    resultCode = E_IR;
    return resultCode;
  }
  recordEvent(OP_SEAL, -1);
  // Constitution: load the predicate table, then evaluate ASSERTs.
  code = loadConstitution(VM_IR_PTR);
  if (code != E_OK) {
    resultCode = code;
    return resultCode;
  }
  code = evaluateAsserts(VM_IR_PTR);
  for (let i: i32 = 0; i < instrCount(VM_IR_PTR); i++) {
    if (instrOp(VM_IR_PTR, i) == OP_ASSERT) recordEvent(OP_ASSERT, -1);
  }
  if (code != E_OK) {
    resultCode = code;
    return resultCode;
  }
  let poolBase: i32 = poolStart(VM_IR_PTR);
  let orderLen: i32 = getOrderLen();
  let count: i32 = instrCount(VM_IR_PTR);
  for (let o: i32 = 0; o < orderLen; o++) {
    let t: i32 = getOrderAt(o);
    clearBindings();
    // BIND: evaluate this task's input bindings, in stream order.
    for (let i: i32 = 0; i < count; i++) {
      if (instrOp(VM_IR_PTR, i) == OP_BIND && instrA(VM_IR_PTR, i) == t) {
        let rc: i32 = evalBinding(
          t, instrB(VM_IR_PTR, i), instrC(VM_IR_PTR, i),
          instrD(VM_IR_PTR, i), instrE(VM_IR_PTR, i), poolBase
        );
        if (rc != E_OK) {
          rejectTask(t);
          resultCode = rc;
          return resultCode;
        }
      }
    }
    // RESERVE: find this task's reservation.
    let resW: i32 = 0;
    let resT: i32 = 0;
    let foundReserve: bool = false;
    for (let i: i32 = 0; i < count; i++) {
      if (instrOp(VM_IR_PTR, i) == OP_RESERVE && instrA(VM_IR_PTR, i) == t) {
        resW = instrB(VM_IR_PTR, i);
        resT = instrC(VM_IR_PTR, i);
        foundReserve = true;
        break;
      }
    }
    if (foundReserve) {
      let rc: i32 = reserve(resW, resT);
      if (rc != E_OK) {
        rejectTask(t);
        resultCode = rc;
        return resultCode;
      }
      store<i32>(VM_RESERVE_PTR + t * 8 + RSV_WORKERS, resW);
      store<i32>(VM_RESERVE_PTR + t * 8 + RSV_TOOL_CALLS, resT);
      recordEvent(OP_RESERVE, t);
    }
    // ADMIT: requires the constitution to hold.
    let rc: i32 = admitTask(t);
    if (rc != E_OK) {
      rejectTask(t);
      resultCode = rc;
      return resultCode;
    }
    rc = doTransition(t, ST_ADMITTED, OP_ADMIT);
    if (rc != E_OK) {
      resultCode = rc;
      return resultCode;
    }
    // DISPATCH: invoke the authorized handler.
    rc = doTransition(t, ST_RUNNING, OP_DISPATCH);
    if (rc != E_OK) {
      resultCode = rc;
      return resultCode;
    }
    // VERIFY: validate the result.
    rc = doTransition(t, ST_DONE, OP_VERIFY);
    if (rc != E_OK) {
      resultCode = rc;
      return resultCode;
    }
    // RELEASE: free the budget.
    if (foundReserve) {
      release(resW, resT);
      recordEvent(OP_RELEASE, t);
    }
  }
  // HALT: terminate the computation.
  recordEvent(OP_HALT, -1);
  resultCode = E_OK;
  return E_OK;
}

export function main(): i32 {
  return 0;
}

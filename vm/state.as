// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Task state machine. States live in fixed linear memory
// (VM_TASK_STATE_PTR, one i32 per task). Explicit transitions only;
// an invalid transition returns E_STATE and changes nothing.
//
//   PENDING(0) --ADMIT--> ADMITTED(1) --DISPATCH--> RUNNING(2)
//   RUNNING(2) --VERIFY--> DONE(3)
//   PENDING/ADMITTED/RUNNING --REJECT--> REJECTED(4)
//   DONE and REJECTED are terminal: no transition out.

import { E_OK, E_STATE, MAX_TASKS } from "../mxml/schema";
import { VM_TASK_STATE_PTR } from "./schema";

export const ST_PENDING: i32 = 0;
export const ST_ADMITTED: i32 = 1;
export const ST_RUNNING: i32 = 2;
export const ST_DONE: i32 = 3;
export const ST_REJECTED: i32 = 4;

export function resetStates(taskCount: i32): void {
  for (let i: i32 = 0; i < taskCount; i++) {
    store<i32>(VM_TASK_STATE_PTR + i * 4, ST_PENDING);
  }
}

export function getState(taskIdx: i32): i32 {
  if (taskIdx < 0 || taskIdx >= MAX_TASKS) return -1;
  return load<i32>(VM_TASK_STATE_PTR + taskIdx * 4);
}

function isAllowed(from: i32, to: i32): bool {
  if (to == ST_REJECTED) {
    return from == ST_PENDING || from == ST_ADMITTED || from == ST_RUNNING;
  }
  if (from == ST_PENDING) return to == ST_ADMITTED;
  if (from == ST_ADMITTED) return to == ST_RUNNING;
  if (from == ST_RUNNING) return to == ST_DONE;
  return false;
}

// Attempt a transition. Returns E_OK, or E_STATE when the transition is
// not allowed (the state is left unchanged).
export function transition(taskIdx: i32, toState: i32): i32 {
  if (taskIdx < 0 || taskIdx >= MAX_TASKS) return E_STATE;
  let from: i32 = load<i32>(VM_TASK_STATE_PTR + taskIdx * 4);
  if (!isAllowed(from, toState)) return E_STATE;
  store<i32>(VM_TASK_STATE_PTR + taskIdx * 4, toState);
  return E_OK;
}

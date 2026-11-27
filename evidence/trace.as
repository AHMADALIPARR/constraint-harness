// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// State transition trace. Records (tick, taskIdx, fromState, toState)
// for every state transition the VM makes. Append-only, fixed linear
// memory (VM_TRACE_PTR). Entry (16 bytes): +0 tick i32, +4 taskIdx i32,
// +8 fromState i32, +12 toState i32.

import {
  VM_TRACE_PTR, TRACE_MAX_ENTRIES, TRACE_ENTRY_SIZE,
  TR_TICK, TR_TASK, TR_FROM, TR_TO
} from "../vm/schema";

let traceCount_: i32 = 0;

export function resetTrace(): void {
  traceCount_ = 0;
}

export function traceCount(): i32 {
  return traceCount_;
}

export function getTracePtr(): i32 {
  return VM_TRACE_PTR;
}

export function getTraceLen(): i32 {
  return traceCount_ * TRACE_ENTRY_SIZE;
}

// Record one transition. Returns the entry index, or -1 when full.
export function record(tick: i32, taskIdx: i32, fromState: i32, toState: i32): i32 {
  if (traceCount_ >= TRACE_MAX_ENTRIES) return -1;
  let p: i32 = VM_TRACE_PTR + traceCount_ * TRACE_ENTRY_SIZE;
  store<i32>(p + TR_TICK, tick);
  store<i32>(p + TR_TASK, taskIdx);
  store<i32>(p + TR_FROM, fromState);
  store<i32>(p + TR_TO, toState);
  let idx: i32 = traceCount_;
  traceCount_++;
  return idx;
}

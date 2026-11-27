// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Resource budget enforcement against the document Limits.
// RESERVE decrements the budget and fails with E_BUDGET when the
// request would exceed it; RELEASE restores it. Usage is tracked per
// run and reset by setLimits. All five limits are stored here so the
// expression evaluator can resolve `limits.*` identifiers.

import { E_OK, E_BUDGET } from "../mxml/schema";

let maxWorkers: i32 = 0;
let maxRevisions: i32 = 0;
let timeoutSeconds: i32 = 0;
let maxTasks: i32 = 0;
let maxToolCalls: i32 = 0;
let workersUsed: i32 = 0;
let toolCallsUsed: i32 = 0;

export function setLimits(
  w: i32, r: i32, t: i32, mt: i32, mc: i32
): void {
  maxWorkers = w;
  maxRevisions = r;
  timeoutSeconds = t;
  maxTasks = mt;
  maxToolCalls = mc;
  workersUsed = 0;
  toolCallsUsed = 0;
}

export function getMaxWorkers(): i32 { return maxWorkers; }
export function getMaxRevisions(): i32 { return maxRevisions; }
export function getTimeoutSeconds(): i32 { return timeoutSeconds; }
export function getMaxTasks(): i32 { return maxTasks; }
export function getMaxToolCalls(): i32 { return maxToolCalls; }
export function getWorkersUsed(): i32 { return workersUsed; }
export function getToolCallsUsed(): i32 { return toolCallsUsed; }

// Reset usage counters without changing the limits.
export function resetUsage(): void {
  workersUsed = 0;
  toolCallsUsed = 0;
}

// Reserve budget. Returns E_OK, or E_BUDGET when the request would
// exceed maxWorkers or maxToolCalls. Negative requests are rejected.
export function reserve(workers: i32, toolCalls: i32): i32 {
  if (workers < 0 || toolCalls < 0) return E_BUDGET;
  if (workersUsed + workers > maxWorkers) return E_BUDGET;
  if (toolCallsUsed + toolCalls > maxToolCalls) return E_BUDGET;
  workersUsed += workers;
  toolCallsUsed += toolCalls;
  return E_OK;
}

// Release budget. Clamps at zero; releasing more than reserved is a
// caller error that never grants extra budget.
export function release(workers: i32, toolCalls: i32): void {
  workersUsed -= workers;
  if (workersUsed < 0) workersUsed = 0;
  toolCallsUsed -= toolCalls;
  if (toolCallsUsed < 0) toolCallsUsed = 0;
}

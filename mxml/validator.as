// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Deterministic semantic and resource-bounds validator (validate_mxml).
// Enforces Limits, RuntimeConfig invariants, CommandDecl signatures, and
// TaskDecl dependencies before execution. Returns an error code (E_OK = 0).

import {
  E_OK, E_MAX_WORKERS, E_TIMEOUT, E_TOO_MANY_TASKS, E_UNKNOWN_COMMAND,
  E_SELF_DEP, E_CYCLE, E_UNKNOWN_DEP, MAX_TASKS,
  MXMLDocument, TaskDecl
} from "./schema";
import { sliceEq } from "./parser";

// ---------------------------------------------------------------------------
// DFS state for cycle detection (fixed-size, module globals).
// ---------------------------------------------------------------------------
let visiting: Array<bool> = new Array<bool>(MAX_TASKS);
let visited: Array<bool> = new Array<bool>(MAX_TASKS);
let cycleNode: i32 = -1;

function findTaskIndex(doc: MXMLDocument, idOff: i32, idLen: i32): i32 {
  for (let i: i32 = 0; i < doc.runtime.taskCount; i++) {
    let t: TaskDecl = doc.runtime.tasks[i];
    if (sliceEq(t.idOff, t.idLen, idOff, idLen)) return i;
  }
  return -1;
}

function findCommandIndex(doc: MXMLDocument, idOff: i32, idLen: i32): i32 {
  for (let i: i32 = 0; i < doc.runtime.commandCount; i++) {
    let c = doc.runtime.commands[i];
    if (sliceEq(c.idOff, c.idLen, idOff, idLen)) return i;
  }
  return -1;
}

function dfs(doc: MXMLDocument, idx: i32): bool {
  // Returns false when a cycle is found (cycleNode is set).
  // All dependency targets are guaranteed to resolve by the strict
  // resolution check in validateMXML, so depIdx is never -1 here.
  if (visiting[idx]) { cycleNode = idx; return false; }
  if (visited[idx]) return true;
  visiting[idx] = true;
  let t: TaskDecl = doc.runtime.tasks[idx];
  for (let d: i32 = 0; d < t.depCount; d++) {
    let depIdx: i32 = findTaskIndex(doc, t.depOff[d], t.depLen[d]);
    if (depIdx < 0) continue; // defensive: unreachable after strict resolution
    if (!dfs(doc, depIdx)) return false;
  }
  visiting[idx] = false;
  visited[idx] = true;
  return true;
}

export function validateMXML(doc: MXMLDocument): i32 {
  let rt = doc.runtime;
  let lim = rt.limits;
  if (lim.maxWorkers < 1) return E_MAX_WORKERS;
  if (lim.maxRevisions < 0) return E_MAX_WORKERS; // unreachable after parse; kept for parity
  if (lim.timeoutSeconds < 1) return E_TIMEOUT;
  if (rt.taskCount > lim.maxTasks) return E_TOO_MANY_TASKS;
  // Command reference check.
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    let t: TaskDecl = rt.tasks[i];
    if (findCommandIndex(doc, t.commandOff, t.commandLen) < 0) return E_UNKNOWN_COMMAND;
  }
  // Self-dependency check.
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    let t: TaskDecl = rt.tasks[i];
    for (let d: i32 = 0; d < t.depCount; d++) {
      if (sliceEq(t.idOff, t.idLen, t.depOff[d], t.depLen[d])) return E_SELF_DEP;
    }
  }
  // Strict dependency resolution (v2): every depends_on target must name
  // an existing task. The Python baseline treated unknown targets as
  // leaves (graph.get); that is superseded here — an unresolved reference
  // is a contract error, not a leaf.
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    let t: TaskDecl = rt.tasks[i];
    for (let d: i32 = 0; d < t.depCount; d++) {
      if (findTaskIndex(doc, t.depOff[d], t.depLen[d]) < 0) return E_UNKNOWN_DEP;
    }
  }
  // Cycle detection (DFS over the dependency graph).
  for (let i: i32 = 0; i < MAX_TASKS; i++) { visiting[i] = false; visited[i] = false; }
  cycleNode = -1;
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    if (!dfs(doc, i)) return E_CYCLE;
  }
  return E_OK;
}

export function getCycleNode(): i32 { return cycleNode; }

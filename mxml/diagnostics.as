// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Unified diagnostics: every pipeline stage reports errors the same way.
// A diagnostic is (code, offset, stage, name). The parser sets code and
// offset; the validator sets code (offset 0); codegen sets code on buffer
// overflow. The stage records which pipeline step failed so the host can
// tell a parse error from a validation error from a codegen error without
// guessing from the code number alone.
// Stages: 1 parse, 2 validate, 3 codegen, 4 IR, 5 VM.

import {
  E_OK, E_XML, E_WRONG_ROOT, E_MISSING_VERSION, E_MISSING_CHILD,
  E_MISSING_ATTR, E_BAD_INT, E_NEG_INT, E_DUP_CMD_ID, E_DUP_TASK_ID,
  E_BAD_ISOLATION, E_NO_COMMAND, E_NO_TASK, E_BOUNDS, E_UNKNOWN_TAG,
  E_BAD_REVISION, E_MAX_WORKERS, E_TIMEOUT, E_TOO_MANY_TASKS,
  E_UNKNOWN_COMMAND, E_SELF_DEP, E_CYCLE, E_UNKNOWN_DEP, E_INT_OVERFLOW,
  E_EXPR, E_BUDGET, E_IR, E_VM, E_STATE, E_REPLAY
} from "./schema";

export const STAGE_PARSE: i32 = 1;
export const STAGE_VALIDATE: i32 = 2;
export const STAGE_CODEGEN: i32 = 3;
export const STAGE_IR: i32 = 4;
export const STAGE_VM: i32 = 5;

// Fixed buffer for the error name string (written by errorNameInto).
// Sits above the IR buffer, clear of the heap.
export const DIAG_NAME_PTR: i32 = 155648;
export const DIAG_NAME_MAX: i32 = 32;

let diagCode: i32 = E_OK;
let diagOffset: i32 = 0;
let diagStage: i32 = 0;

export function setDiagnostic(code: i32, offset: i32, stage: i32): void {
  diagCode = code;
  diagOffset = offset;
  diagStage = stage;
}

export function getDiagCode(): i32 { return diagCode; }
export function getDiagOffset(): i32 { return diagOffset; }
export function getDiagStage(): i32 { return diagStage; }
export function getErrorNamePtr(): i32 { return DIAG_NAME_PTR; }

// Write the error name for `code` into DIAG_NAME_PTR. Returns the length.
// Names are static; the buffer is overwritten on each call.
export function errorNameInto(code: i32): i32 {
  let name: string = "E_UNKNOWN";
  if (code == E_OK) name = "E_OK";
  else if (code == E_XML) name = "E_XML";
  else if (code == E_WRONG_ROOT) name = "E_WRONG_ROOT";
  else if (code == E_MISSING_VERSION) name = "E_MISSING_VERSION";
  else if (code == E_MISSING_CHILD) name = "E_MISSING_CHILD";
  else if (code == E_MISSING_ATTR) name = "E_MISSING_ATTR";
  else if (code == E_BAD_INT) name = "E_BAD_INT";
  else if (code == E_NEG_INT) name = "E_NEG_INT";
  else if (code == E_DUP_CMD_ID) name = "E_DUP_CMD_ID";
  else if (code == E_DUP_TASK_ID) name = "E_DUP_TASK_ID";
  else if (code == E_BAD_ISOLATION) name = "E_BAD_ISOLATION";
  else if (code == E_NO_COMMAND) name = "E_NO_COMMAND";
  else if (code == E_NO_TASK) name = "E_NO_TASK";
  else if (code == E_BOUNDS) name = "E_BOUNDS";
  else if (code == E_UNKNOWN_TAG) name = "E_UNKNOWN_TAG";
  else if (code == E_BAD_REVISION) name = "E_BAD_REVISION";
  else if (code == E_MAX_WORKERS) name = "E_MAX_WORKERS";
  else if (code == E_TIMEOUT) name = "E_TIMEOUT";
  else if (code == E_TOO_MANY_TASKS) name = "E_TOO_MANY_TASKS";
  else if (code == E_UNKNOWN_COMMAND) name = "E_UNKNOWN_COMMAND";
  else if (code == E_SELF_DEP) name = "E_SELF_DEP";
  else if (code == E_CYCLE) name = "E_CYCLE";
  else if (code == E_UNKNOWN_DEP) name = "E_UNKNOWN_DEP";
  else if (code == E_INT_OVERFLOW) name = "E_INT_OVERFLOW";
  else if (code == E_EXPR) name = "E_EXPR";
  else if (code == E_BUDGET) name = "E_BUDGET";
  else if (code == E_IR) name = "E_IR";
  else if (code == E_VM) name = "E_VM";
  else if (code == E_STATE) name = "E_STATE";
  else if (code == E_REPLAY) name = "E_REPLAY";
  let len: i32 = name.length;
  if (len > DIAG_NAME_MAX) len = DIAG_NAME_MAX;
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(DIAG_NAME_PTR + i, name.charCodeAt(i));
  }
  return len;
}

// Stage name, for the harness. Returns the length; buffer is DIAG_NAME_PTR.
export function stageNameInto(stage: i32): i32 {
  let name: string = "unknown";
  if (stage == STAGE_PARSE) name = "parse";
  else if (stage == STAGE_VALIDATE) name = "validate";
  else if (stage == STAGE_CODEGEN) name = "codegen";
  else if (stage == STAGE_IR) name = "ir";
  else if (stage == STAGE_VM) name = "vm";
  let len: i32 = name.length;
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(DIAG_NAME_PTR + i, name.charCodeAt(i));
  }
  return len;
}

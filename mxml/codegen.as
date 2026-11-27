// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// MXML-to-ActionScript lowering (codegen).
// Lowers a validated MXMLDocument into deterministic ActionScript execution
// handlers (.as) with explicit two-way state bindings ({expr}), a typed
// event/command dispatch table, and a static linear-memory layout.
// The generated source is written to the buffer at CODEGEN_PTR.
// Deterministic: the same document always produces the same bytes.

import {
  E_OK, E_EXPR,
  CODEGEN_PTR, POOL_PTR,
  MXMLDocument, TaskDecl
} from "./schema";
import { sliceEqStr } from "./parser";
import { compileExpr } from "./expressions";

// ---------------------------------------------------------------------------
// Codegen output buffer (bump allocator over CODEGEN_PTR).
// ---------------------------------------------------------------------------
let cgPos: i32 = 0;
const CG_MAX: i32 = 16384;
let cgDigits: Array<u8> = new Array<u8>(12);
// Last codegen error (E_OK, E_EXPR, E_INT_OVERFLOW, or -1 for overflow).
let cgErr: i32 = E_OK;

export function getCodegenError(): i32 { return cgErr; }

function cgByte(b: u8): bool {
  if (cgPos >= CG_MAX) return false;
  store<u8>(CODEGEN_PTR + cgPos, b);
  cgPos += 1;
  return true;
}

function cgStr(s: string): bool {
  for (let i: i32 = 0; i < s.length; i++) {
    if (!cgByte(s.charCodeAt(i) as u8)) return false;
  }
  return true;
}

function cgSlice(off: i32, len: i32): bool {
  for (let i: i32 = 0; i < len; i++) {
    if (!cgByte(load<u8>(POOL_PTR + off + i))) return false;
  }
  return true;
}

// Emit a pool slice as an escaped ActionScript string literal (no quotes).
function cgEscapedSlice(off: i32, len: i32): bool {
  for (let i: i32 = 0; i < len; i++) {
    let b: u8 = load<u8>(POOL_PTR + off + i);
    if (b == 34) { // '"'
      if (!cgStr("\\\"")) return false;
    } else if (b == 92) { // '\'
      if (!cgStr("\\\\")) return false;
    } else if (b == 10) {
      if (!cgStr("\\n")) return false;
    } else if (b == 13) {
      if (!cgStr("\\r")) return false;
    } else if (b == 9) {
      if (!cgStr("\\t")) return false;
    } else {
      if (!cgByte(b)) return false;
    }
  }
  return true;
}

function cgInt(v: i32): bool {
  if (v == 0) return cgStr("0");
  let neg: bool = false;
  let x: i32 = v;
  if (x < 0) { neg = true; x = -x; }
  let digits: Array<u8> = cgDigits;
  let n: i32 = 0;
  while (x > 0) {
    digits[n] = ((x % 10) + 48) as u8;
    x /= 10;
    n++;
  }
  if (neg) {
    if (!cgByte(45)) return false;
  }
  for (let i: i32 = n - 1; i >= 0; i--) {
    if (!cgByte(digits[i])) return false;
  }
  return true;
}

// Is this input value a two-way state binding? A binding is a value that
// starts with '{' and ends with '}' (e.g. "{state.count}").
function isBinding(off: i32, len: i32): bool {
  if (len < 2) return false;
  return load<u8>(POOL_PTR + off) == 123 && load<u8>(POOL_PTR + off + len - 1) == 125;
}

// ---------------------------------------------------------------------------
// Main entry: lower the document. Returns the output byte length, or -1 on
// failure (buffer overflow, or a malformed binding expression — see
// getCodegenError for the code: E_EXPR / E_INT_OVERFLOW).
// ---------------------------------------------------------------------------
export function codegenMXML(doc: MXMLDocument): i32 {
  cgPos = 0;
  cgErr = E_OK;
  let rt = doc.runtime;
  // Header.
  if (!cgStr("// Copyright (C) 2026 AHMADALIPARR\n")) return -1;
  if (!cgStr("// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001\n")) return -1;
  if (!cgStr("// Generated from MXML runtime=\"")) return -1;
  if (!cgEscapedSlice(rt.idOff, rt.idLen)) return -1;
  if (!cgStr("\" hash=\"")) return -1;
  if (!cgSlice(doc.hashOff, doc.hashLen)) return -1;
  if (!cgStr("\"\n// Do not edit. Deterministic lowering of the validated document.\n\n")) return -1;
  // Limits as constants.
  if (!cgStr("export const MAX_WORKERS: i32 = ")) return -1;
  if (!cgInt(rt.limits.maxWorkers)) return -1;
  if (!cgStr(";\nexport const TIMEOUT_SECONDS: i32 = ")) return -1;
  if (!cgInt(rt.limits.timeoutSeconds)) return -1;
  if (!cgStr(";\nexport const TASK_COUNT: i32 = ")) return -1;
  if (!cgInt(rt.taskCount)) return -1;
  if (!cgStr(";\n\n")) return -1;
  // Command table.
  if (!cgStr("// Command table: index -> id, type, isolation, version.\n")) return -1;
  for (let i: i32 = 0; i < rt.commandCount; i++) {
    let c = rt.commands[i];
    if (!cgStr("export const CMD_")) return -1;
    if (!cgInt(i)) return -1;
    if (!cgStr("_ID: string = \"")) return -1;
    if (!cgEscapedSlice(c.idOff, c.idLen)) return -1;
    if (!cgStr("\";\nexport const CMD_")) return -1;
    if (!cgInt(i)) return -1;
    if (!cgStr("_TYPE: string = \"")) return -1;
    if (!cgEscapedSlice(c.typeOff, c.typeLen)) return -1;
    if (!cgStr("\";\n")) return -1;
  }
  if (!cgStr("\n")) return -1;
  // Task handlers with state bindings.
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    let t: TaskDecl = rt.tasks[i];
    if (!cgStr("// task ")) return -1;
    if (!cgSlice(t.idOff, t.idLen)) return -1;
    if (!cgStr(" command ")) return -1;
    if (!cgSlice(t.commandOff, t.commandLen)) return -1;
    if (t.depCount > 0) {
      if (!cgStr(" deps ")) return -1;
      for (let d: i32 = 0; d < t.depCount; d++) {
        if (d > 0) { if (!cgStr(",")) return -1; }
        if (!cgSlice(t.depOff[d], t.depLen[d])) return -1;
      }
    }
    if (!cgStr("\n")) return -1;
    if (!cgStr("export function handler_")) return -1;
    if (!cgInt(i)) return -1;
    if (!cgStr("(): i32 {\n")) return -1;
    // Bind each input: literal set() or binding bind().
    for (let k: i32 = 0; k < t.inputCount; k++) {
      let kOff: i32 = t.inputKeyOff[k];
      let kLen: i32 = t.inputKeyLen[k];
      let vOff: i32 = t.inputValOff[k];
      let vLen: i32 = t.inputValLen[k];
      if (isBinding(vOff, vLen)) {
        // Validate and type-check the inner expression (without the
        // braces). A malformed expression is E_EXPR, not a silent bind.
        let exprCode: i32 = compileExpr(vOff + 1, vLen - 2);
        if (exprCode != E_OK) { cgErr = exprCode; return -1; }
        if (!cgStr("  bind(\"")) return -1;
        if (!cgEscapedSlice(kOff, kLen)) return -1;
        if (!cgStr("\", ")) return -1;
        // Emit the inner expression (without the braces).
        if (!cgEscapedSlice(vOff + 1, vLen - 2)) return -1;
        if (!cgStr(");\n")) return -1;
      } else {
        if (!cgStr("  set(\"")) return -1;
        if (!cgEscapedSlice(kOff, kLen)) return -1;
        if (!cgStr("\", \"")) return -1;
        if (!cgEscapedSlice(vOff, vLen)) return -1;
        if (!cgStr("\");\n")) return -1;
      }
    }
    if (!cgStr("  return ")) return -1;
    if (!cgInt(i)) return -1;
    if (!cgStr(";\n}\n\n")) return -1;
  }
  // Dispatch table: task index -> handler.
  if (!cgStr("// Dispatch: task index -> handler. Returns the task index, or -1.\n")) return -1;
  if (!cgStr("export function dispatch(taskIndex: i32): i32 {\n")) return -1;
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    if (!cgStr("  if (taskIndex == ")) return -1;
    if (!cgInt(i)) return -1;
    if (!cgStr(") return handler_")) return -1;
    if (!cgInt(i)) return -1;
    if (!cgStr("();\n")) return -1;
  }
  if (!cgStr("  return -1;\n}\n")) return -1;
  return cgPos;
}

export function getCodegenLen(): i32 { return cgPos; }
export function getCodegenPtr(): i32 { return CODEGEN_PTR; }

// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Expression bytecode evaluator for BIND values.
// A BIND value `{expr}` is compiled (infix to postfix, same grammar as
// ../mxml/expressions.as) and evaluated by a stack machine over the
// postfix bytecode:
//   PUSH_INT 1 + i32, PUSH_STR 2 + u16 len + bytes,
//   PUSH_BOOL 3 + u8, PUSH_IDENT 4 + u16 len + bytes,
//   ADD 10, SUB 11, MUL 12, DIV 13, MOD 14, EQ 15, NE 16, LT 17,
//   GT 18, LE 19, GE 20, AND 21, OR 22, NOT 23, NEG 24.
// Identifiers resolve against the current task's bound inputs and the
// document limits (limits.max_workers, limits.max_revisions,
// limits.timeout_seconds, limits.max_tasks, limits.max_tool_calls).
// Division/modulo by zero, arithmetic overflow, and runtime type
// mismatches are E_EXPR. The value stack lives in fixed linear memory
// (VM_EXPR_STACK_PTR); the compiled bytecode in VM_EXPR_CODE_PTR;
// evaluated strings in VM_STRBUF_PTR.

import {
  E_OK, E_EXPR, E_INT_OVERFLOW
} from "../mxml/schema";
import {
  VM_EXPR_STACK_PTR, EXPR_STACK_MAX, VALUE_SIZE,
  VAL_TYPE, VAL_INT, VAL_STR_OFF, VAL_STR_LEN,
  VM_EXPR_CODE_PTR, EXPR_CODE_MAX,
  VM_STRBUF_PTR, STRBUF_MAX,
  VM_BIND_PTR, BIND_MAX, BIND_ENTRY_SIZE,
  BND_KEY_OFF, BND_KEY_LEN, BND_TYPE, BND_INT, BND_STR_OFF, BND_STR_LEN
} from "./schema";
import {
  getMaxWorkers, getMaxRevisions, getTimeoutSeconds,
  getMaxTasks, getMaxToolCalls
} from "./resources";

export const TY_UNKNOWN: i32 = 0;
export const TY_INT: i32 = 1;
export const TY_STR: i32 = 2;
export const TY_BOOL: i32 = 3;

export const EX_PUSH_INT: i32 = 1;
export const EX_PUSH_STR: i32 = 2;
export const EX_PUSH_BOOL: i32 = 3;
export const EX_PUSH_IDENT: i32 = 4;
export const EX_ADD: i32 = 10;
export const EX_SUB: i32 = 11;
export const EX_MUL: i32 = 12;
export const EX_DIV: i32 = 13;
export const EX_MOD: i32 = 14;
export const EX_EQ: i32 = 15;
export const EX_NE: i32 = 16;
export const EX_LT: i32 = 17;
export const EX_GT: i32 = 18;
export const EX_LE: i32 = 19;
export const EX_GE: i32 = 20;
export const EX_AND: i32 = 21;
export const EX_OR: i32 = 22;
export const EX_NOT: i32 = 23;
export const EX_NEG: i32 = 24;

// ---------------------------------------------------------------------------
// Compiler state (module-level, reset per compileExpr call).
// ---------------------------------------------------------------------------
const TK_INT: i32 = 1;
const TK_STR: i32 = 2;
const TK_BOOL: i32 = 3;
const TK_IDENT: i32 = 4;
const TK_OP: i32 = 5;
const TK_LPAREN: i32 = 6;
const TK_RPAREN: i32 = 7;
const TK_EOF: i32 = 8;

const OP_OR: i32 = 1;
const OP_AND: i32 = 2;
const OP_EQ: i32 = 3;
const OP_NE: i32 = 4;
const OP_LT: i32 = 5;
const OP_GT: i32 = 6;
const OP_LE: i32 = 7;
const OP_GE: i32 = 8;
const OP_ADD: i32 = 9;
const OP_SUB: i32 = 10;
const OP_MUL: i32 = 11;
const OP_DIV: i32 = 12;
const OP_MOD: i32 = 13;
const OP_NOT: i32 = 14;
const OP_NEG: i32 = 15;

const MAX_TOKENS: i32 = 128;

let tokKind: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokOff: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokLen: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokVal: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokCount: i32 = 0;
let tokPos: i32 = 0;
let exprErr: i32 = E_OK;
let exprOutLen: i32 = 0;
let exprType: i32 = 0;
// Expression source base (absolute pointer into the IR pool).
let exprBase: i32 = 0;
let exprOff: i32 = 0;
let exprLen: i32 = 0;

function isDigit(b: i32): bool { return b >= 48 && b <= 57; }
function isAlpha(b: i32): bool {
  return (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || b == 95;
}
function isAlnum(b: i32): bool { return isAlpha(b) || isDigit(b); }

function exByteAt(i: i32): i32 {
  return load<u8>(exprBase + exprOff + i);
}

function addTok(kind: i32, off: i32, len: i32, val: i32): bool {
  if (tokCount >= MAX_TOKENS) { exprErr = E_EXPR; return false; }
  tokKind[tokCount] = kind;
  tokOff[tokCount] = off;
  tokLen[tokCount] = len;
  tokVal[tokCount] = val;
  tokCount++;
  return true;
}

function tokenize(): i32 {
  tokCount = 0;
  tokPos = 0;
  exprErr = E_OK;
  let i: i32 = 0;
  while (i < exprLen) {
    let b: i32 = exByteAt(i);
    if (b == 32 || b == 9 || b == 10 || b == 13) { i++; continue; }
    if (isDigit(b)) {
      let start: i32 = i;
      let v: i64 = 0;
      while (i < exprLen && isDigit(exByteAt(i))) {
        let d: i64 = exByteAt(i) - 48;
        if (v > (2147483647 - d) / 10) { exprErr = E_INT_OVERFLOW; return exprErr; }
        v = v * 10 + d;
        i++;
      }
      if (!addTok(TK_INT, start, i - start, i32(v))) return exprErr;
      continue;
    }
    if (b == 34) {
      let start: i32 = i + 1;
      i++;
      while (i < exprLen && exByteAt(i) != 34) {
        if (exByteAt(i) == 92) { exprErr = E_EXPR; return exprErr; }
        i++;
      }
      if (i >= exprLen) { exprErr = E_EXPR; return exprErr; }
      if (!addTok(TK_STR, start, i - start, 0)) return exprErr;
      i++;
      continue;
    }
    if (isAlpha(b)) {
      let start: i32 = i;
      while (i < exprLen) {
        let c: i32 = exByteAt(i);
        if (isAlnum(c) || c == 46) i++;
        else break;
      }
      let l: i32 = i - start;
      if (l == 4 && exByteAt(start) == 116) {
        if (!addTok(TK_BOOL, start, l, 1)) return exprErr;
      } else if (l == 5 && exByteAt(start) == 102) {
        if (!addTok(TK_BOOL, start, l, 0)) return exprErr;
      } else {
        if (!addTok(TK_IDENT, start, l, 0)) return exprErr;
      }
      continue;
    }
    if (b == 40) { if (!addTok(TK_LPAREN, i, 1, 0)) return exprErr; i++; continue; }
    if (b == 41) { if (!addTok(TK_RPAREN, i, 1, 0)) return exprErr; i++; continue; }
    if (i + 1 < exprLen) {
      let b2: i32 = exByteAt(i + 1);
      if (b == 61 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_EQ)) return exprErr; i += 2; continue; }
      if (b == 33 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_NE)) return exprErr; i += 2; continue; }
      if (b == 60 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_LE)) return exprErr; i += 2; continue; }
      if (b == 62 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_GE)) return exprErr; i += 2; continue; }
      if (b == 38 && b2 == 38) { if (!addTok(TK_OP, i, 2, OP_AND)) return exprErr; i += 2; continue; }
      if (b == 124 && b2 == 124) { if (!addTok(TK_OP, i, 2, OP_OR)) return exprErr; i += 2; continue; }
    }
    if (b == 43) { if (!addTok(TK_OP, i, 1, OP_ADD)) return exprErr; i++; continue; }
    if (b == 45) { if (!addTok(TK_OP, i, 1, OP_SUB)) return exprErr; i++; continue; }
    if (b == 42) { if (!addTok(TK_OP, i, 1, OP_MUL)) return exprErr; i++; continue; }
    if (b == 47) { if (!addTok(TK_OP, i, 1, OP_DIV)) return exprErr; i++; continue; }
    if (b == 37) { if (!addTok(TK_OP, i, 1, OP_MOD)) return exprErr; i++; continue; }
    if (b == 60) { if (!addTok(TK_OP, i, 1, OP_LT)) return exprErr; i++; continue; }
    if (b == 62) { if (!addTok(TK_OP, i, 1, OP_GT)) return exprErr; i++; continue; }
    if (b == 33) { if (!addTok(TK_OP, i, 1, OP_NOT)) return exprErr; i++; continue; }
    exprErr = E_EXPR;
    return exprErr;
  }
  if (!addTok(TK_EOF, exprLen, 0, 0)) return exprErr;
  return E_OK;
}

function emitByte(b: i32): bool {
  if (exprOutLen >= EXPR_CODE_MAX) { exprErr = E_EXPR; return false; }
  store<u8>(VM_EXPR_CODE_PTR + exprOutLen, b);
  exprOutLen++;
  return true;
}
function emitI32(v: i32): bool {
  if (exprOutLen + 4 > EXPR_CODE_MAX) { exprErr = E_EXPR; return false; }
  store<i32>(VM_EXPR_CODE_PTR + exprOutLen, v);
  exprOutLen += 4;
  return true;
}
function emitU16(v: i32): bool {
  if (exprOutLen + 2 > EXPR_CODE_MAX) { exprErr = E_EXPR; return false; }
  store<u16>(VM_EXPR_CODE_PTR + exprOutLen, v);
  exprOutLen += 2;
  return true;
}
function emitSlice(absOff: i32, len: i32): bool {
  if (exprOutLen + len > EXPR_CODE_MAX) { exprErr = E_EXPR; return false; }
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(VM_EXPR_CODE_PTR + exprOutLen + i, load<u8>(absOff + i));
  }
  exprOutLen += len;
  return true;
}

function isIntOrUnknown(t: i32): bool { return t == TY_INT || t == TY_UNKNOWN; }
function isBoolOrUnknown(t: i32): bool { return t == TY_BOOL || t == TY_UNKNOWN; }
function typesMatchForRel(t: i32, r: i32): bool {
  if (t == TY_UNKNOWN || r == TY_UNKNOWN) return true;
  if (t != r) return false;
  return t == TY_INT || t == TY_STR;
}

function peekKind(): i32 { return tokKind[tokPos]; }
function peekOp(): i32 { return tokVal[tokPos]; }
function advance(): void { if (tokPos < tokCount) tokPos++; }

function parseOr(): i32 {
  let t: i32 = parseAnd();
  if (exprErr != E_OK) return TY_UNKNOWN;
  while (peekKind() == TK_OP && peekOp() == OP_OR) {
    advance();
    let r: i32 = parseAnd();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!isBoolOrUnknown(t) || !isBoolOrUnknown(r)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (!emitByte(EX_OR)) return TY_UNKNOWN;
    t = TY_BOOL;
  }
  return t;
}

function parseAnd(): i32 {
  let t: i32 = parseEq();
  if (exprErr != E_OK) return TY_UNKNOWN;
  while (peekKind() == TK_OP && peekOp() == OP_AND) {
    advance();
    let r: i32 = parseEq();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!isBoolOrUnknown(t) || !isBoolOrUnknown(r)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (!emitByte(EX_AND)) return TY_UNKNOWN;
    t = TY_BOOL;
  }
  return t;
}

function parseEq(): i32 {
  let t: i32 = parseRel();
  if (exprErr != E_OK) return TY_UNKNOWN;
  while (peekKind() == TK_OP && (peekOp() == OP_EQ || peekOp() == OP_NE)) {
    let op: i32 = peekOp();
    advance();
    let r: i32 = parseRel();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (t != TY_UNKNOWN && r != TY_UNKNOWN && t != r) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (!emitByte(op == OP_EQ ? EX_EQ : EX_NE)) return TY_UNKNOWN;
    t = TY_BOOL;
  }
  return t;
}

function parseRel(): i32 {
  let t: i32 = parseAdd();
  if (exprErr != E_OK) return TY_UNKNOWN;
  while (peekKind() == TK_OP && (peekOp() == OP_LT || peekOp() == OP_GT || peekOp() == OP_LE || peekOp() == OP_GE)) {
    let op: i32 = peekOp();
    advance();
    let r: i32 = parseAdd();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!typesMatchForRel(t, r)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (op == OP_LT) { if (!emitByte(EX_LT)) return TY_UNKNOWN; }
    else if (op == OP_GT) { if (!emitByte(EX_GT)) return TY_UNKNOWN; }
    else if (op == OP_LE) { if (!emitByte(EX_LE)) return TY_UNKNOWN; }
    else { if (!emitByte(EX_GE)) return TY_UNKNOWN; }
    t = TY_BOOL;
  }
  return t;
}

function parseAdd(): i32 {
  let t: i32 = parseMul();
  if (exprErr != E_OK) return TY_UNKNOWN;
  while (peekKind() == TK_OP && (peekOp() == OP_ADD || peekOp() == OP_SUB)) {
    let op: i32 = peekOp();
    advance();
    let r: i32 = parseMul();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!isIntOrUnknown(t) || !isIntOrUnknown(r)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (!emitByte(op == OP_ADD ? EX_ADD : EX_SUB)) return TY_UNKNOWN;
    t = TY_INT;
  }
  return t;
}

function parseMul(): i32 {
  let t: i32 = parseUnary();
  if (exprErr != E_OK) return TY_UNKNOWN;
  while (peekKind() == TK_OP && (peekOp() == OP_MUL || peekOp() == OP_DIV || peekOp() == OP_MOD)) {
    let op: i32 = peekOp();
    advance();
    let r: i32 = parseUnary();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!isIntOrUnknown(t) || !isIntOrUnknown(r)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (op == OP_MUL) { if (!emitByte(EX_MUL)) return TY_UNKNOWN; }
    else if (op == OP_DIV) { if (!emitByte(EX_DIV)) return TY_UNKNOWN; }
    else { if (!emitByte(EX_MOD)) return TY_UNKNOWN; }
    t = TY_INT;
  }
  return t;
}

function parseUnary(): i32 {
  if (peekKind() == TK_OP && peekOp() == OP_NOT) {
    advance();
    let t: i32 = parseUnary();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!isBoolOrUnknown(t)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (!emitByte(EX_NOT)) return TY_UNKNOWN;
    return TY_BOOL;
  }
  if (peekKind() == TK_OP && peekOp() == OP_SUB) {
    advance();
    let t: i32 = parseUnary();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (!isIntOrUnknown(t)) { exprErr = E_EXPR; return TY_UNKNOWN; }
    if (!emitByte(EX_NEG)) return TY_UNKNOWN;
    return TY_INT;
  }
  return parsePrimary();
}

function parsePrimary(): i32 {
  let k: i32 = peekKind();
  if (k == TK_INT) {
    let v: i32 = tokVal[tokPos];
    advance();
    if (!emitByte(EX_PUSH_INT)) return TY_UNKNOWN;
    if (!emitI32(v)) return TY_UNKNOWN;
    return TY_INT;
  }
  if (k == TK_STR) {
    let off: i32 = tokOff[tokPos];
    let len: i32 = tokLen[tokPos];
    advance();
    if (!emitByte(EX_PUSH_STR)) return TY_UNKNOWN;
    if (!emitU16(len)) return TY_UNKNOWN;
    if (!emitSlice(exprBase + exprOff + off, len)) return TY_UNKNOWN;
    return TY_STR;
  }
  if (k == TK_BOOL) {
    let v: i32 = tokVal[tokPos];
    advance();
    if (!emitByte(EX_PUSH_BOOL)) return TY_UNKNOWN;
    if (!emitByte(v)) return TY_UNKNOWN;
    return TY_BOOL;
  }
  if (k == TK_IDENT) {
    let off: i32 = tokOff[tokPos];
    let len: i32 = tokLen[tokPos];
    advance();
    if (!emitByte(EX_PUSH_IDENT)) return TY_UNKNOWN;
    if (!emitU16(len)) return TY_UNKNOWN;
    if (!emitSlice(exprBase + exprOff + off, len)) return TY_UNKNOWN;
    return TY_UNKNOWN;
  }
  if (k == TK_LPAREN) {
    advance();
    let t: i32 = parseOr();
    if (exprErr != E_OK) return TY_UNKNOWN;
    if (peekKind() != TK_RPAREN) { exprErr = E_EXPR; return TY_UNKNOWN; }
    advance();
    return t;
  }
  exprErr = E_EXPR;
  return TY_UNKNOWN;
}

// Compile an expression (pool slice at poolBase+off, length len) to
// postfix bytecode at VM_EXPR_CODE_PTR. Returns E_OK, E_EXPR, or
// E_INT_OVERFLOW. On success, getExprLen() is the bytecode length and
// getExprType() is the static result type.
export function compileExpr(poolBase: i32, off: i32, len: i32): i32 {
  exprErr = E_OK;
  exprOutLen = 0;
  exprType = 0;
  exprBase = poolBase;
  exprOff = off;
  exprLen = len;
  let rc: i32 = tokenize();
  if (rc != E_OK) return rc;
  tokPos = 0;
  let t: i32 = parseOr();
  if (exprErr != E_OK) return exprErr;
  if (peekKind() != TK_EOF) { exprErr = E_EXPR; return exprErr; }
  exprType = t;
  return E_OK;
}

export function getExprLen(): i32 { return exprOutLen; }
export function getExprType(): i32 { return exprType; }
export function getExprError(): i32 { return exprErr; }
export function getExprPtr(): i32 { return VM_EXPR_CODE_PTR; }

// ---------------------------------------------------------------------------
// Evaluator (stack machine).
// ---------------------------------------------------------------------------
let sp: i32 = 0;
let evalErr: i32 = E_OK;
let resType: i32 = 0;
let resInt: i32 = 0;
let resStrOff: i32 = 0;
let resStrLen: i32 = 0;
// Popped value scratch.
let popType: i32 = 0;
let popInt: i32 = 0;
let popOff: i32 = 0;
let popLen: i32 = 0;

// Current-task bindings (VM_BIND_PTR) and string buffer (VM_STRBUF_PTR).
let bindCount: i32 = 0;
let strbufPos: i32 = 0;

export function clearBindings(): void {
  bindCount = 0;
  strbufPos = 0;
}

export function getBindingCount(): i32 {
  return bindCount;
}

export function getEvalType(): i32 { return resType; }
export function getEvalInt(): i32 { return resInt; }
export function getEvalStrOff(): i32 { return resStrOff; }
export function getEvalStrLen(): i32 { return resStrLen; }
export function getEvalError(): i32 { return evalErr; }

function valuePtr(i: i32): i32 {
  return VM_EXPR_STACK_PTR + i * VALUE_SIZE;
}

function pushValue(t: i32, iv: i32, so: i32, sl: i32): bool {
  if (sp >= EXPR_STACK_MAX) { evalErr = E_EXPR; return false; }
  let p: i32 = valuePtr(sp);
  store<i32>(p + VAL_TYPE, t);
  store<i32>(p + VAL_INT, iv);
  store<i32>(p + VAL_STR_OFF, so);
  store<i32>(p + VAL_STR_LEN, sl);
  sp++;
  return true;
}

// Pop the top value into popType/popInt/popOff/popLen. False on underflow.
function popRaw(): bool {
  if (sp <= 0) { evalErr = E_EXPR; return false; }
  sp--;
  let p: i32 = valuePtr(sp);
  popType = load<i32>(p + VAL_TYPE);
  popInt = load<i32>(p + VAL_INT);
  popOff = load<i32>(p + VAL_STR_OFF);
  popLen = load<i32>(p + VAL_STR_LEN);
  return true;
}

function bytesEq(aOff: i32, aLen: i32, bOff: i32, bLen: i32): bool {
  if (aLen != bLen) return false;
  for (let i: i32 = 0; i < aLen; i++) {
    if (load<u8>(aOff + i) != load<u8>(bOff + i)) return false;
  }
  return true;
}

// Copy len bytes at src into the string buffer. Returns the strbuf
// offset (absolute pointer), or -1 when full.
function strbufCopy(src: i32, len: i32): i32 {
  if (strbufPos + len > STRBUF_MAX) { evalErr = E_EXPR; return -1; }
  let dst: i32 = VM_STRBUF_PTR + strbufPos;
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(dst + i, load<u8>(src + i));
  }
  strbufPos += len;
  return dst;
}

// Resolve an identifier (nameOff/nameLen, absolute pointer into the
// bytecode) to a value, pushed on the stack. Returns E_OK or E_EXPR.
function resolveIdent(nameOff: i32, nameLen: i32): i32 {
  // limits.* paths.
  let isLimits: bool = nameLen > 7
    && load<u8>(nameOff + 0) == 108 // 'l'
    && load<u8>(nameOff + 1) == 105 // 'i'
    && load<u8>(nameOff + 2) == 109 // 'm'
    && load<u8>(nameOff + 3) == 105 // 'i'
    && load<u8>(nameOff + 4) == 116 // 't'
    && load<u8>(nameOff + 5) == 115 // 's'
    && load<u8>(nameOff + 6) == 46; // '.'
  if (isLimits) {
    let fieldOff: i32 = nameOff + 7;
    let fieldLen: i32 = nameLen - 7;
    // Compare against the known limit names using a scratch compare.
    // Build the comparison against literal byte patterns.
    if (bytesEqStr(fieldOff, fieldLen, "max_workers")) {
      if (!pushValue(TY_INT, getMaxWorkers(), 0, 0)) return evalErr;
      return E_OK;
    }
    if (bytesEqStr(fieldOff, fieldLen, "max_revisions")) {
      if (!pushValue(TY_INT, getMaxRevisions(), 0, 0)) return evalErr;
      return E_OK;
    }
    if (bytesEqStr(fieldOff, fieldLen, "timeout_seconds")) {
      if (!pushValue(TY_INT, getTimeoutSeconds(), 0, 0)) return evalErr;
      return E_OK;
    }
    if (bytesEqStr(fieldOff, fieldLen, "max_tasks")) {
      if (!pushValue(TY_INT, getMaxTasks(), 0, 0)) return evalErr;
      return E_OK;
    }
    if (bytesEqStr(fieldOff, fieldLen, "max_tool_calls")) {
      if (!pushValue(TY_INT, getMaxToolCalls(), 0, 0)) return evalErr;
      return E_OK;
    }
    return E_EXPR;
  }
  // Bare key: look up the current task's bindings (key bytes are in
  // the IR pool; the binding table stores the key's pool offset/len).
  // The caller passes the ident bytes in the bytecode buffer, so
  // compare against each binding key by reading the IR pool through
  // the stored key pointer. The binding table's keyOff is pool-relative;
  // resolveIdent is given the pool base in identPoolBase.
  for (let i: i32 = 0; i < bindCount; i++) {
    let p: i32 = VM_BIND_PTR + i * BIND_ENTRY_SIZE;
    let kOff: i32 = load<i32>(p + BND_KEY_OFF);
    let kLen: i32 = load<i32>(p + BND_KEY_LEN);
    if (bytesEq(nameOff, nameLen, identPoolBase + kOff, kLen)) {
      let t: i32 = load<i32>(p + BND_TYPE);
      let iv: i32 = load<i32>(p + BND_INT);
      let so: i32 = load<i32>(p + BND_STR_OFF);
      let sl: i32 = load<i32>(p + BND_STR_LEN);
      if (!pushValue(t, iv, so, sl)) return evalErr;
      return E_OK;
    }
  }
  return E_EXPR;
}

// Pool base for binding keys (set by evalBinding before evaluation).
let identPoolBase: i32 = 0;

function bytesEqStr(off: i32, len: i32, s: string): bool {
  if (len != s.length) return false;
  for (let i: i32 = 0; i < len; i++) {
    if (load<u8>(off + i) != (s.charCodeAt(i) as u8)) return false;
  }
  return true;
}

function cmpStr(aOff: i32, aLen: i32, bOff: i32, bLen: i32): i32 {
  let n: i32 = aLen < bLen ? aLen : bLen;
  for (let i: i32 = 0; i < n; i++) {
    let a: i32 = load<u8>(aOff + i);
    let b: i32 = load<u8>(bOff + i);
    if (a != b) return a - b;
  }
  return aLen - bLen;
}

function checkI32(v: i64): i32 {
  if (v > 2147483647 || v < -2147483648) return 1;
  return 0;
}

// Evaluate postfix bytecode at codePtr/codeLen. The result is read with
// getEvalType / getEvalInt / getEvalStrOff / getEvalStrLen.
// Returns E_OK or E_EXPR.
export function evalBytecode(codePtr: i32, codeLen: i32): i32 {
  evalErr = E_OK;
  sp = 0;
  resType = 0;
  resInt = 0;
  resStrOff = 0;
  resStrLen = 0;
  let pc: i32 = 0;
  while (pc < codeLen) {
    let op: i32 = load<u8>(codePtr + pc);
    pc++;
    if (op == EX_PUSH_INT) {
      if (pc + 4 > codeLen) { evalErr = E_EXPR; return evalErr; }
      let v: i32 = load<i32>(codePtr + pc);
      pc += 4;
      if (!pushValue(TY_INT, v, 0, 0)) return evalErr;
    } else if (op == EX_PUSH_STR) {
      if (pc + 2 > codeLen) { evalErr = E_EXPR; return evalErr; }
      let len: i32 = load<u16>(codePtr + pc);
      pc += 2;
      if (pc + len > codeLen) { evalErr = E_EXPR; return evalErr; }
      if (!pushValue(TY_STR, 0, codePtr + pc, len)) return evalErr;
      pc += len;
    } else if (op == EX_PUSH_BOOL) {
      if (pc + 1 > codeLen) { evalErr = E_EXPR; return evalErr; }
      let v: i32 = load<u8>(codePtr + pc);
      pc += 1;
      if (!pushValue(TY_BOOL, v, 0, 0)) return evalErr;
    } else if (op == EX_PUSH_IDENT) {
      if (pc + 2 > codeLen) { evalErr = E_EXPR; return evalErr; }
      let len: i32 = load<u16>(codePtr + pc);
      pc += 2;
      if (pc + len > codeLen) { evalErr = E_EXPR; return evalErr; }
      let rc: i32 = resolveIdent(codePtr + pc, len);
      if (rc != E_OK) { evalErr = rc; return evalErr; }
      pc += len;
    } else if (op == EX_ADD || op == EX_SUB || op == EX_MUL || op == EX_DIV || op == EX_MOD) {
      if (!popRaw()) return evalErr;
      let bTy: i32 = popType; let b: i32 = popInt;
      if (!popRaw()) return evalErr;
      let aTy: i32 = popType; let a: i32 = popInt;
      if (aTy != TY_INT || bTy != TY_INT) { evalErr = E_EXPR; return evalErr; }
      let r: i64 = 0;
      if (op == EX_ADD) r = (a as i64) + (b as i64);
      else if (op == EX_SUB) r = (a as i64) - (b as i64);
      else if (op == EX_MUL) r = (a as i64) * (b as i64);
      else if (op == EX_DIV) {
        if (b == 0) { evalErr = E_EXPR; return evalErr; }
        r = (a as i64) / (b as i64);
      } else {
        if (b == 0) { evalErr = E_EXPR; return evalErr; }
        r = (a as i64) % (b as i64);
      }
      if (checkI32(r) != 0) { evalErr = E_EXPR; return evalErr; }
      if (!pushValue(TY_INT, i32(r), 0, 0)) return evalErr;
    } else if (op == EX_EQ || op == EX_NE) {
      if (!popRaw()) return evalErr;
      let bTy: i32 = popType; let bI: i32 = popInt; let bO: i32 = popOff; let bL: i32 = popLen;
      if (!popRaw()) return evalErr;
      let aTy: i32 = popType; let aI: i32 = popInt; let aO: i32 = popOff; let aL: i32 = popLen;
      if (aTy != bTy) { evalErr = E_EXPR; return evalErr; }
      let eq: bool = false;
      if (aTy == TY_INT || aTy == TY_BOOL) eq = aI == bI;
      else if (aTy == TY_STR) eq = bytesEq(aO, aL, bO, bL);
      else { evalErr = E_EXPR; return evalErr; }
      if (!pushValue(TY_BOOL, (op == EX_EQ ? eq : !eq) ? 1 : 0, 0, 0)) return evalErr;
    } else if (op == EX_LT || op == EX_GT || op == EX_LE || op == EX_GE) {
      if (!popRaw()) return evalErr;
      let bTy: i32 = popType; let bI: i32 = popInt; let bO: i32 = popOff; let bL: i32 = popLen;
      if (!popRaw()) return evalErr;
      let aTy: i32 = popType; let aI: i32 = popInt; let aO: i32 = popOff; let aL: i32 = popLen;
      if (aTy != bTy || (aTy != TY_INT && aTy != TY_STR)) { evalErr = E_EXPR; return evalErr; }
      let c: i32 = 0;
      if (aTy == TY_INT) c = aI - bI;
      else c = cmpStr(aO, aL, bO, bL);
      let r: bool = false;
      if (op == EX_LT) r = c < 0;
      else if (op == EX_GT) r = c > 0;
      else if (op == EX_LE) r = c <= 0;
      else r = c >= 0;
      if (!pushValue(TY_BOOL, r ? 1 : 0, 0, 0)) return evalErr;
    } else if (op == EX_AND || op == EX_OR) {
      if (!popRaw()) return evalErr;
      let bTy: i32 = popType; let bI: i32 = popInt;
      if (!popRaw()) return evalErr;
      let aTy: i32 = popType; let aI: i32 = popInt;
      if (aTy != TY_BOOL || bTy != TY_BOOL) { evalErr = E_EXPR; return evalErr; }
      let r: bool = op == EX_AND ? (aI != 0 && bI != 0) : (aI != 0 || bI != 0);
      if (!pushValue(TY_BOOL, r ? 1 : 0, 0, 0)) return evalErr;
    } else if (op == EX_NOT) {
      if (!popRaw()) return evalErr;
      if (popType != TY_BOOL) { evalErr = E_EXPR; return evalErr; }
      if (!pushValue(TY_BOOL, popInt == 0 ? 1 : 0, 0, 0)) return evalErr;
    } else if (op == EX_NEG) {
      if (!popRaw()) return evalErr;
      if (popType != TY_INT) { evalErr = E_EXPR; return evalErr; }
      if (popInt == -2147483648) { evalErr = E_EXPR; return evalErr; }
      if (!pushValue(TY_INT, -popInt, 0, 0)) return evalErr;
    } else {
      evalErr = E_EXPR;
      return evalErr;
    }
  }
  if (sp != 1) { evalErr = E_EXPR; return evalErr; }
  let p: i32 = valuePtr(0);
  resType = load<i32>(p + VAL_TYPE);
  resInt = load<i32>(p + VAL_INT);
  resStrOff = load<i32>(p + VAL_STR_OFF);
  resStrLen = load<i32>(p + VAL_STR_LEN);
  return E_OK;
}

// Store a binding in the current task's table. A later binding with
// the same key overwrites the earlier one. STR values that live in the
// bytecode buffer are copied into the string buffer first (the code
// buffer is overwritten by the next compile); IR-pool and strbuf
// strings are referenced directly (they are stable).
// Returns E_OK or E_EXPR (table full / string buffer full).
function storeBinding(
  keyOff: i32, keyLen: i32, t: i32, iv: i32, so: i32, sl: i32
): i32 {
  let soAbs: i32 = so;
  if (t == TY_STR && so >= VM_EXPR_CODE_PTR && so < VM_EXPR_CODE_PTR + EXPR_CODE_MAX) {
    let dst: i32 = strbufCopy(so, sl);
    if (dst < 0) return E_EXPR;
    soAbs = dst;
  }
  for (let i: i32 = 0; i < bindCount; i++) {
    let p: i32 = VM_BIND_PTR + i * BIND_ENTRY_SIZE;
    if (bytesEq(identPoolBase + load<i32>(p + BND_KEY_OFF), load<i32>(p + BND_KEY_LEN), identPoolBase + keyOff, keyLen)) {
      store<i32>(p + BND_TYPE, t);
      store<i32>(p + BND_INT, iv);
      store<i32>(p + BND_STR_OFF, soAbs);
      store<i32>(p + BND_STR_LEN, sl);
      return E_OK;
    }
  }
  if (bindCount >= BIND_MAX) return E_EXPR;
  let p: i32 = VM_BIND_PTR + bindCount * BIND_ENTRY_SIZE;
  store<i32>(p + BND_KEY_OFF, keyOff);
  store<i32>(p + BND_KEY_LEN, keyLen);
  store<i32>(p + BND_TYPE, t);
  store<i32>(p + BND_INT, iv);
  store<i32>(p + BND_STR_OFF, soAbs);
  store<i32>(p + BND_STR_LEN, sl);
  bindCount++;
  return E_OK;
}

// Evaluate one BIND value for a task. valOff/valLen are pool-relative
// (into the IR pool at poolBase). A value wrapped in {…} is compiled
// and evaluated as an expression; any other value is a literal string.
// The result is stored as a binding under (keyOff, keyLen).
// Returns E_OK, E_EXPR, or E_INT_OVERFLOW.
export function evalBinding(
  taskIdx: i32, keyOff: i32, keyLen: i32,
  valOff: i32, valLen: i32, poolBase: i32
): i32 {
  identPoolBase = poolBase;
  let isExpr: bool = valLen >= 2
    && load<u8>(poolBase + valOff) == 123
    && load<u8>(poolBase + valOff + valLen - 1) == 125;
  if (!isExpr) {
    // Literal string, referenced directly from the IR pool.
    return storeBinding(keyOff, keyLen, TY_STR, 0, poolBase + valOff, valLen);
  }
  let rc: i32 = compileExpr(poolBase, valOff + 1, valLen - 2);
  if (rc != E_OK) return rc;
  rc = evalBytecode(VM_EXPR_CODE_PTR, exprOutLen);
  if (rc != E_OK) return rc;
  return storeBinding(keyOff, keyLen, resType, resInt, resStrOff, resStrLen);
}

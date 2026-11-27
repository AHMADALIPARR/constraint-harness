// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Typed expression grammar for `{expr}` bindings.
// A binding value `{expr}` is not an opaque string: it is parsed,
// type-checked, and compiled to a postfix bytecode the VM evaluates.
// Grammar (precedence, lowest to highest):
//   or    := and ("||" and)*
//   and   := eq ("&&" eq)*
//   eq    := rel (("==" | "!=") rel)*
//   rel   := add (("<" | ">" | "<=" | ">=") add)*
//   add   := mul (("+" | "-") mul)*
//   mul   := unary (("*" | "/" | "%") unary)*
//   unary := ("!" | "-") unary | primary
//   primary := INT | STR | BOOL | IDENT | "(" or ")"
// Types: INT, STR, BOOL. Arithmetic requires INT; comparison requires
// matching types; logic requires BOOL. A type error is E_EXPR.
// Bytecode (postfix, evaluated by the VM with a value stack):
//   PUSH_INT 1 + i32 value
//   PUSH_STR 2 + u16 len + bytes
//   PUSH_BOOL 3 + u8 value
//   PUSH_IDENT 4 + u16 len + bytes (dotted path, resolved by the VM)
//   ADD 10, SUB 11, MUL 12, DIV 13, MOD 14
//   EQ 15, NE 16, LT 17, GT 18, LE 19, GE 20
//   AND 21, OR 22, NOT 23, NEG 24

import { E_OK, E_EXPR, E_INT_OVERFLOW, POOL_PTR } from "./schema";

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

// Bytecode output buffer (fixed, in the mxml wasm above the diagnostics
// buffer). EXPR_PTR is the buffer base; EXPR_MAX bounds it.
export const EXPR_PTR: i32 = 155712;
export const EXPR_MAX: i32 = 4096;

// Token kinds.
const TK_INT: i32 = 1;
const TK_STR: i32 = 2;
const TK_BOOL: i32 = 3;
const TK_IDENT: i32 = 4;
const TK_OP: i32 = 5;
const TK_LPAREN: i32 = 6;
const TK_RPAREN: i32 = 7;
const TK_EOF: i32 = 8;

// Operator codes (stored in the token value field).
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

// Token storage (fixed arrays, module-level).
let tokKind: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokOff: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokLen: Array<i32> = new Array<i32>(MAX_TOKENS);
let tokVal: Array<i32> = new Array<i32>(MAX_TOKENS); // int value / bool / op code
let tokCount: i32 = 0;
let tokPos: i32 = 0;
let exprErr: i32 = E_OK;
let exprOutLen: i32 = 0;
let exprType: i32 = 0;

function isDigit(b: i32): bool { return b >= 48 && b <= 57; }
function isAlpha(b: i32): bool {
  return (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || b == 95;
}
function isAlnum(b: i32): bool { return isAlpha(b) || isDigit(b); }

function addTok(kind: i32, off: i32, len: i32, val: i32): bool {
  if (tokCount >= MAX_TOKENS) { exprErr = E_EXPR; return false; }
  tokKind[tokCount] = kind;
  tokOff[tokCount] = off;
  tokLen[tokCount] = len;
  tokVal[tokCount] = val;
  tokCount++;
  return true;
}

// Tokenize the expression at pool offset `off` with length `len`.
// The expression bytes live in the document string pool (POOL_PTR).
// Returns E_OK or E_EXPR.
function tokenize(off: i32, len: i32): i32 {
  tokCount = 0;
  tokPos = 0;
  exprErr = E_OK;
  let i: i32 = 0;
  while (i < len) {
    let b: i32 = load<u8>(POOL_PTR + off + i);
    // Whitespace.
    if (b == 32 || b == 9 || b == 10 || b == 13) { i++; continue; }
    // Integer literal (digits only; unary minus is an operator).
    if (isDigit(b)) {
      let start: i32 = i;
      let v: i64 = 0;
      while (i < len && isDigit(load<u8>(POOL_PTR + off + i))) {
        let d: i64 = load<u8>(POOL_PTR + off + i) - 48;
        if (v > (2147483647 - d) / 10) { exprErr = E_INT_OVERFLOW; return exprErr; }
        v = v * 10 + d;
        i++;
      }
      if (!addTok(TK_INT, start, i - start, i32(v))) return exprErr;
      continue;
    }
    // String literal (double-quoted, no escapes except \" and \\).
    if (b == 34) {
      let start: i32 = i + 1;
      i++;
      let out: i32 = start;
      // Decode in place into the pool (the pool is scratch for this expr).
      // We record the decoded span by compacting into the token's slice.
      // Simpler: require no escapes; record the raw span.
      while (i < len && load<u8>(POOL_PTR + off + i) != 34) {
        if (load<u8>(POOL_PTR + off + i) == 92) { exprErr = E_EXPR; return exprErr; }
        i++;
      }
      if (i >= len) { exprErr = E_EXPR; return exprErr; }
      if (!addTok(TK_STR, start, i - start, 0)) return exprErr;
      i++; // closing quote
      continue;
    }
    // Identifier or boolean keyword.
    if (isAlpha(b)) {
      let start: i32 = i;
      while (i < len) {
        let c: i32 = load<u8>(POOL_PTR + off + i);
        if (isAlnum(c) || c == 46) i++; // letters, digits, '_', '.'
        else break;
      }
      let l: i32 = i - start;
      // "true" / "false" are boolean literals.
      if (l == 4 && load<u8>(POOL_PTR + off + start) == 116) { // 't'
        if (!addTok(TK_BOOL, start, l, 1)) return exprErr;
      } else if (l == 5 && load<u8>(POOL_PTR + off + start) == 102) { // 'f'
        if (!addTok(TK_BOOL, start, l, 0)) return exprErr;
      } else {
        if (!addTok(TK_IDENT, start, l, 0)) return exprErr;
      }
      continue;
    }
    // Parentheses.
    if (b == 40) { if (!addTok(TK_LPAREN, i, 1, 0)) return exprErr; i++; continue; }
    if (b == 41) { if (!addTok(TK_RPAREN, i, 1, 0)) return exprErr; i++; continue; }
    // Two-character operators.
    if (i + 1 < len) {
      let b2: i32 = load<u8>(POOL_PTR + off + i + 1);
      if (b == 61 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_EQ)) return exprErr; i += 2; continue; }
      if (b == 33 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_NE)) return exprErr; i += 2; continue; }
      if (b == 60 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_LE)) return exprErr; i += 2; continue; }
      if (b == 62 && b2 == 61) { if (!addTok(TK_OP, i, 2, OP_GE)) return exprErr; i += 2; continue; }
      if (b == 38 && b2 == 38) { if (!addTok(TK_OP, i, 2, OP_AND)) return exprErr; i += 2; continue; }
      if (b == 124 && b2 == 124) { if (!addTok(TK_OP, i, 2, OP_OR)) return exprErr; i += 2; continue; }
    }
    // Single-character operators.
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
  if (!addTok(TK_EOF, len, 0, 0)) return exprErr;
  return E_OK;
}

// Bytecode emission into EXPR_PTR.
function emitByte(b: i32): bool {
  if (exprOutLen >= EXPR_MAX) { exprErr = E_EXPR; return false; }
  store<u8>(EXPR_PTR + exprOutLen, b);
  exprOutLen++;
  return true;
}
function emitI32(v: i32): bool {
  if (exprOutLen + 4 > EXPR_MAX) { exprErr = E_EXPR; return false; }
  store<i32>(EXPR_PTR + exprOutLen, v);
  exprOutLen += 4;
  return true;
}
function emitU16(v: i32): bool {
  if (exprOutLen + 2 > EXPR_MAX) { exprErr = E_EXPR; return false; }
  store<u16>(EXPR_PTR + exprOutLen, v);
  exprOutLen += 2;
  return true;
}
function emitSlice(poolOff: i32, len: i32): bool {
  if (exprOutLen + len > EXPR_MAX) { exprErr = E_EXPR; return false; }
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(EXPR_PTR + exprOutLen + i, load<u8>(POOL_PTR + poolOff + i));
  }
  exprOutLen += len;
  return true;
}

// Type helpers. TY_UNKNOWN (an identifier, resolved by the VM at runtime)
// is compatible with every operator statically; the VM enforces the real
// type when it evaluates. A literal with the wrong type is E_EXPR.
function isIntOrUnknown(t: i32): bool { return t == TY_INT || t == TY_UNKNOWN; }
function isBoolOrUnknown(t: i32): bool { return t == TY_BOOL || t == TY_UNKNOWN; }
function typesMatchForRel(t: i32, r: i32): bool {
  if (t == TY_UNKNOWN || r == TY_UNKNOWN) return true;
  if (t != r) return false;
  return t == TY_INT || t == TY_STR;
}

// Parser (recursive descent over the token array). Each function returns
// the type of the parsed subexpression. On error it sets exprErr and
// returns TY_UNKNOWN; callers detect failure via exprErr, not the return
// value, because TY_UNKNOWN (0) is also a valid type (an identifier).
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
    if (!emitSlice(off, len)) return TY_UNKNOWN;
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
    if (!emitSlice(off, len)) return TY_UNKNOWN;
    // An identifier's type is resolved by the VM at runtime, so its
    // static type is TY_UNKNOWN (compatible with every operator here;
    // the VM enforces the real type when it evaluates).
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

// Parse, type-check, and compile an expression (pool slice off/len) to
// postfix bytecode at EXPR_PTR. Returns E_OK or an error code (E_EXPR,
// E_INT_OVERFLOW). On success, getExprType() is the result type and
// getExprLen() is the bytecode length.
export function compileExpr(off: i32, len: i32): i32 {
  exprErr = E_OK;
  exprOutLen = 0;
  exprType = 0;
  let rc: i32 = tokenize(off, len);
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
export function getExprPtr(): i32 { return EXPR_PTR; }

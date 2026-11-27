// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Strict MXML parser. Rejects malformed input. Never silently repairs.
// Single-pass, zero-allocation lexer/parser over raw byte slices (ptr, len).
// String values are decoded into the fixed string pool (POOL_PTR).
// Every failure sets an explicit error code and the byte offset.

import {
  E_OK, E_XML, E_WRONG_ROOT, E_MISSING_VERSION, E_MISSING_CHILD,
  E_MISSING_ATTR, E_BAD_INT, E_NEG_INT, E_DUP_CMD_ID, E_DUP_TASK_ID,
  E_BAD_ISOLATION, E_NO_COMMAND, E_NO_TASK, E_BOUNDS, E_UNKNOWN_TAG,
  E_BAD_REVISION, E_INT_OVERFLOW,
  MAX_COMMANDS, MAX_TASKS, MAX_AXIOMS, MAX_DEPS, MAX_INPUTS, MAX_INPUT_LEN,
  INPUT_PTR, POOL_PTR, POOL_SIZE, RESULT_PTR,
  RES_STATUS, RES_OFFSET, RES_CMD_COUNT, RES_TASK_COUNT, RES_AXIOM_COUNT,
  Limits, CommandDecl, TaskDecl, RuntimeConfig, MXMLDocument
} from "./schema";

// ---------------------------------------------------------------------------
// Parser state (module globals). The document and its element pools are
// allocated ONCE at module load and reset per parse: zero per-parse
// allocation, so the stub-runtime heap never grows into the fixed buffers.
// ---------------------------------------------------------------------------
let pos: i32 = 0;
let inputLen: i32 = 0;
let errCode: i32 = E_OK;
let errOff: i32 = 0;
let poolPos: i32 = 0;
let doc: MXMLDocument = new MXMLDocument();

// Preallocated element pools (fixed-size, reused across parses).
let cmdPool: Array<CommandDecl> = new Array<CommandDecl>(MAX_COMMANDS);
let taskPool: Array<TaskDecl> = new Array<TaskDecl>(MAX_TASKS);
for (let i: i32 = 0; i < MAX_COMMANDS; i++) cmdPool[i] = new CommandDecl();
for (let i: i32 = 0; i < MAX_TASKS; i++) taskPool[i] = new TaskDecl();

// Scratch for SHA-256 (reused, never reallocated).
let shaW: Array<u32> = new Array<u32>(64);
let shaHv: Array<u32> = new Array<u32>(4);

// Scratch for depends_on splitting (reused per task).
let depOffTmp: Array<i32> = new Array<i32>(MAX_DEPS);
let depLenTmp: Array<i32> = new Array<i32>(MAX_DEPS);

function resetDoc(): void {
  doc.versionOff = 0;
  doc.versionLen = 0;
  doc.hashOff = 0;
  doc.hashLen = 0;
  let rt: RuntimeConfig = doc.runtime;
  rt.idOff = 0;
  rt.idLen = 0;
  rt.limits.maxWorkers = 0;
  rt.limits.maxRevisions = 0;
  rt.limits.timeoutSeconds = 0;
  rt.limits.maxTasks = 256;
  rt.limits.maxToolCalls = 64;
  rt.axiomCount = 0;
  rt.commandCount = 0;
  rt.taskCount = 0;
}

// ---------------------------------------------------------------------------
// SHA-256 (FIPS 180-4), over the raw input bytes. Produces the raw_hash:
// the first 32 hex chars of the digest, stored in the string pool.
// ---------------------------------------------------------------------------
const K256: Array<u32> = [
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
];

function sha256Hex32(): i32 {
  // Returns the pool offset of the 32 hex chars, or -1 on pool overflow.
  // Message is the input bytes at INPUT_PTR, length inputLen.
  let h0: u32 = 0x6a09e667;
  let h1: u32 = 0xbb67ae85;
  let h2: u32 = 0x3c6ef372;
  let h3: u32 = 0xa54ff53a;
  let h4: u32 = 0x510e527f;
  let h5: u32 = 0x9b05688c;
  let h6: u32 = 0x1f83d9ab;
  let h7: u32 = 0x5be0cd19;
  // Padded length: inputLen + 1 (0x80) + 8 (length) rounded up to 64.
  let totalLen: i32 = inputLen + 1 + 8;
  let paddedLen: i32 = ((totalLen + 63) / 64) * 64;
  // Process each 64-byte block.
  let w: Array<u32> = shaW;
  let blockStart: i32 = 0;
  while (blockStart < paddedLen) {
    for (let t: i32 = 0; t < 16; t++) {
      let b: i32 = blockStart + t * 4;
      let v: u32 = 0;
      for (let k: i32 = 0; k < 4; k++) {
        let idx: i32 = b + k;
        let byte: u32 = 0;
        if (idx < inputLen) {
          byte = load<u8>(INPUT_PTR + idx) as u32;
        } else if (idx == inputLen) {
          byte = 0x80;
        } else if (idx >= paddedLen - 8) {
          // Length in bits, big-endian, in the last 8 bytes.
          let bitLen: u64 = (inputLen as u64) * 8;
          let shift: i32 = (paddedLen - 1 - idx) * 8;
          byte = ((bitLen >> shift) & 0xff) as u32;
        } else {
          byte = 0;
        }
        v = (v << 8) | byte;
      }
      w[t] = v;
    }
    for (let t: i32 = 16; t < 64; t++) {
      let s0: u32 = rotr(w[t - 15], 7) ^ rotr(w[t - 15], 18) ^ (w[t - 15] >> 3);
      let s1: u32 = rotr(w[t - 2], 17) ^ rotr(w[t - 2], 19) ^ (w[t - 2] >> 10);
      w[t] = w[t - 16] + s0 + w[t - 7] + s1;
    }
    let a: u32 = h0; let b: u32 = h1; let c: u32 = h2; let d: u32 = h3;
    let e: u32 = h4; let f: u32 = h5; let g: u32 = h6; let hh: u32 = h7;
    for (let t: i32 = 0; t < 64; t++) {
      let S1: u32 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
      let ch: u32 = (e & f) ^ ((~e) & g);
      let temp1: u32 = hh + S1 + ch + K256[t] + w[t];
      let S0: u32 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
      let maj: u32 = (a & b) ^ (a & c) ^ (b & c);
      let temp2: u32 = S0 + maj;
      hh = g; g = f; f = e; e = d + temp1;
      d = c; c = b; b = a; a = temp1 + temp2;
    }
    h0 += a; h1 += b; h2 += c; h3 += d;
    h4 += e; h5 += f; h6 += g; h7 += hh;
    blockStart += 64;
  }
  // Emit the first 16 bytes (h0..h3) as 32 lowercase hex chars into the pool.
  let hexOff: i32 = poolAlloc(32);
  if (hexOff < 0) return -1;
  const hexDigits: string = "0123456789abcdef";
  let hv: Array<u32> = shaHv;
  hv[0] = h0; hv[1] = h1; hv[2] = h2; hv[3] = h3;
  let out: i32 = 0;
  for (let i: i32 = 0; i < 4; i++) {
    let v: u32 = hv[i];
    for (let s: i32 = 28; s >= 0; s -= 4) {
      let nib: u32 = (v >> s) & 0xf;
      store<u8>(POOL_PTR + hexOff + out, hexDigits.charCodeAt(nib as i32) as u8);
      out += 1;
    }
  }
  return hexOff;
}

// ---------------------------------------------------------------------------
// Byte helpers.
// ---------------------------------------------------------------------------
function peek(): u8 {
  if (pos >= inputLen) return 0;
  return load<u8>(INPUT_PTR + pos);
}

function peekAt(off: i32): u8 {
  if (off >= inputLen) return 0;
  return load<u8>(INPUT_PTR + off);
}

function isWS(b: u8): bool {
  return b == 32 || b == 9 || b == 10 || b == 13; // space, tab, LF, CR
}

function isNameStart(b: u8): bool {
  return (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || b == 95; // A-Z a-z _
}

function isNameChar(b: u8): bool {
  return isNameStart(b) || (b >= 48 && b <= 57) || b == 45 || b == 46; // + 0-9 - .
}

function isDigit(b: u8): bool {
  return b >= 48 && b <= 57;
}

function skipWS(): void {
  while (pos < inputLen && isWS(peek())) pos++;
}

function fail(code: i32, off: i32): void {
  if (errCode == E_OK) {
    errCode = code;
    errOff = off;
  }
}

// ---------------------------------------------------------------------------
// String pool (fixed buffer, bump allocator). Returns pool offset or -1.
// ---------------------------------------------------------------------------
function poolAlloc(len: i32): i32 {
  if (poolPos + len > POOL_SIZE) return -1;
  let off: i32 = poolPos;
  poolPos += len;
  return off;
}

function poolWriteByte(b: u8): bool {
  if (poolPos >= POOL_SIZE) return false;
  store<u8>(POOL_PTR + poolPos, b);
  poolPos += 1;
  return true;
}

// Compare a pool slice (off,len) with a literal ASCII string.
// Returns true when equal.
export function sliceEqStr(off: i32, len: i32, s: string): bool {
  if (len != s.length) return false;
  for (let i: i32 = 0; i < len; i++) {
    if (load<u8>(POOL_PTR + off + i) != (s.charCodeAt(i) as u8)) return false;
  }
  return true;
}

// Compare two pool slices for equality.
export function sliceEq(aOff: i32, aLen: i32, bOff: i32, bLen: i32): bool {
  if (aLen != bLen) return false;
  for (let i: i32 = 0; i < aLen; i++) {
    if (load<u8>(POOL_PTR + aOff + i) != load<u8>(POOL_PTR + bOff + i)) return false;
  }
  return true;
}

// ---------------------------------------------------------------------------
// Name parsing. Returns the name as a pool slice via out params.
// On failure sets errCode and returns false.
// ---------------------------------------------------------------------------
let nameOff: i32 = 0;
let nameLen: i32 = 0;

function parseName(): bool {
  skipWS();
  let start: i32 = pos;
  if (pos >= inputLen || !isNameStart(peek())) {
    fail(E_XML, pos);
    return false;
  }
  pos++;
  while (pos < inputLen && isNameChar(peek())) pos++;
  // Copy the name into the pool (names are short; no entities allowed).
  let len: i32 = pos - start;
  let off: i32 = poolAlloc(len);
  if (off < 0) { fail(E_BOUNDS, start); return false; }
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(POOL_PTR + off + i, load<u8>(INPUT_PTR + start + i));
  }
  nameOff = off;
  nameLen = len;
  return true;
}

// ---------------------------------------------------------------------------
// Attribute value parsing. Handles " and ' quotes and the 5 predefined
// entities (&amp; &lt; &gt; &quot; &apos;) plus numeric &#...; / &#x...;.
// The decoded value is written to the pool. Sets valOff/valLen.
// ---------------------------------------------------------------------------
let valOff: i32 = 0;
let valLen: i32 = 0;

function decodeEntity(): bool {
  // pos is at '&'. Decode one entity into the pool. Returns false on error.
  let start: i32 = pos;
  pos++; // skip '&'
  if (pos >= inputLen) { fail(E_XML, start); return false; }
  let b: u8 = peek();
  if (b == 35) {
    // Numeric character reference: &#NN; or &#xHH;
    pos++;
    let hex: bool = false;
    if (pos < inputLen && (peek() == 120 || peek() == 88)) { hex = true; pos++; }
    let v: i32 = 0;
    let digits: i32 = 0;
    while (pos < inputLen && peek() != 59) { // ';'
      let d: u8 = peek();
      if (hex) {
        if (d >= 48 && d <= 57) v = v * 16 + (d - 48);
        else if (d >= 97 && d <= 102) v = v * 16 + (d - 87);
        else if (d >= 65 && d <= 70) v = v * 16 + (d - 55);
        else { fail(E_XML, pos); return false; }
      } else {
        if (!isDigit(d)) { fail(E_XML, pos); return false; }
        v = v * 10 + (d - 48);
      }
      digits++;
      pos++;
    }
    if (digits == 0 || pos >= inputLen || peek() != 59) { fail(E_XML, start); return false; }
    pos++; // skip ';'
    if (v < 0 || v > 127) { fail(E_XML, start); return false; } // ASCII only
    if (!poolWriteByte(v as u8)) { fail(E_BOUNDS, start); return false; }
    return true;
  }
  // Named entity.
  let nameStart: i32 = pos;
  while (pos < inputLen && peek() != 59 && pos - nameStart < 8) pos++;
  if (pos >= inputLen || peek() != 59) { fail(E_XML, start); return false; }
  let nlen: i32 = pos - nameStart;
  pos++; // skip ';'
  // Match against the 5 predefined entities.
  let decoded: i32 = -1;
  if (nlen == 3 && load<u8>(INPUT_PTR + nameStart) == 97 && load<u8>(INPUT_PTR + nameStart + 1) == 109 && load<u8>(INPUT_PTR + nameStart + 2) == 112) decoded = 38; // amp
  else if (nlen == 2 && load<u8>(INPUT_PTR + nameStart) == 108 && load<u8>(INPUT_PTR + nameStart + 1) == 116) decoded = 60; // lt
  else if (nlen == 2 && load<u8>(INPUT_PTR + nameStart) == 103 && load<u8>(INPUT_PTR + nameStart + 1) == 116) decoded = 62; // gt
  else if (nlen == 4 && load<u8>(INPUT_PTR + nameStart) == 113 && load<u8>(INPUT_PTR + nameStart + 1) == 117 && load<u8>(INPUT_PTR + nameStart + 2) == 111 && load<u8>(INPUT_PTR + nameStart + 3) == 116) decoded = 34; // quot
  else if (nlen == 4 && load<u8>(INPUT_PTR + nameStart) == 97 && load<u8>(INPUT_PTR + nameStart + 1) == 112 && load<u8>(INPUT_PTR + nameStart + 2) == 111 && load<u8>(INPUT_PTR + nameStart + 3) == 115) decoded = 39; // apos
  if (decoded < 0) { fail(E_XML, start); return false; }
  if (!poolWriteByte(decoded as u8)) { fail(E_BOUNDS, start); return false; }
  return true;
}

function parseAttrValue(): bool {
  // pos is at the opening quote (" or ').
  let quote: u8 = peek();
  if (quote != 34 && quote != 39) { fail(E_XML, pos); return false; }
  pos++;
  let outStart: i32 = poolPos;
  while (pos < inputLen) {
    let b: u8 = peek();
    if (b == quote) {
      pos++;
      valOff = outStart;
      valLen = poolPos - outStart;
      return true;
    }
    if (b == 60) { fail(E_XML, pos); return false; } // '<' not allowed in attr value
    if (b == 38) { // '&'
      if (!decodeEntity()) return false;
    } else {
      if (!poolWriteByte(b)) { fail(E_BOUNDS, pos); return false; }
      pos++;
    }
  }
  fail(E_XML, pos); // unterminated attribute value
  return false;
}

// ---------------------------------------------------------------------------
// Attribute list for one element. Stores name/value pairs in globals.
// Returns false on error. Attributes are collected into attrNames/attrVals.
// ---------------------------------------------------------------------------
const MAX_ATTRS: i32 = 8;
let attrCount: i32 = 0;
let attrNameOff: Array<i32> = new Array<i32>(MAX_ATTRS);
let attrNameLen: Array<i32> = new Array<i32>(MAX_ATTRS);
let attrValOff: Array<i32> = new Array<i32>(MAX_ATTRS);
let attrValLen: Array<i32> = new Array<i32>(MAX_ATTRS);

function parseAttributes(): bool {
  attrCount = 0;
  while (true) {
    skipWS();
    if (pos >= inputLen) { fail(E_XML, pos); return false; }
    let b: u8 = peek();
    if (b == 62) return true; // '>' end of open tag
    if (b == 47) return true; // '/' (self-closing, handled by caller)
    if (!isNameStart(b)) { fail(E_XML, pos); return false; }
    if (attrCount >= MAX_ATTRS) { fail(E_BOUNDS, pos); return false; }
    if (!parseName()) return false;
    attrNameOff[attrCount] = nameOff;
    attrNameLen[attrCount] = nameLen;
    skipWS();
    if (pos >= inputLen || peek() != 61) { fail(E_XML, pos); return false; } // '='
    pos++;
    skipWS();
    if (pos >= inputLen || (peek() != 34 && peek() != 39)) { fail(E_XML, pos); return false; }
    if (!parseAttrValue()) return false;
    attrValOff[attrCount] = valOff;
    attrValLen[attrCount] = valLen;
    attrCount++;
  }
}

// Find an attribute by name in the current attr list. Returns index or -1.
function findAttr(name: string): i32 {
  for (let i: i32 = 0; i < attrCount; i++) {
    if (sliceEqStr(attrNameOff[i], attrNameLen[i], name)) return i;
  }
  return -1;
}

// Require an attribute; on missing set E_MISSING_ATTR and return false.
// On success sets valOff/valLen to the attribute value.
function requireAttr(name: string): bool {
  let idx: i32 = findAttr(name);
  if (idx < 0) { fail(E_MISSING_ATTR, pos); return false; }
  valOff = attrValOff[idx];
  valLen = attrValLen[idx];
  if (valLen == 0) { fail(E_MISSING_ATTR, pos); return false; }
  return true;
}

// Optional attribute; returns true and sets valOff/valLen when present,
// returns false (no error) when absent.
function optionalAttr(name: string): bool {
  let idx: i32 = findAttr(name);
  if (idx < 0) return false;
  valOff = attrValOff[idx];
  valLen = attrValLen[idx];
  return true;
}

// ---------------------------------------------------------------------------
// Text content parsing. Reads raw text until '<', decodes entities into the
// pool, and trims leading/trailing whitespace. Sets valOff/valLen.
// ---------------------------------------------------------------------------
function parseText(): bool {
  let outStart: i32 = poolPos;
  while (pos < inputLen) {
    let b: u8 = peek();
    if (b == 60) break; // '<'
    if (b == 38) { // '&'
      if (!decodeEntity()) return false;
    } else {
      if (!poolWriteByte(b)) { fail(E_BOUNDS, pos); return false; }
      pos++;
    }
  }
  // Trim leading/trailing whitespace from the decoded text.
  let s: i32 = outStart;
  let e: i32 = poolPos;
  while (s < e && isWS(load<u8>(POOL_PTR + s))) s++;
  while (e > s && isWS(load<u8>(POOL_PTR + e - 1))) e--;
  valOff = s;
  valLen = e - s;
  return true;
}

// ---------------------------------------------------------------------------
// Integer parsing that allows a leading '-' (for revision_limit, where the
// Python does int(rev) with no sign check). Empty or non-digit -> E_BAD_INT.
// Checked arithmetic: a magnitude above the i32 range fails E_INT_OVERFLOW
// instead of wrapping silently (AssemblyScript i32 arithmetic wraps).
function parseIntAllowNeg(off: i32, len: i32): i32 {
  if (len == 0) { fail(E_BAD_INT, pos); return 0; }
  let i: i32 = 0;
  let neg: bool = false;
  if (load<u8>(POOL_PTR + off) == 45) { neg = true; i = 1; if (len == 1) { fail(E_BAD_INT, pos); return 0; } }
  // Magnitude limit: 2147483648 for negatives (-2147483648 is valid i32),
  // 2147483647 for non-negatives.
  let limit: i64 = neg ? 2147483648 : 2147483647;
  let v: i64 = 0;
  while (i < len) {
    let b: u8 = load<u8>(POOL_PTR + off + i);
    if (!isDigit(b)) { fail(E_BAD_INT, pos); return 0; }
    let d: i64 = b - 48;
    if (v > (limit - d) / 10) { fail(E_INT_OVERFLOW, pos); return 0; }
    v = v * 10 + d;
    i++;
  }
  return i32(neg ? -v : v);
}

// Integer parsing from a pool slice (already trimmed). Mirrors _parse_int:
// optional leading '-', then digits. Empty -> E_BAD_INT, non-digit ->
// E_BAD_INT, negative -> E_NEG_INT. Checked arithmetic: a magnitude above
// the i32 range fails E_INT_OVERFLOW instead of wrapping silently.
// ---------------------------------------------------------------------------
function parseIntSlice(off: i32, len: i32): i32 {
  // Returns the value, or -1 and sets errCode on failure. Uses intOut.
  if (len == 0) { fail(E_BAD_INT, pos); return -1; }
  let i: i32 = 0;
  let neg: bool = false;
  if (load<u8>(POOL_PTR + off) == 45) { neg = true; i = 1; if (len == 1) { fail(E_BAD_INT, pos); return -1; } }
  // Magnitude limit: 2147483648 for negatives (so -2147483648 reports
  // E_NEG_INT, matching Python), 2147483647 for non-negatives.
  let limit: i64 = neg ? 2147483648 : 2147483647;
  let v: i64 = 0;
  while (i < len) {
    let b: u8 = load<u8>(POOL_PTR + off + i);
    if (!isDigit(b)) { fail(E_BAD_INT, pos); return -1; }
    let d: i64 = b - 48;
    if (v > (limit - d) / 10) { fail(E_INT_OVERFLOW, pos); return -1; }
    v = v * 10 + d;
    i++;
  }
  if (neg) {
    if (v == 0) return 0;
    fail(E_NEG_INT, pos);
    return -1;
  }
  return i32(v);
}

// ---------------------------------------------------------------------------
// Element parsing. Recursive descent over the MXML grammar.
// ---------------------------------------------------------------------------

// Skip an XML comment <!-- ... -->. pos is at '<'. Returns false on error.
function skipComment(): bool {
  // Expect "<!--"
  if (pos + 3 >= inputLen) { fail(E_XML, pos); return false; }
  if (load<u8>(INPUT_PTR + pos + 1) != 33 || load<u8>(INPUT_PTR + pos + 2) != 45 || load<u8>(INPUT_PTR + pos + 3) != 45) {
    fail(E_XML, pos);
    return false;
  }
  pos += 4;
  while (pos + 2 < inputLen) {
    if (load<u8>(INPUT_PTR + pos) == 45 && load<u8>(INPUT_PTR + pos + 1) == 45 && load<u8>(INPUT_PTR + pos + 2) == 62) {
      pos += 3;
      return true;
    }
    pos++;
  }
  fail(E_XML, pos);
  return false;
}

// Expect a closing tag </name>. pos is at '<'. The expected name is given
// as a string. Returns false on mismatch/error.
function expectClose(name: string): bool {
  let start: i32 = pos;
  if (pos + 1 >= inputLen || peek() != 60 || peekAt(pos + 1) != 47) { fail(E_XML, pos); return false; }
  pos += 2;
  if (!parseName()) return false;
  if (!sliceEqStr(nameOff, nameLen, name)) { fail(E_XML, start); return false; }
  skipWS();
  if (pos >= inputLen || peek() != 62) { fail(E_XML, pos); return false; }
  pos++;
  return true;
}

// Peek the next element's tag name without consuming. Returns true and sets
// nameOff/nameLen when the next non-whitespace content is an open tag.
// Returns false when it is a closing tag, text, or EOF (caller decides).
// Sets isClose when it is a closing tag.
let peekIsClose: bool = false;
let peekIsComment: bool = false;

function peekTag(): bool {
  skipWS();
  peekIsClose = false;
  peekIsComment = false;
  if (pos >= inputLen || peek() != 60) return false;
  if (pos + 1 < inputLen && peekAt(pos + 1) == 47) { peekIsClose = true; return false; }
  if (pos + 1 < inputLen && peekAt(pos + 1) == 33) { peekIsComment = true; return false; }
  // Save pos, parse the name, restore pos.
  let save: i32 = pos;
  pos++; // skip '<'
  if (!parseName()) { pos = save; return false; }
  pos = save;
  return true;
}

// Open an element: consume '<name' and its attributes. On return, the
// parser is positioned at '>' or '/>'. Sets tagOff/tagLen to the tag name.
// Returns 0 on error, 1 when the tag ends with '>', 2 when self-closing '/>'.
let tagOff: i32 = 0;
let tagLen: i32 = 0;

function openElement(): i32 {
  let start: i32 = pos;
  if (pos >= inputLen || peek() != 60) { fail(E_XML, pos); return 0; }
  pos++;
  if (pos < inputLen && peek() == 47) { fail(E_XML, start); return 0; } // unexpected close
  if (pos < inputLen && peek() == 33) { fail(E_XML, start); return 0; } // comment/decl here
  if (pos < inputLen && peek() == 63) { fail(E_XML, start); return 0; } // processing instruction
  if (!parseName()) return 0;
  tagOff = nameOff;
  tagLen = nameLen;
  if (!parseAttributes()) return 0;
  if (pos >= inputLen) { fail(E_XML, pos); return 0; }
  if (peek() == 47) {
    pos++;
    if (pos >= inputLen || peek() != 62) { fail(E_XML, pos); return 0; }
    pos++;
    return 2; // self-closing
  }
  if (peek() == 62) {
    pos++;
    return 1; // open tag
  }
  fail(E_XML, pos);
  return 0;
}

// Skip element content we do not model (used for unknown tags -> error).
// This function is not used for valid MXML; unknown tags fail with
// E_UNKNOWN_TAG in the callers.

// ---------------------------------------------------------------------------
// Grammar: <mxml version="..."> <runtime id="..."> ...
// ---------------------------------------------------------------------------

function parseLimits(): bool {
  // Caller has consumed <limits>. Parse its integer children until </limits>.
  let seenWorkers: bool = false;
  let seenRevisions: bool = false;
  let seenTimeout: bool = false;
  let seenMaxTasks: bool = false;
  let seenMaxToolCalls: bool = false;
  let lim: Limits = doc.runtime.limits;
  while (true) {
    skipWS();
    if (pos >= inputLen) { fail(E_XML, pos); return false; }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
      // Closing tag.
      if (!expectClose("limits")) return false;
      break;
    }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
      if (!skipComment()) return false;
      continue;
    }
    let kind: i32 = openElement();
    if (kind == 0) return false;
    if (kind == 2) { fail(E_XML, pos); return false; } // limit fields are not self-closing
    let field: string = "";
    if (sliceEqStr(tagOff, tagLen, "max_workers")) { field = "max_workers"; if (seenWorkers) { fail(E_XML, pos); return false; } seenWorkers = true; }
    else if (sliceEqStr(tagOff, tagLen, "max_revisions")) { field = "max_revisions"; if (seenRevisions) { fail(E_XML, pos); return false; } seenRevisions = true; }
    else if (sliceEqStr(tagOff, tagLen, "timeout_seconds")) { field = "timeout_seconds"; if (seenTimeout) { fail(E_XML, pos); return false; } seenTimeout = true; }
    else if (sliceEqStr(tagOff, tagLen, "max_tasks")) { field = "max_tasks"; if (seenMaxTasks) { fail(E_XML, pos); return false; } seenMaxTasks = true; }
    else if (sliceEqStr(tagOff, tagLen, "max_tool_calls")) { field = "max_tool_calls"; if (seenMaxToolCalls) { fail(E_XML, pos); return false; } seenMaxToolCalls = true; }
    else { fail(E_UNKNOWN_TAG, pos); return false; }
    if (!parseText()) return false;
    let v: i32 = parseIntSlice(valOff, valLen);
    if (errCode != E_OK) return false;
    if (field == "max_workers") lim.maxWorkers = v;
    else if (field == "max_revisions") lim.maxRevisions = v;
    else if (field == "timeout_seconds") lim.timeoutSeconds = v;
    else if (field == "max_tasks") lim.maxTasks = v;
    else lim.maxToolCalls = v;
    if (!expectClose(field)) return false;
  }
  if (!seenWorkers) { fail(E_MISSING_CHILD, pos); return false; }
  if (!seenRevisions) { fail(E_MISSING_CHILD, pos); return false; }
  if (!seenTimeout) { fail(E_MISSING_CHILD, pos); return false; }
  return true;
}

function parseConstitution(): bool {
  // Caller has consumed <constitution>. Collect axiom refs until </constitution>.
  let rt: RuntimeConfig = doc.runtime;
  while (true) {
    skipWS();
    if (pos >= inputLen) { fail(E_XML, pos); return false; }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
      if (!expectClose("constitution")) return false;
      break;
    }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
      if (!skipComment()) return false;
      continue;
    }
    let kind: i32 = openElement();
    if (kind == 0) return false;
    if (!sliceEqStr(tagOff, tagLen, "axiom")) { fail(E_UNKNOWN_TAG, pos); return false; }
    // ref is optional in the Python (missing/empty refs are skipped).
    let hasRef: bool = optionalAttr("ref");
    let refOff: i32 = valOff;
    let refLen: i32 = valLen;
    if (kind == 1) {
      // Non-self-closing axiom: expect immediate close (no content model).
      if (!expectClose("axiom")) return false;
    }
    if (!hasRef || refLen == 0) continue; // skip, mirroring the Python filter
    if (rt.axiomCount >= MAX_AXIOMS) { fail(E_BOUNDS, pos); return false; }
    rt.axiomOff[rt.axiomCount] = refOff;
    rt.axiomLen[rt.axiomCount] = refLen;
    rt.axiomCount++;
  }
  return true;
}

function parseCommands(): bool {
  let rt: RuntimeConfig = doc.runtime;
  while (true) {
    skipWS();
    if (pos >= inputLen) { fail(E_XML, pos); return false; }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
      if (!expectClose("commands")) return false;
      break;
    }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
      if (!skipComment()) return false;
      continue;
    }
    let kind: i32 = openElement();
    if (kind == 0) return false;
    if (!sliceEqStr(tagOff, tagLen, "command")) { fail(E_UNKNOWN_TAG, pos); return false; }
    if (!requireAttr("id")) return false;
    let idOff: i32 = valOff;
    let idLen: i32 = valLen;
    // Duplicate id check.
    for (let i: i32 = 0; i < rt.commandCount; i++) {
      let c: CommandDecl = rt.commands[i];
      if (sliceEq(c.idOff, c.idLen, idOff, idLen)) { fail(E_DUP_CMD_ID, pos); return false; }
    }
    if (!requireAttr("type")) return false;
    let typeOff: i32 = valOff;
    let typeLen: i32 = valLen;
    let isoOff: i32 = 0;
    let isoLen: i32 = 0;
    if (optionalAttr("isolation")) {
      isoOff = valOff;
      isoLen = valLen;
      if (!sliceEqStr(isoOff, isoLen, "none") && !sliceEqStr(isoOff, isoLen, "process")) {
        fail(E_BAD_ISOLATION, pos);
        return false;
      }
    } else {
      // Default "none": point at a pooled copy.
      let dflt: i32 = poolAlloc(4);
      if (dflt < 0) { fail(E_BOUNDS, pos); return false; }
      store<u8>(POOL_PTR + dflt, 110); store<u8>(POOL_PTR + dflt + 1, 111);
      store<u8>(POOL_PTR + dflt + 2, 110); store<u8>(POOL_PTR + dflt + 3, 101);
      isoOff = dflt;
      isoLen = 4;
    }
    let verOff: i32 = 0;
    let verLen: i32 = 0;
    if (optionalAttr("version")) {
      verOff = valOff;
      verLen = valLen;
    } else {
      let dflt: i32 = poolAlloc(3);
      if (dflt < 0) { fail(E_BOUNDS, pos); return false; }
      store<u8>(POOL_PTR + dflt, 49); store<u8>(POOL_PTR + dflt + 1, 46); store<u8>(POOL_PTR + dflt + 2, 48);
      verOff = dflt;
      verLen = 3;
    }
    if (kind == 1) {
      if (!expectClose("command")) return false;
    }
    if (rt.commandCount >= MAX_COMMANDS) { fail(E_BOUNDS, pos); return false; }
    let c: CommandDecl = cmdPool[rt.commandCount];
    c.idOff = idOff; c.idLen = idLen;
    c.typeOff = typeOff; c.typeLen = typeLen;
    c.isolationOff = isoOff; c.isolationLen = isoLen;
    c.versionOff = verOff; c.versionLen = verLen;
    rt.commands[rt.commandCount] = c;
    rt.commandCount++;
  }
  if (rt.commandCount == 0) { fail(E_NO_COMMAND, pos); return false; }
  return true;
}

function parseTasks(): bool {
  let rt: RuntimeConfig = doc.runtime;
  while (true) {
    skipWS();
    if (pos >= inputLen) { fail(E_XML, pos); return false; }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
      if (!expectClose("tasks")) return false;
      break;
    }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
      if (!skipComment()) return false;
      continue;
    }
    let kind: i32 = openElement();
    if (kind == 0) return false;
    if (!sliceEqStr(tagOff, tagLen, "task")) { fail(E_UNKNOWN_TAG, pos); return false; }
    if (!requireAttr("id")) return false;
    let idOff: i32 = valOff;
    let idLen: i32 = valLen;
    for (let i: i32 = 0; i < rt.taskCount; i++) {
      let t: TaskDecl = rt.tasks[i];
      if (sliceEq(t.idOff, t.idLen, idOff, idLen)) { fail(E_DUP_TASK_ID, pos); return false; }
    }
    if (!requireAttr("command")) return false;
    let cmdOff: i32 = valOff;
    let cmdLen: i32 = valLen;
    // depends_on: comma-separated, trimmed, empty entries dropped.
    let depCount: i32 = 0;
    if (optionalAttr("depends_on")) {
      let rawOff: i32 = valOff;
      let rawLen: i32 = valLen;
      let i: i32 = 0;
      while (i < rawLen) {
        // Skip whitespace and commas.
        while (i < rawLen && (load<u8>(POOL_PTR + rawOff + i) == 32 || load<u8>(POOL_PTR + rawOff + i) == 9 || load<u8>(POOL_PTR + rawOff + i) == 10 || load<u8>(POOL_PTR + rawOff + i) == 13 || load<u8>(POOL_PTR + rawOff + i) == 44)) i++;
        if (i >= rawLen) break;
        let s: i32 = i;
        while (i < rawLen && load<u8>(POOL_PTR + rawOff + i) != 44) i++;
        let e: i32 = i;
        while (e > s && isWS(load<u8>(POOL_PTR + rawOff + e - 1))) e--;
        if (e > s) {
          if (depCount >= MAX_DEPS) { fail(E_BOUNDS, pos); return false; }
          depOffTmp[depCount] = rawOff + s;
          depLenTmp[depCount] = e - s;
          depCount++;
        }
      }
    }
    let revLimit: i32 = 0;
    let hasRevLimit: bool = false;
    if (optionalAttr("revision_limit")) {
      // Python does int(rev) with no sign check: negatives are stored.
      // On failure the code is E_BAD_REVISION (not the generic E_BAD_INT).
      errCode = E_OK;
      let v: i32 = parseIntAllowNeg(valOff, valLen);
      if (errCode != E_OK) { errCode = E_BAD_REVISION; errOff = pos; return false; }
      revLimit = v;
      hasRevLimit = true;
    }
    // Task body: <input> children and direct key/value children.
    let t: TaskDecl = taskPool[rt.taskCount];
    t.idOff = idOff; t.idLen = idLen;
    t.commandOff = cmdOff; t.commandLen = cmdLen;
    t.revisionLimit = revLimit;
    t.hasRevisionLimit = hasRevLimit;
    t.depCount = 0;
    t.inputCount = 0;
    for (let i: i32 = 0; i < depCount; i++) {
      t.depOff[i] = depOffTmp[i];
      t.depLen[i] = depLenTmp[i];
    }
    t.depCount = depCount;
    if (kind == 2) {
      // Self-closing task: no body.
      if (rt.taskCount >= MAX_TASKS) { fail(E_BOUNDS, pos); return false; }
      rt.tasks[rt.taskCount] = t;
      rt.taskCount++;
      continue;
    }
    // Body: children until </task>.
    while (true) {
      skipWS();
      if (pos >= inputLen) { fail(E_XML, pos); return false; }
      if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
        if (!expectClose("task")) return false;
        break;
      }
      if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
        if (!skipComment()) return false;
        continue;
      }
      let ck: i32 = openElement();
      if (ck == 0) return false;
      if (!sliceEqStr(tagOff, tagLen, "input") && !sliceEqStr(tagOff, tagLen, "depends_on")) {
        // Direct key/value child: input[tag] = text.
        let keyOff: i32 = tagOff;
        let keyLen: i32 = tagLen;
        if (ck == 2) {
          // Self-closing direct child: empty value.
          if (!addInput(t, keyOff, keyLen, keyOff, 0)) return false;
          continue;
        }
        if (!parseText()) return false;
        let vOff: i32 = valOff;
        let vLen: i32 = valLen;
        if (!expectCloseBySlice(keyOff, keyLen)) return false;
        if (!addInput(t, keyOff, keyLen, vOff, vLen)) return false;
        continue;
      }
      if (sliceEqStr(tagOff, tagLen, "depends_on")) {
        // Child <depends_on> is ignored (depends come from the attribute).
        if (ck == 1) {
          if (!parseText()) return false;
          if (!expectClose("depends_on")) return false;
        }
        continue;
      }
      // <input>: each grandchild is a key/value pair.
      if (ck == 2) continue; // empty <input/>
      while (true) {
        skipWS();
        if (pos >= inputLen) { fail(E_XML, pos); return false; }
        if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
          if (!expectClose("input")) return false;
          break;
        }
        if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
          if (!skipComment()) return false;
          continue;
        }
        let gk: i32 = openElement();
        if (gk == 0) return false;
        let gKeyOff: i32 = tagOff;
        let gKeyLen: i32 = tagLen;
        if (gk == 2) {
          if (!addInput(t, gKeyOff, gKeyLen, gKeyOff, 0)) return false;
          continue;
        }
        if (!parseText()) return false;
        let gValOff: i32 = valOff;
        let gValLen: i32 = valLen;
        if (!expectCloseBySlice(gKeyOff, gKeyLen)) return false;
        if (!addInput(t, gKeyOff, gKeyLen, gValOff, gValLen)) return false;
      }
    }
    if (rt.taskCount >= MAX_TASKS) { fail(E_BOUNDS, pos); return false; }
    rt.tasks[rt.taskCount] = t;
    rt.taskCount++;
  }
  if (rt.taskCount == 0) { fail(E_NO_TASK, pos); return false; }
  return true;
}

// Add an input key/value pair to a task. Later entries overwrite earlier
// ones with the same key (mirrors the Python dict assignment).
function addInput(t: TaskDecl, kOff: i32, kLen: i32, vOff: i32, vLen: i32): bool {
  for (let i: i32 = 0; i < t.inputCount; i++) {
    if (sliceEq(t.inputKeyOff[i], t.inputKeyLen[i], kOff, kLen)) {
      t.inputValOff[i] = vOff;
      t.inputValLen[i] = vLen;
      return true;
    }
  }
  if (t.inputCount >= MAX_INPUTS) { fail(E_BOUNDS, pos); return false; }
  t.inputKeyOff[t.inputCount] = kOff;
  t.inputKeyLen[t.inputCount] = kLen;
  t.inputValOff[t.inputCount] = vOff;
  t.inputValLen[t.inputCount] = vLen;
  t.inputCount++;
  return true;
}

// Expect a closing tag whose name is a pool slice (not a literal).
function expectCloseBySlice(off: i32, len: i32): bool {
  let start: i32 = pos;
  if (pos + 1 >= inputLen || peek() != 60 || peekAt(pos + 1) != 47) { fail(E_XML, pos); return false; }
  pos += 2;
  if (!parseName()) return false;
  if (!sliceEq(nameOff, nameLen, off, len)) { fail(E_XML, start); return false; }
  skipWS();
  if (pos >= inputLen || peek() != 62) { fail(E_XML, pos); return false; }
  pos++;
  return true;
}

function parseRuntime(): bool {
  // Caller has consumed <runtime ...>. Parse children until </runtime>.
  let rt: RuntimeConfig = doc.runtime;
  let seenLimits: bool = false;
  let seenConstitution: bool = false;
  let seenCommands: bool = false;
  let seenTasks: bool = false;
  while (true) {
    skipWS();
    if (pos >= inputLen) { fail(E_XML, pos); return false; }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 47) {
      if (!expectClose("runtime")) return false;
      break;
    }
    if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
      if (!skipComment()) return false;
      continue;
    }
    let kind: i32 = openElement();
    if (kind == 0) return false;
    if (sliceEqStr(tagOff, tagLen, "limits")) {
      if (seenLimits) { fail(E_XML, pos); return false; }
      seenLimits = true;
      if (kind == 2) { fail(E_MISSING_CHILD, pos); return false; }
      if (!parseLimits()) return false;
    } else if (sliceEqStr(tagOff, tagLen, "constitution")) {
      if (seenConstitution) { fail(E_XML, pos); return false; }
      seenConstitution = true;
      if (kind == 2) continue; // empty <constitution/>
      if (!parseConstitution()) return false;
    } else if (sliceEqStr(tagOff, tagLen, "commands")) {
      if (seenCommands) { fail(E_XML, pos); return false; }
      seenCommands = true;
      if (kind == 2) { fail(E_NO_COMMAND, pos); return false; }
      if (!parseCommands()) return false;
    } else if (sliceEqStr(tagOff, tagLen, "tasks")) {
      if (seenTasks) { fail(E_XML, pos); return false; }
      seenTasks = true;
      if (kind == 2) { fail(E_NO_TASK, pos); return false; }
      if (!parseTasks()) return false;
    } else {
      fail(E_UNKNOWN_TAG, pos);
      return false;
    }
  }
  if (!seenLimits) { fail(E_MISSING_CHILD, pos); return false; }
  if (!seenCommands) { fail(E_MISSING_CHILD, pos); return false; }
  if (!seenTasks) { fail(E_MISSING_CHILD, pos); return false; }
  return true;
}

// ---------------------------------------------------------------------------
// Top-level entry: parse the input bytes at INPUT_PTR of length len.
// Returns an error code (E_OK = 0 on success). On success the document is
// in the global `doc` and the result struct at RESULT_PTR is filled.
// ---------------------------------------------------------------------------
export function parseMXML(len: i32): i32 {
  // Reset state. The document is reused (reset in place), never reallocated.
  pos = 0;
  inputLen = len;
  errCode = E_OK;
  errOff = 0;
  poolPos = 0;
  resetDoc();
  if (len < 0 || len > MAX_INPUT_LEN) {
    errCode = E_BOUNDS;
    errOff = 0;
    writeResult();
    return errCode;
  }
  skipWS();
  // Optional XML declaration <?xml ...?> is rejected: MXML has no prolog.
  if (pos + 1 < inputLen && peek() == 60 && peekAt(pos + 1) == 63) {
    fail(E_XML, pos);
    writeResult();
    return errCode;
  }
  let kind: i32 = openElement();
  if (kind == 0) { writeResult(); return errCode; }
  if (!sliceEqStr(tagOff, tagLen, "mxml")) { fail(E_WRONG_ROOT, pos); writeResult(); return errCode; }
  // The version attribute has its own error code (not the generic E_MISSING_ATTR).
  let vIdx: i32 = findAttr("version");
  if (vIdx < 0 || attrValLen[vIdx] == 0) { fail(E_MISSING_VERSION, pos); writeResult(); return errCode; }
  doc.versionOff = attrValOff[vIdx];
  doc.versionLen = attrValLen[vIdx];
  if (kind == 2) { fail(E_MISSING_CHILD, pos); writeResult(); return errCode; }
  // <runtime> must be the (only) child of <mxml>.
  skipWS();
  if (pos >= inputLen) { fail(E_MISSING_CHILD, pos); writeResult(); return errCode; }
  if (peek() == 60 && pos + 1 < inputLen && peekAt(pos + 1) == 33) {
    if (!skipComment()) { writeResult(); return errCode; }
    skipWS();
  }
  let rk: i32 = openElement();
  if (rk == 0) { writeResult(); return errCode; }
  if (!sliceEqStr(tagOff, tagLen, "runtime")) { fail(E_MISSING_CHILD, pos); writeResult(); return errCode; }
  if (!requireAttr("id")) { writeResult(); return errCode; }
  doc.runtime.idOff = valOff;
  doc.runtime.idLen = valLen;
  if (rk == 2) { fail(E_MISSING_CHILD, pos); writeResult(); return errCode; }
  if (!parseRuntime()) { writeResult(); return errCode; }
  // Close </mxml> and require end of input (trailing whitespace only).
  skipWS();
  if (!expectClose("mxml")) { writeResult(); return errCode; }
  skipWS();
  if (pos < inputLen) { fail(E_XML, pos); writeResult(); return errCode; }
  // Compute raw_hash (SHA-256 hexdigest[:32]) over the original source.
  let hOff: i32 = sha256Hex32();
  if (hOff < 0) { fail(E_BOUNDS, pos); writeResult(); return errCode; }
  doc.hashOff = hOff;
  doc.hashLen = 32;
  writeResult();
  return E_OK;
}

function writeResult(): void {
  store<i32>(RESULT_PTR + RES_STATUS, errCode);
  store<i32>(RESULT_PTR + RES_OFFSET, errOff);
  store<i32>(RESULT_PTR + RES_CMD_COUNT, doc.runtime.commandCount);
  store<i32>(RESULT_PTR + RES_TASK_COUNT, doc.runtime.taskCount);
  store<i32>(RESULT_PTR + RES_AXIOM_COUNT, doc.runtime.axiomCount);
}

// ---------------------------------------------------------------------------
// Accessors for the host/test harness (read fields out of the document).
// ---------------------------------------------------------------------------
export function getErrorCode(): i32 { return errCode; }
export function getErrorOffset(): i32 { return errOff; }
export function getDoc(): MXMLDocument { return doc; }
export function getVersionOff(): i32 { return doc.versionOff; }
export function getVersionLen(): i32 { return doc.versionLen; }
export function getRuntimeIdOff(): i32 { return doc.runtime.idOff; }
export function getRuntimeIdLen(): i32 { return doc.runtime.idLen; }
export function getHashOff(): i32 { return doc.hashOff; }
export function getHashLen(): i32 { return doc.hashLen; }
export function getMaxWorkers(): i32 { return doc.runtime.limits.maxWorkers; }
export function getMaxRevisions(): i32 { return doc.runtime.limits.maxRevisions; }
export function getTimeoutSeconds(): i32 { return doc.runtime.limits.timeoutSeconds; }
export function getMaxTasks(): i32 { return doc.runtime.limits.maxTasks; }
export function getMaxToolCalls(): i32 { return doc.runtime.limits.maxToolCalls; }
export function getCommandCount(): i32 { return doc.runtime.commandCount; }
export function getTaskCount(): i32 { return doc.runtime.taskCount; }
export function getAxiomCount(): i32 { return doc.runtime.axiomCount; }
export function getCommandIdOff(i: i32): i32 { return doc.runtime.commands[i].idOff; }
export function getCommandIdLen(i: i32): i32 { return doc.runtime.commands[i].idLen; }
export function getCommandTypeOff(i: i32): i32 { return doc.runtime.commands[i].typeOff; }
export function getCommandTypeLen(i: i32): i32 { return doc.runtime.commands[i].typeLen; }
export function getCommandIsoOff(i: i32): i32 { return doc.runtime.commands[i].isolationOff; }
export function getCommandIsoLen(i: i32): i32 { return doc.runtime.commands[i].isolationLen; }
export function getCommandVerOff(i: i32): i32 { return doc.runtime.commands[i].versionOff; }
export function getCommandVerLen(i: i32): i32 { return doc.runtime.commands[i].versionLen; }
export function getTaskIdOff(i: i32): i32 { return doc.runtime.tasks[i].idOff; }
export function getTaskIdLen(i: i32): i32 { return doc.runtime.tasks[i].idLen; }
export function getTaskCmdOff(i: i32): i32 { return doc.runtime.tasks[i].commandOff; }
export function getTaskCmdLen(i: i32): i32 { return doc.runtime.tasks[i].commandLen; }
export function getTaskDepCount(i: i32): i32 { return doc.runtime.tasks[i].depCount; }
export function getTaskDepOff(i: i32, j: i32): i32 { return doc.runtime.tasks[i].depOff[j]; }
export function getTaskDepLen(i: i32, j: i32): i32 { return doc.runtime.tasks[i].depLen[j]; }
export function getTaskInputCount(i: i32): i32 { return doc.runtime.tasks[i].inputCount; }
export function getTaskInputKeyOff(i: i32, j: i32): i32 { return doc.runtime.tasks[i].inputKeyOff[j]; }
export function getTaskInputKeyLen(i: i32, j: i32): i32 { return doc.runtime.tasks[i].inputKeyLen[j]; }
export function getTaskInputValOff(i: i32, j: i32): i32 { return doc.runtime.tasks[i].inputValOff[j]; }
export function getTaskInputValLen(i: i32, j: i32): i32 { return doc.runtime.tasks[i].inputValLen[j]; }
export function getTaskRevLimit(i: i32): i32 { return doc.runtime.tasks[i].revisionLimit; }
export function getTaskHasRevLimit(i: i32): i32 { return doc.runtime.tasks[i].hasRevisionLimit ? 1 : 0; }
export function getAxiomOff(i: i32): i32 { return doc.runtime.axiomOff[i]; }
export function getAxiomLen(i: i32): i32 { return doc.runtime.axiomLen[i]; }

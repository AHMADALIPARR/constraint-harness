// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Constraint intermediate representation (IR).
// Lowers a validated MXMLDocument into a typed instruction stream that the
// deterministic VM executes. The IR is the ABI between the compiler
// (mxml/) and the VM (vm/): a self-contained blob (header + instructions +
// string pool) with no dependency on the document's own string pool.
//
// IR blob layout (at IR_PTR):
//   Header (16 bytes):
//     +0  magic "MIR1" (0x4D495231)
//     +4  version (u32 = 1)
//     +8  instrCount (u32)
//     +12 stringPoolLen (u32)
//   Instruction stream: instrCount * 24 bytes, starting at +16.
//     Each instruction (24 bytes):
//       +0  opcode (u8)
//       +1  flags (u8, reserved, 0)
//       +2  reserved (u8)
//       +3  reserved (u8)
//       +4  A (i32)
//       +8  B (i32)
//       +12 C (i32)
//       +16 D (i32)
//       +20 E (i32)
//   String pool: stringPoolLen bytes, starting at +16 + instrCount*24.
//     Referenced by (poolOffset, poolLen) relative to the pool start.
//
// Opcodes:
//   ADMIT=1    A=taskIdx. Authorize a validated task.
//   REJECT=2   A=taskIdx, B=errorCode. Reject an invalid task.
//   ASSERT=3   A=axiomPoolOff, B=axiomPoolLen. Evaluate a predicate.
//   DEPEND=4   A=taskIdx, B=depTaskIdx. Declare a prerequisite.
//   BIND=5     A=taskIdx, B=keyOff, C=keyLen, D=valOff, E=valLen.
//   RESERVE=6  A=taskIdx, B=workers, C=toolCalls. Reserve budget.
//   RELEASE=7  A=taskIdx. Release budget.
//   DISPATCH=8 A=taskIdx, B=commandIdx. Invoke an authorized handler.
//   VERIFY=9   A=taskIdx. Validate a result.
//   SEAL=10    A=hashPoolOff, B=hashLen. Record artifact integrity.
//   HALT=11    Terminate the computation.

import {
  E_OK, E_IR, E_BOUNDS,
  IR_PTR, IR_MAX_SIZE, POOL_PTR,
  MXMLDocument
} from "./schema";

export const IR_MAGIC: i32 = 0x4D495231;
export const IR_VERSION: i32 = 1;
export const IR_HEADER_SIZE: i32 = 16;
export const INSTR_SIZE: i32 = 24;

export const OP_ADMIT: i32 = 1;
export const OP_REJECT: i32 = 2;
export const OP_ASSERT: i32 = 3;
export const OP_DEPEND: i32 = 4;
export const OP_BIND: i32 = 5;
export const OP_RESERVE: i32 = 6;
export const OP_RELEASE: i32 = 7;
export const OP_DISPATCH: i32 = 8;
export const OP_VERIFY: i32 = 9;
export const OP_SEAL: i32 = 10;
export const OP_HALT: i32 = 11;

// IR header field offsets (relative to IR_PTR).
export const IR_H_MAGIC: i32 = 0;
export const IR_H_VERSION: i32 = 4;
export const IR_H_COUNT: i32 = 8;
export const IR_H_POOL_LEN: i32 = 12;

// Instruction field offsets (relative to an instruction start).
export const I_OP: i32 = 0;
export const I_A: i32 = 4;
export const I_B: i32 = 8;
export const I_C: i32 = 12;
export const I_D: i32 = 16;
export const I_E: i32 = 20;

// Emitter state (module-level, reset on each emitIR call).
let irInstrCount: i32 = 0;
let irPoolLen: i32 = 0;
let irLen: i32 = 0;
let irErr: i32 = E_OK;
// Pool start is fixed by a counting pass before emission, because the pool
// sits after the instruction stream and its position depends on the final
// instruction count. Instructions store pool-relative offsets, which are
// stable; the pool bytes are written at irPoolStart + relative offset.
let irPoolStart: i32 = 0;

function irFail(code: i32): void {
  if (irErr == E_OK) irErr = code;
}

// Current write position for the next instruction.
function instrPos(): i32 {
  return IR_PTR + IR_HEADER_SIZE + irInstrCount * INSTR_SIZE;
}

// Copy a document-pool slice (off,len) into the IR string pool at
// irPoolStart + irPoolLen. Returns the pool-relative offset, or -1.
function poolCopy(off: i32, len: i32): i32 {
  let start: i32 = irPoolStart + irPoolLen;
  if (start + len > IR_PTR + IR_MAX_SIZE) { irFail(E_IR); return -1; }
  for (let i: i32 = 0; i < len; i++) {
    store<u8>(start + i, load<u8>(POOL_PTR + off + i));
  }
  let rel: i32 = irPoolLen;
  irPoolLen += len;
  return rel;
}

// Emit one instruction. Returns false on overflow.
function emit(op: i32, a: i32, b: i32, c: i32, d: i32, e: i32): bool {
  let p: i32 = instrPos();
  if (p + INSTR_SIZE > IR_PTR + IR_MAX_SIZE) { irFail(E_IR); return false; }
  store<u8>(p + I_OP, op);
  store<u8>(p + 1, 0);
  store<u8>(p + 2, 0);
  store<u8>(p + 3, 0);
  store<i32>(p + I_A, a);
  store<i32>(p + I_B, b);
  store<i32>(p + I_C, c);
  store<i32>(p + I_D, d);
  store<i32>(p + I_E, e);
  irInstrCount++;
  return true;
}

function findCommandIndex(doc: MXMLDocument, idOff: i32, idLen: i32): i32 {
  for (let i: i32 = 0; i < doc.runtime.commandCount; i++) {
    let c = doc.runtime.commands[i];
    if (c.idLen != idLen) continue;
    let eq: bool = true;
    for (let j: i32 = 0; j < idLen; j++) {
      if (load<u8>(POOL_PTR + c.idOff + j) != load<u8>(POOL_PTR + idOff + j)) { eq = false; break; }
    }
    if (eq) return i;
  }
  return -1;
}

function findTaskIndex(doc: MXMLDocument, idOff: i32, idLen: i32): i32 {
  for (let i: i32 = 0; i < doc.runtime.taskCount; i++) {
    let t = doc.runtime.tasks[i];
    if (t.idLen != idLen) continue;
    let eq: bool = true;
    for (let j: i32 = 0; j < idLen; j++) {
      if (load<u8>(POOL_PTR + t.idOff + j) != load<u8>(POOL_PTR + idOff + j)) { eq = false; break; }
    }
    if (eq) return i;
  }
  return -1;
}

// Lower a validated document into the IR blob at IR_PTR.
// Returns the blob byte length, or -1 on error (E_IR). The document must
// already be validated; emitIR assumes every command and dependency
// resolves (a missing reference is an IR error, not a silent skip).
// Two passes: first count instructions and pool bytes so the pool start is
// fixed before any byte is written; then emit.
export function emitIR(doc: MXMLDocument): i32 {
  irInstrCount = 0;
  irPoolLen = 0;
  irLen = 0;
  irErr = E_OK;
  let rt = doc.runtime;

  // Counting pass: SEAL(1) + ASSERTs + per-task groups + HALT(1).
  // Per task: DEPENDs + BINDs + RESERVE + ADMIT + DISPATCH + VERIFY + RELEASE.
  let totalInstr: i32 = 1 + rt.axiomCount + 1;
  let totalPool: i32 = doc.hashLen;
  for (let i: i32 = 0; i < rt.axiomCount; i++) totalPool += rt.axiomLen[i];
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    let t = rt.tasks[i];
    totalInstr += t.depCount + t.inputCount + 5;
    for (let k: i32 = 0; k < t.inputCount; k++) {
      totalPool += t.inputKeyLen[k] + t.inputValLen[k];
    }
  }
  irPoolStart = IR_PTR + IR_HEADER_SIZE + totalInstr * INSTR_SIZE;
  if (irPoolStart + totalPool > IR_PTR + IR_MAX_SIZE) { irFail(E_IR); return -1; }

  // Header placeholder (count and pool length filled in at the end).
  store<i32>(IR_PTR + IR_H_MAGIC, IR_MAGIC);
  store<i32>(IR_PTR + IR_H_VERSION, IR_VERSION);
  store<i32>(IR_PTR + IR_H_COUNT, 0);
  store<i32>(IR_PTR + IR_H_POOL_LEN, 0);

  // SEAL: record the document hash first.
  let hashRel: i32 = poolCopy(doc.hashOff, doc.hashLen);
  if (hashRel < 0) return -1;
  if (!emit(OP_SEAL, hashRel, doc.hashLen, 0, 0, 0)) return -1;

  // ASSERT: one per constitutional axiom.
  for (let i: i32 = 0; i < rt.axiomCount; i++) {
    let rel: i32 = poolCopy(rt.axiomOff[i], rt.axiomLen[i]);
    if (rel < 0) return -1;
    if (!emit(OP_ASSERT, rel, rt.axiomLen[i], 0, 0, 0)) return -1;
  }

  // Per-task group, in declaration order. The VM's scheduler reorders
  // execution topologically; the IR declares the graph, it does not
  // impose an execution order.
  for (let i: i32 = 0; i < rt.taskCount; i++) {
    let t = rt.tasks[i];
    // DEPEND: one per prerequisite.
    for (let d: i32 = 0; d < t.depCount; d++) {
      let depIdx: i32 = findTaskIndex(doc, t.depOff[d], t.depLen[d]);
      if (depIdx < 0) { irFail(E_IR); return -1; }
      if (!emit(OP_DEPEND, i, depIdx, 0, 0, 0)) return -1;
    }
    // BIND: one per input entry.
    for (let k: i32 = 0; k < t.inputCount; k++) {
      let kRel: i32 = poolCopy(t.inputKeyOff[k], t.inputKeyLen[k]);
      if (kRel < 0) return -1;
      let vRel: i32 = poolCopy(t.inputValOff[k], t.inputValLen[k]);
      if (vRel < 0) return -1;
      if (!emit(OP_BIND, i, kRel, t.inputKeyLen[k], vRel, t.inputValLen[k])) return -1;
    }
    // RESERVE: one worker slot and one tool call per task.
    if (!emit(OP_RESERVE, i, 1, 1, 0, 0)) return -1;
    // ADMIT: authorize the task.
    if (!emit(OP_ADMIT, i, 0, 0, 0, 0)) return -1;
    // DISPATCH: invoke the authorized handler.
    let cmdIdx: i32 = findCommandIndex(doc, t.commandOff, t.commandLen);
    if (cmdIdx < 0) { irFail(E_IR); return -1; }
    if (!emit(OP_DISPATCH, i, cmdIdx, 0, 0, 0)) return -1;
    // VERIFY: validate the result.
    if (!emit(OP_VERIFY, i, 0, 0, 0, 0)) return -1;
    // RELEASE: free the budget.
    if (!emit(OP_RELEASE, i, 0, 0, 0, 0)) return -1;
  }

  // HALT: terminate the computation.
  if (!emit(OP_HALT, 0, 0, 0, 0, 0)) return -1;

  // Fill in the header counts.
  store<i32>(IR_PTR + IR_H_COUNT, irInstrCount);
  store<i32>(IR_PTR + IR_H_POOL_LEN, irPoolLen);
  irLen = IR_HEADER_SIZE + irInstrCount * INSTR_SIZE + irPoolLen;
  return irLen;
}

export function getIRLen(): i32 { return irLen; }
export function getIRError(): i32 { return irErr; }

// Validate an IR blob (at blobPtr, blobLen) before the VM executes it.
// Returns E_OK or E_IR. Checks magic, version, counts, bounds, and that
// every instruction opcode is known and every pool reference is in range.
export function validateIR(blobPtr: i32, blobLen: i32): i32 {
  if (blobLen < IR_HEADER_SIZE) return E_IR;
  if (load<i32>(blobPtr + IR_H_MAGIC) != IR_MAGIC) return E_IR;
  if (load<i32>(blobPtr + IR_H_VERSION) != IR_VERSION) return E_IR;
  let count: i32 = load<i32>(blobPtr + IR_H_COUNT);
  let poolLen: i32 = load<i32>(blobPtr + IR_H_POOL_LEN);
  if (count < 0 || poolLen < 0) return E_IR;
  if (blobLen != IR_HEADER_SIZE + count * INSTR_SIZE + poolLen) return E_IR;
  let poolStart: i32 = IR_HEADER_SIZE + count * INSTR_SIZE;
  for (let i: i32 = 0; i < count; i++) {
    let p: i32 = blobPtr + IR_HEADER_SIZE + i * INSTR_SIZE;
    let op: i32 = load<u8>(p + I_OP);
    if (op < OP_ADMIT || op > OP_HALT) return E_IR;
    // Pool references must be in range.
    if (op == OP_ASSERT || op == OP_SEAL) {
      let off: i32 = load<i32>(p + I_A);
      let len: i32 = load<i32>(p + I_B);
      if (off < 0 || len < 0 || off + len > poolLen) return E_IR;
    } else if (op == OP_BIND) {
      let kOff: i32 = load<i32>(p + I_B);
      let kLen: i32 = load<i32>(p + I_C);
      let vOff: i32 = load<i32>(p + I_D);
      let vLen: i32 = load<i32>(p + I_E);
      if (kOff < 0 || kLen < 0 || kOff + kLen > poolLen) return E_IR;
      if (vOff < 0 || vLen < 0 || vOff + vLen > poolLen) return E_IR;
    }
  }
  return E_OK;
}

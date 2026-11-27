// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Instruction definitions for the constraint VM. The instruction format
// is the IR ABI defined in ../mxml/ir.as: a 24-byte instruction
// (opcode u8, flags u8, reserved u16, A/B/C/D/E i32). This module owns
// the VM-side opcode constants and the decode/validate entry point;
// the blob itself is validated by validateIR from ../mxml/ir.as.

import { validateIR } from "../mxml/ir";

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

export const INSTR_SIZE: i32 = 24;
export const IR_HEADER_SIZE: i32 = 16;
export const IR_H_MAGIC: i32 = 0;
export const IR_H_VERSION: i32 = 4;
export const IR_H_COUNT: i32 = 8;
export const IR_H_POOL_LEN: i32 = 12;

export const I_OP: i32 = 0;
export const I_A: i32 = 4;
export const I_B: i32 = 8;
export const I_C: i32 = 12;
export const I_D: i32 = 16;
export const I_E: i32 = 20;

// Validate an IR blob at (blobPtr, blobLen). Returns E_OK or E_IR.
export function validateBlob(blobPtr: i32, blobLen: i32): i32 {
  return validateIR(blobPtr, blobLen);
}

export function instrCount(blobPtr: i32): i32 {
  return load<i32>(blobPtr + IR_H_COUNT);
}

export function poolLen(blobPtr: i32): i32 {
  return load<i32>(blobPtr + IR_H_POOL_LEN);
}

// Absolute pointer to the string pool inside the blob.
export function poolStart(blobPtr: i32): i32 {
  return blobPtr + IR_HEADER_SIZE + instrCount(blobPtr) * INSTR_SIZE;
}

// Instruction field accessors (index is the instruction number).
export function instrPtr(blobPtr: i32, index: i32): i32 {
  return blobPtr + IR_HEADER_SIZE + index * INSTR_SIZE;
}

export function instrOp(blobPtr: i32, index: i32): i32 {
  return load<u8>(instrPtr(blobPtr, index) + I_OP);
}

export function instrA(blobPtr: i32, index: i32): i32 {
  return load<i32>(instrPtr(blobPtr, index) + I_A);
}

export function instrB(blobPtr: i32, index: i32): i32 {
  return load<i32>(instrPtr(blobPtr, index) + I_B);
}

export function instrC(blobPtr: i32, index: i32): i32 {
  return load<i32>(instrPtr(blobPtr, index) + I_C);
}

export function instrD(blobPtr: i32, index: i32): i32 {
  return load<i32>(instrPtr(blobPtr, index) + I_D);
}

export function instrE(blobPtr: i32, index: i32): i32 {
  return load<i32>(instrPtr(blobPtr, index) + I_E);
}

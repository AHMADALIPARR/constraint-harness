// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Append-only evidence ledger. Each entry is a hash-chained record:
//   entryHash = first 32 hex chars of SHA-256(prevHash || seq || tick
//   || opcode || taskIdx), stored as 32 ASCII bytes. The first entry's
//   prevHash is 32 zero bytes. The final entryHash commits to the whole
//   ledger: replaying the same IR reproduces the same final hash.
// Entry (80 bytes): +0 seq u32, +4 tick u32, +8 opcode u8,
// +12 taskIdx i32, +16 prevHash 32 bytes, +48 entryHash 32 bytes.
// The ledger lives in fixed linear memory (VM_LEDGER_PTR); it is never
// truncated, edited, or reordered.

import {
  VM_LEDGER_PTR, LEDGER_MAX_ENTRIES, LEDGER_ENTRY_SIZE,
  LED_SEQ, LED_TICK, LED_OP, LED_TASK, LED_PREV_HASH, LED_ENTRY_HASH,
  VM_DIGEST_PTR
} from "../vm/schema";
import { sha256Digest, digestToHex32 } from "./digest";

let ledgerCount: i32 = 0;

export function resetLedger(): void {
  ledgerCount = 0;
}

export function getEntryCount(): i32 {
  return ledgerCount;
}

export function getLedgerPtr(): i32 {
  return VM_LEDGER_PTR;
}

export function getLedgerLen(): i32 {
  return ledgerCount * LEDGER_ENTRY_SIZE;
}

export function getEntryPtr(i: i32): i32 {
  return VM_LEDGER_PTR + i * LEDGER_ENTRY_SIZE;
}

// Pointer to the last entry's entryHash (32 bytes), or 0 when empty.
export function getFinalHashPtr(): i32 {
  if (ledgerCount == 0) return 0;
  return getEntryPtr(ledgerCount - 1) + LED_ENTRY_HASH;
}

// Append one entry. Returns the entry index, or -1 when the ledger is full.
export function append(op: i32, taskIdx: i32, tick: i32): i32 {
  if (ledgerCount >= LEDGER_MAX_ENTRIES) return -1;
  let p: i32 = getEntryPtr(ledgerCount);
  store<i32>(p + LED_SEQ, ledgerCount);
  store<i32>(p + LED_TICK, tick);
  store<u8>(p + LED_OP, op);
  store<u8>(p + LED_OP + 1, 0);
  store<u8>(p + LED_OP + 2, 0);
  store<u8>(p + LED_OP + 3, 0);
  store<i32>(p + LED_TASK, taskIdx);
  // prevHash: previous entry's entryHash, or 32 zero bytes for entry 0.
  if (ledgerCount == 0) {
    for (let i: i32 = 0; i < 32; i++) store<u8>(p + LED_PREV_HASH + i, 0);
  } else {
    let prev: i32 = getEntryPtr(ledgerCount - 1) + LED_ENTRY_HASH;
    for (let i: i32 = 0; i < 32; i++) {
      store<u8>(p + LED_PREV_HASH + i, load<u8>(prev + i));
    }
  }
  // entryHash = first 32 hex chars of SHA-256(prevHash || seq || tick
  // || opcode || taskIdx). Assemble the 45-byte preimage in scratch.
  let pre: i32 = VM_DIGEST_PTR;
  for (let i: i32 = 0; i < 32; i++) {
    store<u8>(pre + i, load<u8>(p + LED_PREV_HASH + i));
  }
  store<i32>(pre + 32, ledgerCount);
  store<i32>(pre + 36, tick);
  store<u8>(pre + 40, op);
  store<i32>(pre + 41, taskIdx);
  sha256Digest(pre, 45, VM_DIGEST_PTR + 64);
  digestToHex32(VM_DIGEST_PTR + 64, p + LED_ENTRY_HASH);
  let idx: i32 = ledgerCount;
  ledgerCount++;
  return idx;
}

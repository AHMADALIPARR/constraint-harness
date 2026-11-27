// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Deterministic replay. Given an IR blob and a recorded ledger,
// re-execute the IR from the start and verify the resulting ledger
// hash matches the recorded final hash. Returns E_OK when the replay
// reproduces the ledger, or E_REPLAY on any divergence.
// The final entryHash is a hash-chain commitment to the whole ledger,
// so matching final hashes proves the replay reproduced every entry.
// The harness provides the recorded ledger's final entry at ledgerPtr
// (80 bytes, one ledger entry) and the recorded ledger's total byte
// length in ledgerLen: a full duplicate ledger cannot fit in the
// 256 KiB initial memory alongside the live ledger, so only the final
// entry (which carries the committing hash) is staged for comparison.
// ledgerLen must be a positive multiple of the entry size.

import { E_OK, E_REPLAY } from "../mxml/schema";
import {
  LEDGER_ENTRY_SIZE, LED_ENTRY_HASH, VM_SAVE_PTR
} from "../vm/schema";
import {
  loadIR, run, getFinalHashPtr
} from "../vm/machine";

export function replay(irPtr: i32, irLen: i32, ledgerPtr: i32, ledgerLen: i32): i32 {
  if (ledgerLen <= 0 || ledgerLen % LEDGER_ENTRY_SIZE != 0) return E_REPLAY;
  // Recorded final hash: entryHash of the last entry of the recorded
  // ledger. Save it aside before re-executing (the re-execution
  // overwrites the live ledger and its scratch regions).
  let recHash: i32 = ledgerPtr + ledgerLen - LEDGER_ENTRY_SIZE + LED_ENTRY_HASH;
  for (let i: i32 = 0; i < 32; i++) {
    store<u8>(VM_SAVE_PTR + i, load<u8>(recHash + i));
  }
  // Re-execute from the start.
  let code: i32 = loadIR(irPtr, irLen);
  if (code != E_OK) return E_REPLAY;
  code = run();
  if (code != E_OK) return E_REPLAY;
  // Fresh final hash.
  let fresh: i32 = getFinalHashPtr();
  if (fresh == 0) return E_REPLAY;
  for (let i: i32 = 0; i < 32; i++) {
    if (load<u8>(VM_SAVE_PTR + i) != load<u8>(fresh + i)) return E_REPLAY;
  }
  return E_OK;
}

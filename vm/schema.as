// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// VM linear-memory layout. All VM buffers sit above 64 KiB, clear of the
// static data segment (string literals) and the heap, which live below
// 64 KiB. Requires --initialMemory 4 (256 KiB). The VM has its own memory;
// it does not share the mxml wasm layout (that is a separate wasm).
//
//   VM_IR_PTR          65536  input IR blob (32 KiB)
//   VM_LEDGER_PTR      98304  evidence ledger (1300 x 80 bytes)
//   VM_TRACE_PTR      202304  state transition trace (1024 x 16 bytes)
//   VM_EXPR_STACK_PTR 218688  expression value stack (64 x 16 bytes)
//   VM_EXPR_CODE_PTR  219712  compiled expression bytecode (2 KiB)
//   VM_STRBUF_PTR     221760  evaluated string results (2 KiB)
//   VM_TASK_STATE_PTR 223808  per-task state, one i32 per task (256)
//   VM_ORDER_PTR      224832  topological order, one i32 per task (256)
//   VM_INDEG_PTR      225856  scheduler in-degree, one i32 per task (256)
//   VM_EMITTED_PTR    226880  scheduler emitted flags, one byte per task
//   VM_BIND_PTR       227136  current-task bindings (16 x 24 bytes)
//   VM_RESERVE_PTR    227520  per-task reserved budget (256 x 8 bytes)
//   VM_DIGEST_PTR     229568  digest scratch (256 bytes)
//   VM_REPLAY_PTR     229824  recorded ledger final entry for replay (80)
//   VM_AXIOM_PTR      229904  constitution predicate table (16 x 8 bytes)
//   VM_SHA_W_PTR      230032  SHA-256 message schedule (64 x u32)
//   VM_DIGEST_HEX_PTR 230288  SHA-256 hex output (64 bytes)
//   VM_SAVE_PTR       230352  replay saved hash (32 bytes)

export const VM_IR_PTR: i32 = 65536;
export const VM_IR_MAX: i32 = 32768;

export const VM_LEDGER_PTR: i32 = 98304;
export const LEDGER_MAX_ENTRIES: i32 = 1300;
export const LEDGER_ENTRY_SIZE: i32 = 80;
// Ledger entry (80 bytes):
//   +0  seq u32, +4 tick u32, +8 opcode u8, +12 taskIdx i32,
//   +16 prevHash 32 bytes, +48 entryHash 32 bytes.
export const LED_SEQ: i32 = 0;
export const LED_TICK: i32 = 4;
export const LED_OP: i32 = 8;
export const LED_TASK: i32 = 12;
export const LED_PREV_HASH: i32 = 16;
export const LED_ENTRY_HASH: i32 = 48;

export const VM_TRACE_PTR: i32 = 202304;
export const TRACE_MAX_ENTRIES: i32 = 1024;
export const TRACE_ENTRY_SIZE: i32 = 16;
// Trace entry (16 bytes): +0 tick i32, +4 taskIdx i32,
// +8 fromState i32, +12 toState i32.
export const TR_TICK: i32 = 0;
export const TR_TASK: i32 = 4;
export const TR_FROM: i32 = 8;
export const TR_TO: i32 = 12;

export const VM_EXPR_STACK_PTR: i32 = 218688;
export const EXPR_STACK_MAX: i32 = 64;
export const VALUE_SIZE: i32 = 16;
// Value (16 bytes): +0 type i32, +4 intVal i32,
// +8 strOff i32 (absolute pointer), +12 strLen i32.
export const VAL_TYPE: i32 = 0;
export const VAL_INT: i32 = 4;
export const VAL_STR_OFF: i32 = 8;
export const VAL_STR_LEN: i32 = 12;

export const VM_EXPR_CODE_PTR: i32 = 219712;
export const EXPR_CODE_MAX: i32 = 2048;

export const VM_STRBUF_PTR: i32 = 221760;
export const STRBUF_MAX: i32 = 2048;

export const VM_TASK_STATE_PTR: i32 = 223808;
export const VM_ORDER_PTR: i32 = 224832;
export const VM_INDEG_PTR: i32 = 225856;
export const VM_EMITTED_PTR: i32 = 226880;

export const VM_BIND_PTR: i32 = 227136;
export const BIND_MAX: i32 = 16;
export const BIND_ENTRY_SIZE: i32 = 24;
// Binding entry (24 bytes): +0 keyOff i32 (IR pool), +4 keyLen i32,
// +8 type i32, +12 intVal i32, +16 strOff i32 (absolute), +20 strLen i32.
export const BND_KEY_OFF: i32 = 0;
export const BND_KEY_LEN: i32 = 4;
export const BND_TYPE: i32 = 8;
export const BND_INT: i32 = 12;
export const BND_STR_OFF: i32 = 16;
export const BND_STR_LEN: i32 = 20;

export const VM_RESERVE_PTR: i32 = 227520;
// Per-task reserved budget (8 bytes): +0 workers i32, +4 toolCalls i32.
export const RSV_WORKERS: i32 = 0;
export const RSV_TOOL_CALLS: i32 = 4;

export const VM_DIGEST_PTR: i32 = 229568;
export const VM_REPLAY_PTR: i32 = 229824;
export const VM_AXIOM_PTR: i32 = 229904;
export const AXIOM_MAX: i32 = 16;
// Predicate table entry (8 bytes): +0 poolOff i32, +4 poolLen i32.
export const AX_OFF: i32 = 0;
export const AX_LEN: i32 = 4;

export const VM_SHA_W_PTR: i32 = 230032;
export const VM_DIGEST_HEX_PTR: i32 = 230288;
export const VM_SAVE_PTR: i32 = 230352;

// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// MXML schema: strongly typed document model.
// Fixed-size static buffers and explicit bounds. No dynamic GC.
// No silent coercion: every field is either present or an explicit error.

// ---------------------------------------------------------------------------
// Error codes. 0 is success. Parse errors are 1-15, validation errors 16-21.
// Hardening / IR / VM errors are 22-29.
// ---------------------------------------------------------------------------
export const E_OK: i32 = 0;
export const E_XML: i32 = 1;            // malformed XML (bad tag, unclosed, mismatched)
export const E_WRONG_ROOT: i32 = 2;     // root tag is not <mxml>
export const E_MISSING_VERSION: i32 = 3; // missing version attribute on <mxml>
export const E_MISSING_CHILD: i32 = 4;  // missing required element (runtime/limits/commands/tasks)
export const E_MISSING_ATTR: i32 = 5;   // missing required attribute
export const E_BAD_INT: i32 = 6;        // missing or invalid integer value
export const E_NEG_INT: i32 = 7;        // integer must be non-negative
export const E_DUP_CMD_ID: i32 = 8;     // duplicate command id
export const E_DUP_TASK_ID: i32 = 9;    // duplicate task id
export const E_BAD_ISOLATION: i32 = 10; // isolation is not "none" or "process"
export const E_NO_COMMAND: i32 = 11;    // at least one <command> required
export const E_NO_TASK: i32 = 12;       // at least one <task> required
export const E_BOUNDS: i32 = 13;        // fixed-buffer bound exceeded (commands/tasks/axioms/deps/inputs)
export const E_UNKNOWN_TAG: i32 = 14;   // element outside the MXML grammar
export const E_BAD_REVISION: i32 = 15;  // invalid revision_limit attribute
export const E_MAX_WORKERS: i32 = 16;   // max_workers must be >= 1
export const E_TIMEOUT: i32 = 17;       // timeout_seconds must be >= 1
export const E_TOO_MANY_TASKS: i32 = 18; // task count exceeds max_tasks
export const E_UNKNOWN_COMMAND: i32 = 19; // task references unknown command
export const E_SELF_DEP: i32 = 20;      // task has self-dependency
export const E_CYCLE: i32 = 21;         // dependency cycle
export const E_UNKNOWN_DEP: i32 = 22;   // task depends on an unknown task id (v2: strict resolution)
export const E_INT_OVERFLOW: i32 = 23;  // integer literal overflows i32
export const E_EXPR: i32 = 24;          // malformed binding expression
export const E_BUDGET: i32 = 25;        // resource budget exceeded
export const E_IR: i32 = 26;            // IR validation error
export const E_VM: i32 = 27;            // VM execution error
export const E_STATE: i32 = 28;         // invalid state transition
export const E_REPLAY: i32 = 29;        // replay mismatch (ledger divergence)

// ---------------------------------------------------------------------------
// Fixed bounds. Exceeding any bound is E_BOUNDS, never silent truncation.
// ---------------------------------------------------------------------------
export const MAX_COMMANDS: i32 = 128;
export const MAX_TASKS: i32 = 256;
export const MAX_AXIOMS: i32 = 16;
export const MAX_DEPS: i32 = 16;
export const MAX_INPUTS: i32 = 16;
export const MAX_INPUT_LEN: i32 = 32768;

// ---------------------------------------------------------------------------
// Linear-memory layout. The host writes the MXML source bytes at INPUT_PTR.
// The parser reads raw bytes from there. Results are written at RESULT_PTR.
// These buffers sit above 64 KiB, clear of the static data segment (string
// literals) and the heap, which live below 64 KiB. Requires --initialMemory 4.
// ---------------------------------------------------------------------------
export const RESULT_PTR: i32 = 69632;
export const INPUT_PTR: i32 = 73728;
export const CODEGEN_PTR: i32 = 106496;
// IR blob: emitIR writes the compiled instruction stream here. The blob is
// self-contained (header + instructions + string pool) and is the ABI the
// VM consumes. IR_MAX_SIZE bounds it; exceeding it is E_IR.
export const IR_PTR: i32 = 122880;
export const IR_MAX_SIZE: i32 = 32768;

// Decoded string pool: fixed buffer for attribute values and text content.
// POOL_PTR is the pool base; POOL_SIZE bounds it. Exceeding it is E_BOUNDS.
export const POOL_PTR: i32 = 65536;
export const POOL_SIZE: i32 = 4096;

// Result struct at RESULT_PTR (all i32):
//   +0  status / error code
//   +4  byte offset of the error (or 0)
//   +8  command count
//   +12 task count
//   +16 axiom count
export const RES_STATUS: i32 = 0;
export const RES_OFFSET: i32 = 4;
export const RES_CMD_COUNT: i32 = 8;
export const RES_TASK_COUNT: i32 = 12;
export const RES_AXIOM_COUNT: i32 = 16;

// ---------------------------------------------------------------------------
// Schema types. String data is never heap-allocated: every string is a byte
// slice (offset + length) into the decoded string pool (a fixed buffer at
// POOL_PTR). Values without entity references are copied verbatim; values
// with entity references are decoded into the pool. No GC, no heap strings.
// ---------------------------------------------------------------------------

export class Limits {
  maxWorkers: i32 = 0;
  maxRevisions: i32 = 0;
  timeoutSeconds: i32 = 0;
  maxTasks: i32 = 256;
  maxToolCalls: i32 = 64;
}

export class CommandDecl {
  idOff: i32 = 0;
  idLen: i32 = 0;
  typeOff: i32 = 0;
  typeLen: i32 = 0;
  isolationOff: i32 = 0;
  isolationLen: i32 = 0;
  versionOff: i32 = 0;
  versionLen: i32 = 0;
}

export class TaskDecl {
  idOff: i32 = 0;
  idLen: i32 = 0;
  commandOff: i32 = 0;
  commandLen: i32 = 0;
  depCount: i32 = 0;
  depOff: Array<i32> = new Array<i32>(MAX_DEPS);
  depLen: Array<i32> = new Array<i32>(MAX_DEPS);
  inputCount: i32 = 0;
  inputKeyOff: Array<i32> = new Array<i32>(MAX_INPUTS);
  inputKeyLen: Array<i32> = new Array<i32>(MAX_INPUTS);
  inputValOff: Array<i32> = new Array<i32>(MAX_INPUTS);
  inputValLen: Array<i32> = new Array<i32>(MAX_INPUTS);
  revisionLimit: i32 = 0;
  hasRevisionLimit: bool = false; // false means no revision_limit attribute
}

export class RuntimeConfig {
  idOff: i32 = 0;
  idLen: i32 = 0;
  limits: Limits = new Limits();
  axiomCount: i32 = 0;
  axiomOff: Array<i32> = new Array<i32>(MAX_AXIOMS);
  axiomLen: Array<i32> = new Array<i32>(MAX_AXIOMS);
  commands: Array<CommandDecl> = new Array<CommandDecl>(MAX_COMMANDS);
  commandCount: i32 = 0;
  tasks: Array<TaskDecl> = new Array<TaskDecl>(MAX_TASKS);
  taskCount: i32 = 0;
}

export class MXMLDocument {
  versionOff: i32 = 0;
  versionLen: i32 = 0;
  runtime: RuntimeConfig = new RuntimeConfig();
  // raw_hash: 32 hex chars (first 32 of the SHA-256 hex digest), stored as
  // raw bytes in a fixed buffer. hashOff points at the buffer.
  hashOff: i32 = 0;
  hashLen: i32 = 0;
}

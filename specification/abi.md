Copyright (C) 2026 AHMADALIPARR
SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

# Wasm ABI

The export surface of the two compiled modules, `mxml/build/mxml.wasm`
(the compiler) and `vm/build/vm.wasm` (the deterministic VM), and the
linear-memory layout each module uses. Both modules are compiled with
AssemblyScript 0.27.30, `--target release --runtime stub --optimize
--initialMemory 4` (256 KiB), so the host must supply an `env.abort`
import. All buffers sit above 64 KiB, clear of the static data
segment (string literals) and the heap, which live below 64 KiB.
The two modules have separate memories; they do not share a layout.
The IR blob is the only thing that crosses from one to the other, and
the host copies it.

## Design discipline

Clean no_std / `--runtime stub` binaries require strict stack
discipline, explicit memory offsets, and deterministic type
signatures. There is no GC, no stdlib, and no implicit allocation:
every buffer is a fixed offset above 64 KiB, every export has a
fixed `i32` signature, and the expression evaluator and the VM
maintain their own explicit stacks.

The work happens in wasm. The host (the Node test harness) only
drives the module: it writes inputs, calls exports, reads outputs,
and independently verifies results. There are no wasm-bindgen or
Emscripten JavaScript shims, and the modules are not tiny `.wasm`
files with no-op exports while JavaScript does the actual work (or
mocks it). Every export does real work in wasm; `wasm-validate` and
the execution tests run against the real module, not a shim.

## mxml.wasm — the compiler

Entry point: `run(inputLen: i32): i32`. The host writes the MXML
source bytes at `INPUT_PTR` and calls `run`. Returns `E_OK` (0) on
success, or the first failing error code. On failure the diagnostic
(code, offset, stage) is recorded; read it with `getDiagCode` /
`getDiagOffset` / `getDiagStage` / `errorNameInto`. The pipeline
inside `run` is parse → validate → codegen → emitIR.

### Pointers

| Export | Returns | Meaning |
|--------|---------|---------|
| `getInputPtr()` | 73728 | write the MXML source bytes here |
| `getCodegenPtr()` | 106496 | generated `.as` handler source lives here |
| `getIRPtr()` | 122880 | emitted IR blob lives here |

### Pipeline

| Export | Signature | Meaning |
|--------|-----------|---------|
| `run(inputLen)` | `i32 -> i32` | full pipeline; `E_OK` or the first error code |
| `parseMXML(len)` | `i32 -> i32` | parse only; `E_OK` or a parse error code |
| `validateMXML` | — | re-exported from `validator.as`; takes the internal document object, so the host drives the pipeline through `run()` |
| `codegenMXML` | — | re-exported from `codegen.as`; same note as above |
| `emitIR` | — | re-exported from `ir.as`; same note as above |

### Results and diagnostics

| Export | Meaning |
|--------|---------|
| `getErrorCode()` | last parse error code |
| `getErrorOffset()` | byte offset of the last parse error |
| `getCodegenLen()` | length of the generated `.as` source at `CODEGEN_PTR` |
| `getCodegenError()` | codegen error code (`E_EXPR` / `E_INT_OVERFLOW`, else `E_OK`) |
| `getIRLen()` | length of the emitted IR blob at `IR_PTR` |
| `getDiagCode()` | diagnostic error code |
| `getDiagOffset()` | diagnostic byte offset |
| `getDiagStage()` | diagnostic stage (1 parse, 2 validate, 3 codegen, 4 IR, 5 VM) |
| `errorNameInto(code)` | writes the error name into `DIAG_NAME_PTR`, returns its length |
| `stageNameInto(stage)` | writes the stage name into `DIAG_NAME_PTR`, returns its length |
| `getErrorNamePtr()` | 155648 — the fixed buffer for error/stage names |

### Document accessors

All accessors read the parsed document. String values are byte
slices into the decoded string pool at `POOL_PTR` (65536): an
offset/length pair, not a heap string. The host reads the bytes from
linear memory at `POOL_PTR + off`.

| Export | Meaning |
|--------|---------|
| `getVersionOff()` / `getVersionLen()` | `<mxml>` version attribute |
| `getRuntimeIdOff()` / `getRuntimeIdLen()` | `<runtime>` id |
| `getHashOff()` / `getHashLen()` | `raw_hash` (32 hex chars) |
| `getMaxWorkers()` | `<max_workers>` |
| `getMaxRevisions()` | `<max_revisions>` |
| `getTimeoutSeconds()` | `<timeout_seconds>` |
| `getMaxTasks()` | `<max_tasks>` (default 256) |
| `getMaxToolCalls()` | `<max_tool_calls>` (default 64) |
| `getCommandCount()` | number of commands |
| `getTaskCount()` | number of tasks |
| `getAxiomCount()` | number of axioms |
| `getCommandIdOff(i)` / `getCommandIdLen(i)` | command `i` id |
| `getCommandTypeOff(i)` / `getCommandTypeLen(i)` | command `i` type |
| `getCommandIsoOff(i)` / `getCommandIsoLen(i)` | command `i` isolation |
| `getCommandVerOff(i)` / `getCommandVerLen(i)` | command `i` version |
| `getTaskIdOff(i)` / `getTaskIdLen(i)` | task `i` id |
| `getTaskCmdOff(i)` / `getTaskCmdLen(i)` | task `i` command |
| `getTaskDepCount(i)` | task `i` dependency count |
| `getTaskDepOff(i, j)` / `getTaskDepLen(i, j)` | task `i` dependency `j` |
| `getTaskInputCount(i)` | task `i` input count |
| `getTaskInputKeyOff(i, j)` / `getTaskInputKeyLen(i, j)` | task `i` input `j` key |
| `getTaskInputValOff(i, j)` / `getTaskInputValLen(i, j)` | task `i` input `j` value |
| `getTaskRevLimit(i)` | task `i` revision_limit |
| `getTaskHasRevLimit(i)` | 1 when task `i` has a revision_limit, else 0 |
| `getAxiomOff(i)` / `getAxiomLen(i)` | axiom `i` ref |

### mxml.wasm memory layout

| Region | Address | Size | Meaning |
|--------|---------|------|---------|
| string pool | 65536 | 4096 | decoded attribute values and text content |
| result struct | 69632 | 20 | status, offset, command count, task count, axiom count |
| input (MXML source) | 73728 | 32768 | host writes the source bytes here |
| codegen output | 106496 | 16384 | generated `.as` handler source |
| IR blob | 122880 | 32768 | emitted IR (`IR_MAX_SIZE`) |
| diagnostics name buffer | 155648 | 32 | `errorNameInto` / `stageNameInto` output |
| expression bytecode | 155712 | 4096 | compiled `{expr}` bytecode (`EXPR_MAX`) |

Result struct at `RESULT_PTR` (69632), all `i32`: +0 status /
error code, +4 byte offset of the error, +8 command count, +12 task
count, +16 axiom count.

The document, element pools, SHA-256 scratch, and codegen scratch
are allocated once at module load and reset per parse. There is zero
per-parse allocation, so the heap never grows into the buffers.

## vm.wasm — the deterministic VM

Entry points: `loadIR(irPtr, len)` then `run()`. The host copies the
IR blob (read from `mxml.wasm` at `IR_PTR`) into the VM's memory at
`VM_IR_PTR`, sets the limits from the document, and runs.

### Pointers

| Export | Returns | Meaning |
|--------|---------|---------|
| `getInputPtr()` | 65536 | write the IR blob here (`VM_IR_PTR`) |
| `getReplayPtr()` | 229824 | stage the recorded ledger's final entry here for replay |

### Execution

| Export | Signature | Meaning |
|--------|-----------|---------|
| `setLimits(maxWorkers, maxRevisions, timeoutSeconds, maxTasks, maxToolCalls)` | — | set the budget limits from the document; resets usage |
| `loadIR(irPtr, len)` | `i32 -> i32` | validate the blob, copy it into the VM buffer, reset all VM state; `E_OK` or `E_IR` |
| `run()` | `i32` | execute the loaded IR; `E_OK` or the first error code |
| `replay(irPtr, irLen, ledgerPtr, ledgerLen)` | `i32` | re-execute and compare the final ledger hash; `E_OK` or `E_REPLAY` |
| `getResultCode()` | `i32` | the code `run()` returned |
| `getTaskCount()` | `i32` | number of tasks (count of `ADMIT` instructions) |
| `getTaskState(i)` | `i32` | task `i` state (0 PENDING, 1 ADMITTED, 2 RUNNING, 3 DONE, 4 REJECTED) |
| `getOrderLen()` | `i32` | length of the topological order |
| `getOrderAt(i)` | `i32` | task index at position `i` in the topological order |
| `getTick()` | `i32` | current logical clock tick |
| `getMaxWorkers()` / `getMaxToolCalls()` | `i32` | the limits in force |
| `getFailingAxiomOff()` / `getFailingAxiomLen()` | `i32` | the axiom ref that failed the constitution check |

### Evidence

| Export | Meaning |
|--------|---------|
| `getLedgerPtr()` | 98304 — the evidence ledger base |
| `getLedgerLen()` | ledger byte length (`count * 80`) |
| `getLedgerCount()` | number of ledger entries |
| `getFinalHashPtr()` | pointer to the last entry's `entryHash` (32 bytes), or 0 when empty |
| `getTracePtr()` | 202304 — the state transition trace base |
| `getTraceLen()` | trace byte length (`count * 16`) |
| `getTraceCount()` | number of trace entries |

Ledger entry (80 bytes): +0 `seq` u32, +4 `tick` u32, +8 `opcode`
u8, +12 `taskIdx` i32, +16 `prevHash` 32 bytes, +48 `entryHash` 32
bytes (ASCII hex). Trace entry (16 bytes): +0 `tick` i32, +4
`taskIdx` i32, +8 `fromState` i32, +12 `toState` i32.

### Expression evaluation

| Export | Meaning |
|--------|---------|
| `getEvalType()` | type of the last evaluated binding (0 unknown, 1 INT, 2 STR, 3 BOOL) |
| `getEvalInt()` | integer value of the last evaluated binding |
| `getEvalStrOff()` / `getEvalStrLen()` | string value of the last evaluated binding |
| `getExprLen()` / `getExprType()` | compiled bytecode length and type |
| `getBindingCount()` | bindings evaluated for the current task |

### vm.wasm memory layout

| Region | Address | Size | Meaning |
|--------|---------|------|---------|
| IR blob | 65536 | 32768 | input IR (`VM_IR_MAX`) |
| ledger | 98304 | 104000 | evidence ledger, 1300 x 80 bytes |
| trace | 202304 | 16384 | state transition trace, 1024 x 16 bytes |
| expression stack | 218688 | 1024 | value stack, 64 x 16 bytes |
| expression code | 219712 | 2048 | compiled expression bytecode |
| string buffer | 221760 | 2048 | evaluated string results |
| task state | 223808 | 1024 | per-task state, one i32 per task (256) |
| topological order | 224832 | 1024 | scheduler order, one i32 per task (256) |
| scheduler in-degree | 225856 | 1024 | one i32 per task (256) |
| scheduler emitted flags | 226880 | 256 | one byte per task |
| bindings | 227136 | 384 | current-task bindings, 16 x 24 bytes |
| reserved budget | 227520 | 2048 | per-task reserved budget, 256 x 8 bytes |
| digest scratch | 229568 | 256 | SHA-256 scratch |
| replay slot | 229824 | 80 | recorded ledger final entry for replay |
| axiom table | 229904 | 128 | constitution predicate table, 16 x 8 bytes |
| SHA-256 schedule | 230032 | 256 | message schedule, 64 x u32 |
| digest hex output | 230288 | 64 | SHA-256 hex output |
| replay saved hash | 230352 | 32 | saved recorded hash during replay |

The layout ends at 230384, inside the 256 KiB initial memory.

## Host contract

A host driving the pipeline end to end does this, in order:

1. Instantiate `mxml.wasm` with `env.abort`. Write the `.mxml`
   bytes at `getInputPtr()`. Call `run(len)`. On non-zero, read
   the diagnostic (`getDiagCode`, `getDiagOffset`, `getDiagStage`)
   and stop.
2. Read the IR blob from `mxml.wasm` memory at `getIRPtr()`,
   length `getIRLen()`. Read the limits with the `getMax*` /
   `getTimeoutSeconds` accessors.
3. Instantiate `vm.wasm` with `env.abort`. Copy the IR bytes into
   the VM's memory at `getInputPtr()`. Call `setLimits` with the
   five limits. Call `loadIR(getInputPtr(), irLen)`, then `run()`.
   On non-zero, read `getResultCode()` and the task states.
4. Read the ledger from `getLedgerPtr()` / `getLedgerLen()` and
   verify the hash chain independently (see `vm/tests/run.js` for
   the reference check). Read the trace from `getTracePtr()` /
   `getTraceLen()`.
5. For replay: copy the ledger's final 80-byte entry to
   `getReplayPtr()` and call
   `replay(getInputPtr(), irLen, getReplayPtr(), 80)`.
6. For the ASP check: run `asp/facts.js` on the same `.mxml` file
   (it drives `mxml.wasm` itself) and solve the five `.lp`
   programs with `clingo --opt-mode=optN`.

The `integration/run.sh` script is the reference implementation of
this contract.

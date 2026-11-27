Copyright (C) 2026 AHMADALIPARR
SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

# Pipeline semantics

The full pipeline, from `.mxml` bytes to a verified execution
record. Each stage is deterministic: the same input bytes always
produce the same output bytes, the same instruction stream, the
same schedule, and the same ledger.

```
.mxml bytes
  -> parse      (mxml/parser.as)      MXMLDocument, raw_hash
  -> validate   (mxml/validator.as)   E_OK or an error code
  -> codegen    (mxml/codegen.as)     deterministic .as handlers
  -> emitIR     (mxml/ir.as)          IR blob (MIR1)
  -> VM         (vm/machine.as)       topological run, ledger, trace
  -> ASP        (asp/*.lp)            admissibility + optimal schedule
  -> replay     (evidence/replay.as)  re-execute, compare ledger hash
```

The compiler stages (parse, validate, codegen, emitIR) run inside
`mxml.wasm` through a single entry point, `run(inputLen)`. The VM
runs inside a separate `vm.wasm` that consumes the IR blob the
compiler emitted. The ASP layer is an independent check: it takes
facts generated from the same MXML document and solves for
admissibility and the optimal schedule. Replay re-executes the IR
and proves the recorded ledger is the one the IR produces.

## Parse

`parseMXML(inputLen)` reads raw bytes at `INPUT_PTR` (73728) with a
strict single-pass lexer/parser. It never repairs: a malformed
document fails immediately with an error code and the byte offset
where it failed. Attribute values and text content are decoded into
a fixed string pool at `POOL_PTR` (65536, 4096 bytes); every string
in the document is a byte slice (offset + length) into that pool.

Rules the parser enforces, in order of discovery:

- No XML prolog: a document starting with `<?xml` is `E_XML`. No
  processing instructions anywhere: `<?` is `E_XML`.
- Comments `<!-- ... -->` are skipped wherever whitespace is
  allowed.
- The root tag must be `<mxml>` (`E_WRONG_ROOT`), with a required
  `version` attribute (`E_MISSING_VERSION`).
- `<runtime id="...">` is required (`E_MISSING_CHILD` for a missing
  `<runtime>`, `E_MISSING_ATTR` for a missing `id`).
- `<runtime>` children each appear at most once, in any order:
  `<limits>` (required), `<constitution>` (optional), `<commands>`
  (required), `<tasks>` (required). A missing required child is
  `E_MISSING_CHILD`; an unknown child is `E_UNKNOWN_TAG`.
- `<limits>` fields each appear at most once (a repeat is `E_XML`);
  `<max_workers>`, `<max_revisions>`, `<timeout_seconds>` are
  required. Limit fields are never self-closing. Values are checked
  integers (see below).
- `<axiom>` refs with a missing or empty `ref` are skipped. More
  than 16 axioms is `E_BOUNDS`.
- `<command>` requires `id` and `type`; `isolation` defaults to
  `none` and must be `none` or `process` (`E_BAD_ISOLATION`);
  `version` defaults to `1.0`. A duplicate command id is
  `E_DUP_CMD_ID`. At least one command is required (`E_NO_COMMAND`).
- `<task>` requires `id` and `command`. `depends_on` is a
  comma-separated list (trimmed, empty entries dropped).
  `revision_limit` is an integer attribute; a negative value is
  stored, not rejected at parse time. A duplicate task id is
  `E_DUP_TASK_ID`. At least one task is required (`E_NO_TASK`).
- Task body: `<input>` children (each grandchild is a key/value
  pair) and direct key/value children. A child `<depends_on>`
  element is ignored. Later entries overwrite earlier ones with the
  same key.
- Unknown elements anywhere are `E_UNKNOWN_TAG`. Fixed-buffer
  bounds (128 commands, 256 tasks, 16 axioms, 16 deps, 16 inputs)
  are `E_BOUNDS`, never silent truncation.

### Integer parsing

Integers are parsed with `i64` accumulation and a pre-multiply
overflow check: a magnitude above 2147483647 (2147483648 for
negatives, so `-2147483648` is a valid `i32`) fails with
`E_INT_OVERFLOW` (23) instead of wrapping silently. A missing or
non-numeric value is `E_BAD_INT` (6). A negative value where a
non-negative value is required is `E_NEG_INT` (7).

The document hash is SHA-256 of the source bytes, first 32 hex
chars (`raw_hash`), stored in the document. It reproduces the
Python baseline bit for bit.

## Validate

`validateMXML(doc)` runs after a successful parse, in this order:

1. `max_workers >= 1`, else `E_MAX_WORKERS` (16).
2. `timeout_seconds >= 1`, else `E_TIMEOUT` (17).
3. `taskCount <= max_tasks`, else `E_TOO_MANY_TASKS` (18).
4. Every task's `command` names an existing command, else
   `E_UNKNOWN_COMMAND` (19).
5. No task depends on itself, else `E_SELF_DEP` (20).
6. **Strict dependency resolution (v2):** every `depends_on`
   target must name an existing task, else `E_UNKNOWN_DEP` (22).
   The Python baseline treated unknown targets as leaves; that is
   superseded — an unresolved reference is a contract error.
7. Cycle detection by DFS over the dependency graph, else `E_CYCLE`
   (21).

The validator returns the first failing code. A validated document
has every command and every dependency resolved, so `emitIR` treats
a missing reference as an IR error (`E_IR`), not a silent skip.

## Codegen

`codegenMXML(doc)` lowers a validated document into deterministic
`.as` execution handlers at `CODEGEN_PTR` (106496, 16384 bytes).
The output for `parallel-example` is 1104 bytes and contains:

- A header with the runtime id and the document hash.
- `MAX_WORKERS`, `TIMEOUT_SECONDS`, and `TASK_COUNT` constants.
- A command table (`CMD_0_ID`, `CMD_0_TYPE`, ...).
- One `handler_N()` per task. Each input is bound as a literal
  `set("key", "value")`, or as a two-way binding `bind("key", expr)`
  when the value is a `{expr}` binding.
- A `dispatch(taskIndex: i32)` function routing a task index to its
  handler, or returning `-1`.

Bindings are validated and type-checked by `compileExpr`
(`mxml/expressions.as`) before emission; a malformed binding fails
with `E_EXPR` (24) and the code is available through
`getCodegenError`. The output is byte-identical for the same
document; the harness lowers twice and compares the bytes.

## IR emission

`emitIR(doc)` lowers the validated document into the IR blob at
`IR_PTR` (122880, bounded by `IR_MAX_SIZE` 32768). See
`instruction-set.md` for the blob layout and the 11 opcodes.
Emission order: `SEAL` (document hash), one `ASSERT` per axiom,
then per task `DEPEND`s, `BIND`s, `RESERVE` (1 worker, 1 tool
call), `ADMIT`, `DISPATCH`, `VERIFY`, `RELEASE`, then `HALT`.
`validateIR` checks the blob before the VM ever sees it.

## VM execution

`vm/machine.as` is the entry point. `loadIR(irPtr, len)` validates
the blob (`validateBlob`), copies it into the VM's own buffer at
`VM_IR_PTR` (65536), and resets all VM state (clock, ledger, trace,
budgets, bindings). `run()` executes it:

1. **Schedule.** Kahn's algorithm over the `DEPEND` graph
   (`vm/scheduler.as`), tie-break by lowest task index, so the
   order is deterministic. A cycle is `E_CYCLE`; a dependency
   target out of range is `E_UNKNOWN_DEP`; any other out-of-range
   task index is `E_IR`. Task count is the number of `ADMIT`
   instructions.
2. **Seal.** The first instruction must be `SEAL` with a
   non-empty hash, else `E_IR`. The seal is recorded in the ledger.
3. **Constitution.** The `ASSERT` instructions are loaded into the
   predicate table (`loadConstitution`) and evaluated
   (`evaluateAsserts`). Every asserted axiom is mandatory; a
   compiler-produced IR always passes. A hand-built IR with an
   empty or unknown axiom ref fails with `E_VM`, and the failing
   axiom is reported by `getFailingAxiomOff` / `getFailingAxiomLen`.
   Each `ASSERT` is recorded in the ledger.
4. **Tasks, in topological order.** For each task:
   - `BIND`: evaluate the task's input bindings, in stream order.
     `{expr}` values compile to postfix bytecode and evaluate on
     the stack machine (`vm/expressions_eval.as`). Division or
     modulo by zero, arithmetic overflow, and runtime type
     mismatch are `E_EXPR`; the task is rejected.
   - `RESERVE`: reserve the budget (`vm/resources.as`). Exceeding
     `maxWorkers` or `maxToolCalls` is `E_BUDGET`; the task is
     rejected.
   - `ADMIT`: the constitution gate. Admissible only when every
     `ASSERT` held, else `E_VM`.
   - `DISPATCH`: transition `ADMITTED -> RUNNING`. The invocation
     is recorded in the ledger; the VM does not execute the
     generated `.as` handler source (that is ActionScript source,
     not wasm).
   - `VERIFY`: transition `RUNNING -> DONE`.
   - `RELEASE`: free the budget.
5. **Halt.** `HALT` is recorded in the ledger and `run()` returns
   `E_OK`.

Every event is recorded in the evidence ledger
(`evidence/ledger.as`) and every state transition in the trace
(`evidence/trace.as`). The logical clock (`vm/clock.as`) is a
monotonic tick counter — no wall clock, no `Date` — so the same IR
always produces the same tick sequence and the same ledger.

### Task state machine

States (`vm/state.as`): `PENDING` (0), `ADMITTED` (1), `RUNNING`
(2), `DONE` (3), `REJECTED` (4). Transitions are explicit only; an
invalid transition returns `E_STATE` (28) and changes nothing.

```
PENDING --ADMIT--> ADMITTED --DISPATCH--> RUNNING --VERIFY--> DONE
PENDING / ADMITTED / RUNNING --REJECT--> REJECTED
```

`DONE` and `REJECTED` are terminal: no transition out.

### Resource budgets

`RESERVE` decrements the budget and fails with `E_BUDGET` (25)
when the request would exceed `maxWorkers` or `maxToolCalls`;
negative requests are rejected. `RELEASE` restores it, clamped at
zero. Usage is tracked per run and reset by `setLimits`. All five
limits are stored so the expression evaluator can resolve
`limits.*` identifiers.

## Evidence ledger

Each ledger entry is 80 bytes: `seq` u32, `tick` u32, `opcode` u8,
`taskIdx` i32, `prevHash` 32 bytes, `entryHash` 32 bytes. The entry
hash is the first 32 hex chars of
`SHA-256(prevHash || seq || tick || opcode || taskIdx)`, computed
with the full SHA-256 in `evidence/digest.as`. The first entry's
`prevHash` is 32 zero bytes. The ledger is append-only, fixed
linear memory at `VM_LEDGER_PTR` (98304, 1300 entries max). The
final entry hash commits to the whole ledger: replaying the same IR
reproduces the same final hash.

For `parallel-example` the run produces 20 ledger entries
(1 `SEAL` + 3 `ASSERT` + 5 per task x 3 tasks + 1 `HALT`) and 9
trace entries (3 state transitions per task).

## ASP check

`asp/facts.js` loads `mxml.wasm`, parses and validates the same
MXML document (it does not reimplement MXML parsing), and emits
ASP facts: `task/1`, `command/1`, `depends/2`, `axiom/1`,
`action/2`, `limit/2`, `needs/3`, `duration/2`, `deadline/2`.
`clingo` 5.6.2 runs the five programs:

- `constitution.lp`: admissibility — an action is authorized only
  when every mandatory axiom holds, enforced through `violation/1`
  plus the integrity constraint `:- admissible(T), violation(T).`
- `dependencies.lp`: dependency graph, transitive closure, cycle
  detection (a cycle is UNSAT), topological rank.
- `resources.lp`: resource limits as aggregates — concurrent
  workers per rank, total tool calls.
- `temporal.lp`: start/end times, rank-based earliest start,
  deadlines.
- `optimization.lp`: minimize makespan, tie-break on tasks at the
  maximum rank.

For `parallel-example` the solver finds `OPTIMUM FOUND` with
`makespan(2)`: `rank(t1,0) rank(t2,0) rank(t3,1)`,
`start(t1,0) start(t2,0) start(t3,1)`, `end(t3,2)`. Concurrency is
modeled by rank: tasks at the same rank run concurrently, so worker
demand is summed per rank. Unknown dependency targets are assumed
already rejected by the MXML validator (`E_UNKNOWN_DEP`); the ASP
layer assumes validated facts.

## Replay

`replay(irPtr, irLen, ledgerPtr, ledgerLen)`
(`evidence/replay.as`) re-executes the IR from the start and
compares the fresh final ledger hash with the recorded one.
Returns `E_OK` when the replay reproduces the ledger, or
`E_REPLAY` (29) on any divergence. The harness stages only the
recorded ledger's final 80-byte entry: a full duplicate ledger
cannot fit in the 256 KiB initial memory alongside the live ledger,
so only the final entry (which carries the committing hash) is
compared. A tampered final hash is rejected with `E_REPLAY`.

## Diagnostics

Every pipeline stage reports errors the same way
(`mxml/diagnostics.as`): a diagnostic is (code, offset, stage,
name). Stages: 1 parse, 2 validate, 3 codegen, 4 IR, 5 VM. The
parser sets code and offset; the validator sets code (offset 0);
codegen sets code on buffer overflow. `run()` records the
diagnostic of the first failing stage; read it with
`getDiagCode` / `getDiagOffset` / `getDiagStage` / `errorNameInto`
(the name is written into a fixed buffer at `DIAG_NAME_PTR`,
155648).

## Error codes

| Code | Name | Stage | Meaning |
|-----:|------|-------|---------|
| 0 | E_OK | — | success |
| 1 | E_XML | parse | malformed XML (bad tag, unclosed, mismatched) |
| 2 | E_WRONG_ROOT | parse | root tag is not `<mxml>` |
| 3 | E_MISSING_VERSION | parse | missing version attribute on `<mxml>` |
| 4 | E_MISSING_CHILD | parse | missing required element |
| 5 | E_MISSING_ATTR | parse | missing required attribute |
| 6 | E_BAD_INT | parse | missing or invalid integer value |
| 7 | E_NEG_INT | parse | integer must be non-negative |
| 8 | E_DUP_CMD_ID | parse | duplicate command id |
| 9 | E_DUP_TASK_ID | parse | duplicate task id |
| 10 | E_BAD_ISOLATION | parse | isolation is not `none` or `process` |
| 11 | E_NO_COMMAND | parse | at least one `<command>` required |
| 12 | E_NO_TASK | parse | at least one `<task>` required |
| 13 | E_BOUNDS | parse | fixed-buffer bound exceeded |
| 14 | E_UNKNOWN_TAG | parse | element outside the MXML grammar |
| 15 | E_BAD_REVISION | parse | invalid revision_limit attribute |
| 16 | E_MAX_WORKERS | validate | max_workers must be >= 1 |
| 17 | E_TIMEOUT | validate | timeout_seconds must be >= 1 |
| 18 | E_TOO_MANY_TASKS | validate | task count exceeds max_tasks |
| 19 | E_UNKNOWN_COMMAND | validate | task references unknown command |
| 20 | E_SELF_DEP | validate | task has self-dependency |
| 21 | E_CYCLE | validate / VM | dependency cycle |
| 22 | E_UNKNOWN_DEP | validate / VM | task depends on an unknown task id (v2: strict resolution) |
| 23 | E_INT_OVERFLOW | parse | integer literal overflows i32 |
| 24 | E_EXPR | codegen / VM | malformed binding expression, or runtime expression failure (div/mod by zero, overflow, type mismatch) |
| 25 | E_BUDGET | VM | resource budget exceeded |
| 26 | E_IR | IR / VM | IR validation error |
| 27 | E_VM | VM | VM execution error (constitution failure, not loaded) |
| 28 | E_STATE | VM | invalid state transition |
| 29 | E_REPLAY | replay | replay mismatch (ledger divergence) |

Codes 1–15 are parse errors, 16–21 are validation errors, 22–29
are hardening, IR, VM, and replay errors. The 24 negative fixtures
in `mxml/tests/invalid/` each prove one code from 1–24; the VM
harness proves 25, 27, and 29 with hand-built IR, and 21, 22, and
24 with hand-built IR as well.

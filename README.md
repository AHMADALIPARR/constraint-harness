# constraint-harness

![License: SL-AGPL3-001](https://img.shields.io/badge/License-SL--AGPL3--001-blue.svg)
![make test: 3/3 PASS](https://img.shields.io/badge/make%20test-3%2F3%20PASS-brightgreen.svg)
![verify-reject: 24/24 PASS](https://img.shields.io/badge/verify--reject-24%2F24%20PASS-brightgreen.svg)
![Python: zero](https://img.shields.io/badge/Python-zero-red.svg)
![WASM: AssemblyScript](https://img.shields.io/badge/WASM-AssemblyScript-blue.svg)
![Dependencies: zero](https://img.shields.io/badge/dependencies-zero-brightgreen.svg)

MXML: a declarative control and contract language, rebuilt as a
zero-dependency MXML → ActionScript/AssemblyScript → WebAssembly
execution pipeline. The compiler lowers a contract into a typed
constraint IR; a deterministic VM executes it under a topological
DAG scheduler with resource budgets and a hash-chained evidence
ledger; an ASP constitutional engine checks admissibility and the
optimal schedule; a Lean 4 formalization proves the pipeline's
invariants. Zero Python. Zero npm/pip/crates.io dependencies in
this repo. Zero external XML/DOM libraries. Zero silent auto-repair
on malformed markup.

## Why MXML exists

A runtime needs a contract before it runs anything. MXML is that
contract: a single declarative document that says what the runtime
is, what limits it runs under, what commands it may invoke, and
what tasks it must execute, in what order, under what bounds.

The document is the authority. The parser does not guess, repair,
or fill in blanks. If the document is malformed, out of bounds,
or self-contradictory, it fails with an exact error code and the
byte offset where it failed. Nothing runs on a broken contract.

The pipeline compiles the contract away. Once a document is
parsed and validated, it is lowered into deterministic
ActionScript execution handlers — a typed dispatch table and
per-task handlers with explicit two-way state bindings. At run
time there is no XML interpretation, no DOM, no string parsing.
The handlers are the contract, compiled.

## Pipeline

```mermaid
flowchart LR
    M[".mxml source"] --> P["parser.as<br/>strict lexer/parser"]
    P --> V["validator.as<br/>validate_mxml"]
    V --> C["codegen.as<br/>MXML-to-ActionScript"]
    C --> I["ir.as<br/>constraint IR (MIR1)"]
    I --> VM["vm/machine.as<br/>deterministic VM"]
    VM --> L["evidence/ledger.as<br/>hash-chained ledger"]
    VM --> R["evidence/replay.as<br/>deterministic replay"]
    I --> A["asp/*.lp<br/>clingo: admissibility<br/>+ optimal schedule"]
    VM --> F["formal/*.lean<br/>Lean 4 proofs"]
```

| Stage | Input | Output | Fails with |
|-------|-------|--------|------------|
| `parser.as` | raw `.mxml` bytes | `MXMLDocument` | error code 1–15, 23 + byte offset |
| `validator.as` | `MXMLDocument` | — (or error) | error code 16–22 |
| `codegen.as` | validated `MXMLDocument` | deterministic `.as` handlers | `E_EXPR` (24) |
| `ir.as` | validated `MXMLDocument` | IR blob (`MIR1`) | `E_IR` (26) |
| `vm/machine.as` | IR blob + limits | ledger + trace | error code 21, 22, 24, 25, 27, 28 |
| `asp/*.lp` | facts from `facts.js` | optimal schedule | UNSATISFIABLE |
| `evidence/replay.as` | IR blob + recorded ledger | — (or error) | `E_REPLAY` (29) |
| `runtime.as` | `.mxml` bytes at `INPUT_PTR` | `E_OK` (0) or an error code | the first failing stage's code |

## Layout

```
constraint-harness/
  LICENSE                 SL-AGPL3-001 license identifier.
  README.md               This file.
  Makefile                Root Makefile: make all / make test /
                          make formal / make benchmarks / make clean.
  .gitignore              mxml/build/stage/, vm/build/stage/,
                          formal/.lake/ (staged .ts scratch, Lean
                          build cache). build/mxml.wasm,
                          build/mxml.wat, build/vm.wasm, and
                          build/vm.wat are committed build outputs.
  mxml/
    build/
      mxml.wasm           Compiled WebAssembly binary (committed).
      mxml.wat            WebAssembly text form of the same module
                          (committed, human-readable).
    schema.as             Strongly typed document model:
                          MXMLDocument, RuntimeConfig, Limits,
                          CommandDecl, TaskDecl. Fixed-size static
                          buffers, explicit bounds, no GC. Error
                          codes 0–29.
    parser.as             Strict single-pass lexer/parser over raw
                          byte slices (ptr, len). Fails immediately
                          with an explicit error code and byte
                          offset. Never repairs. Checked i64 integer
                          parsing (E_INT_OVERFLOW on overflow).
                          SHA-256 raw_hash (first 32 hex chars).
    validator.as          Deterministic validate_mxml: Limits,
                          RuntimeConfig invariants, CommandDecl
                          signatures, TaskDecl dependencies
                          (unknown command, self-dep, strict
                          dependency resolution, cycle).
    codegen.as            MXML-to-ActionScript lowering. Emits
                          deterministic .as execution handlers with
                          two-way state bindings ({expr}), a typed
                          dispatch table, and a static linear-memory
                          layout. Bindings are type-checked by
                          expressions.as before emission.
    expressions.as        Typed {expr} grammar (INT/STR/BOOL) with
                          a tokenizer, recursive-descent parser, and
                          postfix bytecode compiler.
    ir.as                 Constraint IR: lowers a validated
                          document into a typed instruction stream
                          (ADMIT/REJECT/ASSERT/DEPEND/BIND/RESERVE/
                          RELEASE/DISPATCH/VERIFY/SEAL/HALT) as a
                          self-contained blob (header + 24-byte
                          instructions + string pool).
    diagnostics.as        Unified diagnostics: every stage reports
                          (code, offset, stage, name).
    runtime.as            Standalone entrypoint:
                          parse -> validate -> lower -> emit IR.
    Makefile              make build / make test / make verify-reject.
    examples/
      basic-example.mxml      One command, one task.
      expr-example.mxml       One task with a {1 + 2 * 3} binding.
      parallel-example.mxml   Three tasks, t3 depends on t1 and t2.
    tests/
      run.js              Node harness. Drives the .wasm, checks
                          every document field, the SHA-256 hash,
                          codegen determinism, and error codes.
      valid/              Valid fixtures + .expected.json
                          (Python baseline).
      invalid/            24 negative fixtures, one per error code.
  vm/
    build/
      vm.wasm             Compiled WebAssembly binary (committed).
      vm.wat              WebAssembly text form (committed).
    schema.as             VM linear-memory layout (all buffers
                          above 64 KiB).
    machine.as            Deterministic VM entry point: loadIR,
                          run. SEAL check, constitution, tasks in
                          topological order, HALT.
    instructions.as       IR decode and validation (validateBlob).
    scheduler.as          Kahn's topological scheduler, tie-break
                          by lowest task index. E_CYCLE, E_UNKNOWN_DEP.
    state.as              Task state machine: PENDING, ADMITTED,
                          RUNNING, DONE, REJECTED. E_STATE.
    clock.as              Deterministic logical clock (tick counter).
    resources.as          Resource budget enforcement. E_BUDGET.
    permissions.as        Constitutional admissibility from the
                          IR's ASSERT instructions. E_VM.
    expressions_eval.as   Expression stack evaluator for the
                          {expr} bytecode. E_EXPR.
    Makefile              make build / make test.
    tests/run.js          Node harness: real IR from mxml.wasm plus
                          hand-built negative IR blobs.
  evidence/
    digest.as             Full SHA-256 (FIPS 180-4), 64 hex chars.
    ledger.as             Append-only hash-chained evidence ledger.
    trace.as              State transition trace.
    replay.as             Deterministic replay: re-execute the IR,
                          compare the final ledger hash. E_REPLAY.
  asp/
    constitution.lp       Constitutional admissibility.
    dependencies.lp       Dependency graph, rank, cycle detection.
    resources.lp          Resource limits as aggregates.
    temporal.lp           Start/end times, deadlines.
    optimization.lp       Minimize makespan.
    facts.js              Generate ASP facts from a real MXML file
                          via the mxml wasm.
    Makefile              make test / make facts / make solve.
    examples/             parallel, cyclic, overbudget,
                          missing_axiom, missed_deadline facts.
    README.md             ASP layer documentation.
  formal/
    Formal/Schema.lean    Document model, 30 error codes.
    Formal/Semantics.lean Operational semantics, admission soundness.
    Formal/DAG.lean       Acyclicity, topological orderings.
    Formal/Resources.lean Resource conservation.
    Formal/Determinism.lean Deterministic compilation, replay.
    Formal.lean           Root module.
    Audit.lean            #print axioms for the 21 main theorems.
    lakefile.lean         Lean project, no dependencies.
    README.md             Formal verification documentation.
  as3/
    ir/                   Canonical AS3 IR documents (functions,
                          classes, closures, assertions,
                          dependencies, assets).
    xslt/                 Six XSLT 1.0 stylesheets (functions,
                          dispatch, assertions, patterns, assets,
                          flatten).
    src/                  The ActionScript 3 sources the IR
                          describes (Main.as, Factory.as).
    tests/                Transformation + conformance checks.
    Makefile              make all / make test / make clean.
    README.md             AS3 sandbox documentation.
  specification/
    grammar.ebnf          MXML grammar, grounded in parser.as.
    instruction-set.md    The 11 IR opcodes, layout, semantics.
    semantics.md          Pipeline semantics, state machine,
                          error codes 0–29.
    abi.md                Wasm export surface for mxml.wasm and
                          vm.wasm, memory layout constants.
  benchmarks/
    run.sh                Wall-clock timings for every stage.
    RESULTS.md            Measured results from real runs.
  integration/
    run.sh                End-to-end: compile -> VM -> ASP -> replay.
    check.js              Node driver for the wasm stages.
    README.md             Integration test documentation.
```

## Inventory

| File | Lines | What it is |
|------|------:|------------|
| `mxml/parser.as` | 1097 | Strict MXML lexer/parser + SHA-256 |
| `vm/expressions_eval.as` | 765 | Expression stack evaluator |
| `formal/Formal/DAG.lean` | 657 | Dependency DAG, topological orderings |
| `mxml/expressions.as` | 434 | Typed {expr} grammar + bytecode |
| `vm/tests/run.js` | 402 | VM test harness |
| `vm/machine.as` | 289 | Deterministic VM entry point |
| `mxml/ir.as` | 278 | Constraint IR emitter + validator |
| `formal/Formal/Schema.lean` | 260 | Document model, 30 error codes |
| `formal/Formal/Semantics.lean` | 216 | Operational semantics |
| `mxml/codegen.as` | 201 | MXML-to-ActionScript lowering |
| `integration/check.js` | 191 | Integration wasm driver |
| `formal/Formal/Resources.lean` | 183 | Resource conservation |
| `mxml/tests/run.js` | 175 | Node test harness |
| `asp/Makefile` | 163 | ASP test / facts / solve |
| `mxml/schema.as` | 148 | Document model, error codes, bounds, layout |
| `evidence/digest.as` | 138 | Full SHA-256 (FIPS 180-4) |
| `formal/Formal/Determinism.lean` | 127 | Deterministic compilation, replay |
| `asp/README.md` | 117 | ASP layer documentation |
| `asp/facts.js` | 112 | ASP fact generation from mxml.wasm |
| `vm/scheduler.as` | 110 | Kahn's topological scheduler |
| `vm/permissions.as` | 103 | Constitutional admissibility |
| `mxml/diagnostics.as` | 101 | Unified diagnostics |
| `vm/schema.as` | 101 | VM memory layout |
| `as3/Makefile` | 97 | AS3 IR transforms |
| `mxml/validator.as` | 93 | validate_mxml |
| `as3/README.md` | 88 | AS3 sandbox documentation |
| `benchmarks/run.sh` | 86 | Benchmark timings |
| `evidence/ledger.as` | 83 | Hash-chained evidence ledger |
| `vm/instructions.as` | 82 | IR decode and validation |
| `mxml/runtime.as` | 78 | Standalone entrypoint |
| `integration/run.sh` | 74 | Integration driver |
| `vm/resources.as` | 63 | Resource budget enforcement |
| `benchmarks/RESULTS.md` | 62 | Measured benchmark results |
| `vm/Makefile` | 62 | VM build / test |
| `formal/README.md` | 61 | Formal verification documentation |
| `mxml/Makefile` | 55 | build / test / verify-reject |
| `vm/state.as` | 50 | Task state machine |
| `asp/constitution.lp` | 48 | Constitutional admissibility |
| `evidence/replay.as` | 45 | Deterministic replay |
| `asp/temporal.lp` | 44 | Start/end times, deadlines |
| `evidence/trace.as` | 42 | State transition trace |
| `asp/dependencies.lp` | 42 | Dependency graph, rank, cycles |
| `asp/resources.lp` | 38 | Resource limits as aggregates |
| `asp/optimization.lp` | 36 | Minimize makespan |
| `formal/Audit.lean` | 32 | Axiom audit (21 theorems) |
| `vm/clock.as` | 21 | Deterministic logical clock |
| `formal/lakefile.lean` | 10 | Lean project, no dependencies |
| `formal/Formal.lean` | 8 | Root module |
| `README.md` | — | This file |
| `Makefile` | 101 | Root Makefile |
| `LICENSE` | 5 | SL-AGPL3-001 identifier |

Directory totals (source files only; generated build outputs and
`.lake/` excluded):

| Directory | Files | Lines |
|-----------|------:|------:|
| `mxml/` | 66 | 2957 |
| `vm/` | 11 | 2048 |
| `formal/` | 11 | 1561 |
| `as3/` | 18 | 947 |
| `specification/` | 4 | 969 |
| `asp/` | 13 | 745 |
| `integration/` | 3 | 337 |
| `evidence/` | 4 | 308 |
| `benchmarks/` | 2 | 148 |
| root (`README.md`, `Makefile`, `LICENSE`, `.gitignore`) | 4 | 459 |
| **Total (source)** | **136** | **10479** |

Plus 4 committed build outputs: `mxml/build/mxml.wasm` (35,853
bytes), `mxml/build/mxml.wat` (383,025 bytes),
`vm/build/vm.wasm` (14,701 bytes), `vm/build/vm.wat` (177,081
bytes).

## Measured results

Verified by real runs (not simulated). Reproduce with `make test`
at the repo root, or per subsystem. Timings are in
`benchmarks/RESULTS.md`.

| Check | Result |
|-------|--------|
| `mxml make test` (valid fixtures) | **3/3 PASS** |
| `mxml make verify-reject` (negative fixtures) | **24/24 PASS** |
| `vm make test` (real IR + hand-built negatives) | **all PASS** |
| `asp make test` (all five programs) | **all PASS** |
| `asp make solve` (parallel-example) | **OPTIMUM FOUND, makespan 2** |
| `as3 make all` (transforms + conformance) | **7/7 PASS, 26/26 PASS** |
| `formal lake build` (Lean 4.34.1, no Mathlib) | **exit 0** |
| `formal` axiom audit (21 theorems) | **no sorryAx** |
| `integration/run.sh` (compile -> VM -> ASP -> replay) | **all PASS** |
| `build/mxml.wasm` size | **35,853 bytes** |
| `build/vm.wasm` size | **14,701 bytes** |
| `parallel-example` IR blob | **733 bytes, 25 instructions, pool 117** |
| `parallel-example` VM run | **order [0,1,2], 3 tasks DONE, ledger 20, trace 9** |
| `parallel-example` ledger final hash | `8b383757a5be519acc54b24b0f6a0828` |
| `basic-example` raw_hash | `d3bce5db27695c79f913d95dd2d5aa8d` |
| `parallel-example` raw_hash | `d574d0bddaa9664740148c0df77d86db` |
| `expr-example` binding `{1 + 2 * 3}` evaluates to | **7 (INT)** |
| `basic-example` codegen output | 786 bytes, deterministic |
| `parallel-example` codegen output | 1104 bytes, deterministic |
| Python files in the repo | **0** |
| `.ts` files in the repo | **0** |
| `package.json` / `node_modules` | **0** |
| CI YAML workflows | **0** |

The hashes match the Python `hashlib.sha256(source).hexdigest()[:32]`
for the same bytes exactly. The `.as` SHA-256 reproduces the
Python baseline bit for bit.

The ASP solve for `parallel-example` gives `makespan(2)` with
`rank(t1,0) rank(t2,0) rank(t3,1)`, `start(t1,0) start(t2,0)
start(t3,1)`, `end(t3,2)`. The VM's topological order `[0,1,2]`
agrees with the ASP rank: t3 runs last in both. The Lean audit
covers 21 theorems; every theorem depends only on the standard
Lean axioms `propext` and `Quot.sound`, or on no axioms at all.

## Compiled output

The compiled modules are committed, so the pipeline can be used
without building. `mxml/build/mxml.wasm` is the compiler binary and
`mxml/build/mxml.wat` is the same module in WebAssembly text form,
readable without a disassembler. `vm/build/vm.wasm` and
`vm/build/vm.wat` are the same for the deterministic VM.

To run a document against the committed binaries:

```
cd mxml
node tests/run.js --wasm build/mxml.wasm --fixtures tests/valid

cd ../vm
node tests/run.js --mxml-wasm ../mxml/build/mxml.wasm \
  --vm-wasm build/vm.wasm --fixtures ../mxml/tests/valid
```

Rebuild all outputs from source with `make all` at the repo root
(`make build` in `mxml/` or `vm/` for one module). The staged
`.ts` files under `build/stage/` are scratch and are never
committed.

## Error codes

Every failure carries an exact code and the byte offset where it
failed. The 24 negative fixtures in `mxml/tests/invalid/` each
prove one code.

| Code | Name | Meaning |
|-----:|------|---------|
| 0 | E_OK | success |
| 1 | E_XML | malformed XML (bad tag, unclosed, mismatched) |
| 2 | E_WRONG_ROOT | root tag is not `<mxml>` |
| 3 | E_MISSING_VERSION | missing version attribute on `<mxml>` |
| 4 | E_MISSING_CHILD | missing required element |
| 5 | E_MISSING_ATTR | missing required attribute |
| 6 | E_BAD_INT | missing or invalid integer value |
| 7 | E_NEG_INT | integer must be non-negative |
| 8 | E_DUP_CMD_ID | duplicate command id |
| 9 | E_DUP_TASK_ID | duplicate task id |
| 10 | E_BAD_ISOLATION | isolation is not `none` or `process` |
| 11 | E_NO_COMMAND | at least one `<command>` required |
| 12 | E_NO_TASK | at least one `<task>` required |
| 13 | E_BOUNDS | fixed-buffer bound exceeded |
| 14 | E_UNKNOWN_TAG | element outside the MXML grammar |
| 15 | E_BAD_REVISION | invalid revision_limit attribute |
| 16 | E_MAX_WORKERS | max_workers must be >= 1 |
| 17 | E_TIMEOUT | timeout_seconds must be >= 1 |
| 18 | E_TOO_MANY_TASKS | task count exceeds max_tasks |
| 19 | E_UNKNOWN_COMMAND | task references unknown command |
| 20 | E_SELF_DEP | task has self-dependency |
| 21 | E_CYCLE | dependency cycle |
| 22 | E_UNKNOWN_DEP | task depends on an unknown task id (v2: strict resolution) |
| 23 | E_INT_OVERFLOW | integer literal overflows i32 |
| 24 | E_EXPR | malformed binding expression |
| 25 | E_BUDGET | resource budget exceeded |
| 26 | E_IR | IR validation error |
| 27 | E_VM | VM execution error |
| 28 | E_STATE | invalid state transition |
| 29 | E_REPLAY | replay mismatch (ledger divergence) |

Codes 1–15 are parse errors, 16–21 are validation errors, 22–29
are hardening, IR, VM, and replay errors. The 24 negative fixtures
in `mxml/tests/invalid/` each prove one code from 1–24; the VM
harness proves 25, 27, and 29 with hand-built IR (and 21, 22, and
24 as well).

## v2 semantics

Two rules supersede the Python baseline. They are deliberate
changes, not parity bugs:

- **Unknown dependencies are rejected.** The Python baseline
  treated an unknown `depends_on` target as a leaf
  (`graph.get`). The `.as` validator rejects it with
  `E_UNKNOWN_DEP` (22). An unresolved reference is a contract
  error, not a leaf.
- **Integer overflow is rejected.** Python `int()` is arbitrary
  precision; the `.as` parser uses checked `i64` accumulation and
  rejects a literal above the `i32` range with `E_INT_OVERFLOW`
  (23) instead of wrapping silently.

What did not change: the document `raw_hash` stays 32 hex chars
(first 32 of the SHA-256 hex digest) for Python parity. The full
64-hex-char SHA-256 lives in `evidence/digest.as` and is what the
evidence ledger and artifact sealing use.

## Grammar

Extracted from the Python implementation (`__init__.py`,
`parser.py`, `schema.py`, `validator.py`), which was the source
of truth and was deleted after the `.as` replacement passed all
parity tests. Two v2 rules supersede the Python baseline (see
[v2 semantics](#v2-semantics)): unknown `depends_on` targets are
rejected with `E_UNKNOWN_DEP`, and integer literals above the
`i32` range are rejected with `E_INT_OVERFLOW`.

- Root `<mxml version="...">`. `version` is required.
- Child `<runtime id="...">` (required). `id` is required.
- `<runtime>` children (each at most once, any order):
  `<limits>` (required), `<constitution>` (optional),
  `<commands>` (required), `<tasks>` (required).
- `<limits>`: `<max_workers>`, `<max_revisions>`,
  `<timeout_seconds>` (required integers, non-negative);
  `<max_tasks>` (default 256), `<max_tool_calls>` (default 64).
- `<constitution>`: `<axiom ref="..."/>` elements. Axioms with a
  missing or empty `ref` are skipped (mirrors the Python filter).
- `<commands>`: `<command id type [isolation] [version]/>`.
  `id` and `type` are required. `isolation` defaults to `none`
  and must be `none` or `process`. `version` defaults to `1.0`.
  Duplicate `id` is an error. At least one command is required.
- `<tasks>`: `<task id command [depends_on] [revision_limit]>`.
  `id` and `command` are required. `depends_on` is
  comma-separated (trimmed, empty entries dropped).
  `revision_limit` is an integer attribute (negatives are stored,
  mirroring Python `int(rev)`). Duplicate `id` is an error. At
  least one task is required. Task body: `<input>` children (each
  grandchild is a key/value pair) and direct key/value children.
  A child `<depends_on>` element is ignored (depends come from
  the attribute). Later entries overwrite earlier ones with the
  same key.
- Unknown elements are rejected (E_UNKNOWN_TAG). This is stricter
  than the Python `ElementTree` version, which ignored them.

### Example

```xml
<mxml version="1.0">
  <runtime id="parallel-example">
    <limits>
      <max_workers>4</max_workers>
      <max_revisions>1</max_revisions>
      <timeout_seconds>30</timeout_seconds>
    </limits>
    <constitution>
      <axiom ref="authorization"/>
      <axiom ref="schema"/>
      <axiom ref="provenance"/>
    </constitution>
    <commands>
      <command id="py" type="python" isolation="process"/>
    </commands>
    <tasks>
      <task id="t1" command="py">
        <input><code>print("A")</code></input>
      </task>
      <task id="t2" command="py">
        <input><code>print("B")</code></input>
      </task>
      <task id="t3" command="py" depends_on="t1,t2">
        <input><code>print("C after A and B")</code></input>
      </task>
    </tasks>
  </runtime>
</mxml>
```

## Codegen: what the lowering emits

`codegen.as` lowers a validated document into a deterministic
`.as` module. For `parallel-example` it emits (1104 bytes):

- A header with the runtime id and the document hash.
- `MAX_WORKERS`, `TIMEOUT_SECONDS`, and `TASK_COUNT` constants.
- A command table (`CMD_0_ID`, `CMD_0_TYPE`, ...).
- One `handler_N()` per task. Each input is bound as a literal
  `set("key", "value")`, or as a two-way binding `bind("key",
  expr)` when the value is a `{expr}` binding.
- A `dispatch(taskIndex: i32)` function that routes a task index
  to its handler, or returns `-1`.

The output is byte-identical for the same document. The harness
runs the lowering twice and compares the bytes.

## Constraint IR and VM

`run()` also emits the constraint IR blob at `IR_PTR` (see
`specification/instruction-set.md` for the full opcode table).
The VM (`vm/`) loads the blob, validates it, schedules the tasks
topologically (Kahn's algorithm, tie-break by lowest task index),
checks the seal and the constitution, then runs each task through
`RESERVE -> ADMIT -> DISPATCH -> VERIFY -> RELEASE` with every
event recorded in the evidence ledger and every state transition
in the trace. The logical clock is a tick counter — no wall clock
— so the same IR always produces the same ledger. Replay
re-executes the IR and compares the final ledger hash; a tampered
ledger is rejected with `E_REPLAY`. The full semantics are in
`specification/semantics.md`; the wasm export surface is in
`specification/abi.md`.

## ASP constitutional engine

`asp/facts.js` generates ASP facts from a real MXML file through
the compiled `mxml.wasm` (it does not reimplement MXML parsing).
`clingo` 5.6.2 runs five programs: constitution (admissibility),
dependencies (rank, cycle detection), resources (worker and
tool-call budgets), temporal (start/end, deadlines), optimization
(minimize makespan). For `parallel-example` the optimum is
`makespan(2)` with t3 after t1 and t2. See `asp/README.md`.

## Formal verification

`formal/` is a self-contained Lean 4 project (4.34.1, no Mathlib,
no dependencies). It proves the document model and error codes
(Schema), the operational semantics and admission soundness
(Semantics), acyclicity and topological orderings (DAG), resource
conservation (Resources), and deterministic compilation and replay
(Determinism). 21 main theorems, audited with `#print axioms`:
no `sorryAx`, only `propext` and `Quot.sound`. See
`formal/README.md`.

## Toolchain

- **Declarative-to-Imperative Lowering:** MXML contracts
  (`<constitution>`, `<commands>`, `<tasks>`, `<max_tasks>`,
  `<max_tool_calls>`) are parsed, validated (E_UNKNOWN_TAG,
  duplicate IDs, bounds), and lowered into typed AssemblyScript
  (.as) structures staged as .ts for asc
  (`~/workspace/.tools/mxml-asc`) to compile into
  `build/mxml.wasm` with `--runtime stub` and `--initialMemory
  4` — no runtime XML interpretation or GC.
- **Explicit State & Constraint Propagation:** Instead of implicit
  UI/Flex data binding, parsed fields (RuntimeConfig, Limits,
  CommandDecl, TaskDecl) and `depends_on` / `revision_limit` /
  key-value entries map into deterministic linear-memory buffers
  above 64 KiB with explicit error codes.
- **Compile-Time & Runtime Hook Wiring:** Validation, ordering,
  and command/task dispatch live in explicit .as modules
  (schema.as, parser.as, validator.as, codegen.as, runtime.as)
  driven by Makefile targets (make build, make test,
  make verify-reject) rather than browser events or script tags.
- **Typed Contract Extension:** New contract elements and rules
  are added as strongly typed .as structures and explicit
  parser/validator checks under SL-AGPL3-001 — failing fast on
  unknown or malformed tags rather than silently tolerating them.

`asc` (AssemblyScript 0.27.30) is installed once into a scratch
deps dir OUTSIDE this repo (`~/workspace/.tools/mxml-asc`),
mirroring the wasm-agpl pattern. The repo itself has no
`package.json`, no `node_modules`, no lockfiles, and no CI YAML.
The `.as` sources are staged as `.ts` in `build/stage/` because
`asc` appends `.ts` to its entry file; no `.ts` file is ever
committed.

```
cd mxml
make build          # compile .as -> build/mxml.wasm + build/mxml.wat
make test           # valid fixtures, parity vs the Python baseline
make verify-reject  # 24 negative fixtures, exact error codes
```

## Memory layout

The `.wasm` uses `--runtime stub` (no GC) and `--initialMemory 4`.
All buffers sit above 64 KiB, clear of the static data segment
(string literals) and the heap, which live below 64 KiB.

| Region | Address | Size |
|--------|---------|------|
| string pool | 65536 | 4096 |
| result struct | 69632 | 20 |
| input (MXML source) | 73728 | 32768 |
| codegen output | 106496 | 16384 |
| IR blob | 122880 | 32768 |
| diagnostics name buffer | 155648 | 32 |
| expression bytecode | 155712 | 4096 |

The `vm.wasm` layout is separate (its own memory): IR blob at
65536, ledger at 98304, trace at 202304, ending at 230384. Both
layouts are documented in full in `specification/abi.md`.

The document, element pools, SHA-256 scratch, and codegen scratch
are allocated once at module load and reset per parse. There is
zero per-parse allocation, so the heap never grows into the
buffers.

## Parity

The Python implementation was the source of truth. It was deleted
only after the `.as` replacement passed all parity tests: the two
valid fixtures reproduce the Python field values and SHA-256
hashes exactly, and the 24 negative fixtures each fail with the
exact error code the Python error conditions map to. The two v2
rules (unknown-dep rejection, integer-overflow rejection) are the
only deliberate deviations; see [v2 semantics](#v2-semantics).

## License

SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

Every source file carries that header. See `LICENSE`.

# constraint-harness

![License: SL-AGPL3-001](https://img.shields.io/badge/License-SL--AGPL3--001-blue.svg)
![make test: 2/2 PASS](https://img.shields.io/badge/make%20test-2%2F2%20PASS-brightgreen.svg)
![verify-reject: 21/21 PASS](https://img.shields.io/badge/verify--reject-21%2F21%20PASS-brightgreen.svg)
![Python: zero](https://img.shields.io/badge/Python-zero-red.svg)
![WASM: AssemblyScript](https://img.shields.io/badge/WASM-AssemblyScript-blue.svg)
![Dependencies: zero](https://img.shields.io/badge/dependencies-zero-brightgreen.svg)

MXML: a declarative control and contract language, rebuilt as a
zero-dependency MXML → ActionScript/AssemblyScript → WebAssembly
execution pipeline.

Zero Python. Zero npm/pip/crates.io dependencies in this repo.
Zero external XML/DOM libraries. Zero silent auto-repair on
malformed markup.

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
    C --> W["runtime.as<br/>parse -> validate -> lower"]
    W --> B[".wasm<br/>AssemblyScript, --runtime stub"]
    B --> T["tests/run.js<br/>node harness"]
```

| Stage | Input | Output | Fails with |
|-------|-------|--------|------------|
| `parser.as` | raw `.mxml` bytes | `MXMLDocument` | error code 1–15 + byte offset |
| `validator.as` | `MXMLDocument` | — (or error) | error code 16–21 |
| `codegen.as` | validated `MXMLDocument` | deterministic `.as` handlers | buffer overflow only |
| `runtime.as` | `.mxml` bytes at `INPUT_PTR` | `E_OK` (0) or an error code | the first failing stage's code |

## Layout

```
constraint-harness/
  LICENSE                 SL-AGPL3-001 license identifier.
  README.md               This file.
  .gitignore              mxml/build/stage/ only (staged .ts scratch).
                          build/mxml.wasm and build/mxml.wat are
                          committed build outputs.
  mxml/
    build/
      mxml.wasm           Compiled WebAssembly binary (committed).
      mxml.wat            WebAssembly text form of the same module
                          (committed, human-readable).
    schema.as             Strongly typed document model:
                          MXMLDocument, RuntimeConfig, Limits,
                          CommandDecl, TaskDecl. Fixed-size static
                          buffers, explicit bounds, no GC.
    parser.as             Strict single-pass lexer/parser over raw
                          byte slices (ptr, len). Fails immediately
                          with an explicit error code and byte
                          offset. Never repairs. SHA-256 raw_hash
                          (first 32 hex chars) included.
    validator.as          Deterministic validate_mxml: Limits,
                          RuntimeConfig invariants, CommandDecl
                          signatures, TaskDecl dependencies
                          (unknown command, self-dep, cycle).
    codegen.as            MXML-to-ActionScript lowering. Emits
                          deterministic .as execution handlers with
                          two-way state bindings ({expr}), a typed
                          dispatch table, and a static linear-memory
                          layout.
    runtime.as            Standalone entrypoint:
                          parse -> validate -> lower.
    Makefile              make build / make test / make verify-reject.
    examples/
      basic-example.mxml      One command, one task.
      parallel-example.mxml   Three tasks, t3 depends on t1 and t2.
    tests/
      run.js              Node harness. Drives the .wasm, checks
                          every document field, the SHA-256 hash,
                          codegen determinism, and error codes.
      valid/              Valid fixtures + .expected.json
                          (Python baseline).
      invalid/            21 negative fixtures, one per error code.
```

## Inventory

| File | Lines | What it is |
|------|------:|------------|
| `mxml/parser.as` | 1084 | Strict MXML lexer/parser + SHA-256 |
| `mxml/codegen.as` | 189 | MXML-to-ActionScript lowering |
| `mxml/tests/run.js` | 175 | Node test harness |
| `mxml/schema.as` | 134 | Document model, error codes, bounds, layout |
| `mxml/validator.as` | 81 | validate_mxml |
| `mxml/Makefile` | 51 | build / test / verify-reject |
| `mxml/runtime.as` | 47 | Standalone entrypoint |
| `README.md` | — | This file |
| `LICENSE` | 5 | SL-AGPL3-001 identifier |

## Measured results

Verified by real runs (not simulated). Reproduce with
`cd mxml && make test && make verify-reject`.

| Check | Result |
|-------|--------|
| `make test` (valid fixtures) | **2/2 PASS** |
| `make verify-reject` (negative fixtures) | **21/21 PASS** |
| `build/mxml.wasm` size | **27,273 bytes** |
| `basic-example` raw_hash | `d3bce5db27695c79f913d95dd2d5aa8d` |
| `parallel-example` raw_hash | `d574d0bddaa9664740148c0df77d86db` |
| `basic-example` codegen output | 786 bytes, deterministic |
| `parallel-example` codegen output | 1104 bytes, deterministic |
| Python files in the repo | **0** |
| `.ts` files in the repo | **0** |
| `package.json` / `node_modules` | **0** |
| CI YAML workflows | **0** |

The hashes match the Python `hashlib.sha256(source).hexdigest()[:32]`
for the same bytes exactly. The `.as` SHA-256 reproduces the
Python baseline bit for bit.

## Compiled output

The compiled module is committed, so the pipeline can be used
without building. `mxml/build/mxml.wasm` is the binary and
`mxml/build/mxml.wat` is the same module in WebAssembly text
form, readable without a disassembler.

To run a document against the committed binary:

```
cd mxml
node tests/run.js --wasm build/mxml.wasm --fixtures tests/valid
```

Rebuild both outputs from source with `make build`. The staged
`.ts` files under `build/stage/` are scratch and are never
committed.

## Error codes

Every failure carries an exact code and the byte offset where it
failed. The 21 negative fixtures in `mxml/tests/invalid/` each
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

## Grammar

Extracted from the Python implementation (`__init__.py`,
`parser.py`, `schema.py`, `validator.py`), which was the source
of truth and was deleted after the `.as` replacement passed all
parity tests.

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
make verify-reject  # 21 negative fixtures, exact error codes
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

The document, element pools, SHA-256 scratch, and codegen scratch
are allocated once at module load and reset per parse. There is
zero per-parse allocation, so the heap never grows into the
buffers.

## Parity

The Python implementation was the source of truth. It was deleted
only after the `.as` replacement passed all parity tests: the two
valid fixtures reproduce the Python field values and SHA-256
hashes exactly, and the 21 negative fixtures each fail with the
exact error code the Python error conditions map to.

## License

SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

Every source file carries that header. See `LICENSE`.

# constraint-harness

MXML: a declarative control and contract language, rebuilt as a
zero-dependency MXML → ActionScript/AssemblyScript → WebAssembly
execution pipeline. Zero Python. Zero npm/pip/crates.io dependencies
in this repo. Zero external XML/DOM libraries. Zero silent auto-repair
on malformed markup.

## License

SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

Every source file carries that header. See `LICENSE`.

## Layout

```
constraint-harness/
  mxml/
    schema.as      Strongly typed document model (MXMLDocument,
                   RuntimeConfig, Limits, CommandDecl, TaskDecl).
                   Fixed-size static buffers, explicit bounds, no GC.
    parser.as      Strict single-pass lexer/parser over raw byte
                   slices (ptr, len). Fails immediately with an
                   explicit error code and byte offset. Never repairs.
                   SHA-256 raw_hash (first 32 hex chars) included.
    validator.as   Deterministic validate_mxml: Limits, RuntimeConfig
                   invariants, CommandDecl signatures, TaskDecl
                   dependencies (unknown command, self-dep, cycle).
    codegen.as     MXML-to-ActionScript lowering. Emits deterministic
                   .as execution handlers with two-way state bindings
                   ({expr}), a typed dispatch table, and a static
                   linear-memory layout.
    runtime.as     Standalone entrypoint: parse -> validate -> lower.
    Makefile       make build / make test / make verify-reject.
    examples/      basic-example.mxml, parallel-example.mxml.
    tests/
      run.js       Node harness (drives the .wasm, checks fields,
                   hash, codegen determinism, and error codes).
      valid/       Valid fixtures + .expected.json (Python baseline).
      invalid/     21 negative fixtures, one per error code.
```

## Error codes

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

## Grammar (extracted from the Python implementation)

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
  `id` and `type` are required. `isolation` defaults to `none` and
  must be `none` or `process`. `version` defaults to `1.0`.
  Duplicate `id` is an error. At least one command is required.
- `<tasks>`: `<task id command [depends_on] [revision_limit]>`.
  `id` and `command` are required. `depends_on` is comma-separated
  (trimmed, empty entries dropped). `revision_limit` is an integer
  attribute (negatives are stored, mirroring Python `int(rev)`).
  Duplicate `id` is an error. At least one task is required.
  Task body: `<input>` children (each grandchild is a key/value
  pair) and direct key/value children. A child `<depends_on>`
  element is ignored (depends come from the attribute). Later
  entries overwrite earlier ones with the same key.
- Unknown elements are rejected (E_UNKNOWN_TAG). This is stricter
  than the Python `ElementTree` version, which ignored them.

## Build

The toolchain is `asc` (AssemblyScript 0.27.30). It is installed
once into a scratch deps dir OUTSIDE this repo
(`~/workspace/.tools/mxml-asc`), mirroring the wasm-agpl pattern.
The repo itself has no `package.json`, no `node_modules`, no
lockfiles, and no CI YAML. The `.as` sources are staged as `.ts`
in `build/stage/` because `asc` appends `.ts` to its entry file;
no `.ts` file is ever committed.

```
cd mxml
make build          # compile .as -> build/mxml.wasm
make test           # valid fixtures, parity vs the Python baseline
make verify-reject  # 21 negative fixtures, exact error codes
```

## Memory layout

The `.wasm` uses `--runtime stub` (no GC) and `--initialMemory 4`.
All buffers sit above 64 KiB, clear of the static data segment and
the heap:

| Region | Address | Size |
|--------|---------|------|
| string pool | 65536 | 4096 |
| result struct | 69632 | 20 |
| input (MXML source) | 73728 | 32768 |
| codegen output | 106496 | 16384 |

The document, element pools, SHA-256 scratch, and codegen scratch
are allocated once at module load and reset per parse. There is
zero per-parse allocation, so the heap never grows into the buffers.

## Parity

The Python implementation (`__init__.py`, `parser.py`, `schema.py`,
`validator.py`) was the source of truth. It was deleted after the
`.as` replacement passed all parity tests. The valid fixtures'
`hash` values are the Python `hashlib.sha256(source).hexdigest()[:32]`
for the same bytes, and the `.as` SHA-256 reproduces them exactly.

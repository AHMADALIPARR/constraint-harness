Copyright (C) 2026 AHMADALIPARR
SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

# Constraint IR instruction set

The constraint IR is the ABI between the compiler (`mxml/`) and the
deterministic VM (`vm/`). It is a self-contained blob: a header, an
instruction stream, and a string pool. It carries no dependency on
the document's own string pool. Defined in `mxml/ir.as`; the VM-side
decode is in `vm/instructions.as`.

## Blob layout

The blob is written at `IR_PTR` (122880) by `emitIR` and bounded by
`IR_MAX_SIZE` (32768 bytes). Exceeding the bound is `E_IR`.

```
+0              +4              +8              +12             +16
+---------------+---------------+---------------+---------------+
| magic "MIR1"  | version = 1   | instrCount    | poolLen       |
+---------------+---------------+---------------+---------------+
| instruction 0 (24 bytes)                                      |
+---------------------------------------------------------------+
| instruction 1 (24 bytes)                                      |
+---------------------------------------------------------------+
| ...                                                           |
+---------------------------------------------------------------+
| string pool (poolLen bytes)                                   |
+---------------------------------------------------------------+
```

Header fields (all little-endian `i32`):

| Offset | Field | Value |
|-------:|-------|-------|
| +0 | magic | `0x4D495231` — the ASCII bytes `MIR1` |
| +4 | version | `1` |
| +8 | instrCount | number of instructions in the stream |
| +12 | poolLen | number of bytes in the string pool |

The string pool starts at `+16 + instrCount * 24`. Pool references
are `(poolOffset, poolLen)` pairs relative to the pool start.

## Instruction format

Every instruction is 24 bytes:

```
+0  opcode  u8
+1  flags   u8, reserved, always 0
+2  reserved u8
+3  reserved u8
+4  A       i32
+8  B       i32
+12 C       i32
+16 D       i32
+20 E       i32
```

## Opcodes

| Op | Name | A | B | C | D | E | Meaning |
|---:|------|---|---|---|---|---|---------|
| 1 | ADMIT | taskIdx | — | — | — | — | Authorize a validated task. |
| 2 | REJECT | taskIdx | errorCode | — | — | — | Reject an invalid task. |
| 3 | ASSERT | axiomPoolOff | axiomPoolLen | — | — | — | Evaluate a constitutional predicate. |
| 4 | DEPEND | taskIdx | depTaskIdx | — | — | — | Declare a prerequisite. |
| 5 | BIND | taskIdx | keyOff | keyLen | valOff | valLen | Bind a task input (key and value are pool-relative). |
| 6 | RESERVE | taskIdx | workers | toolCalls | — | — | Reserve budget. |
| 7 | RELEASE | taskIdx | — | — | — | — | Release budget. |
| 8 | DISPATCH | taskIdx | commandIdx | — | — | — | Invoke an authorized handler. |
| 9 | VERIFY | taskIdx | — | — | — | — | Validate a result. |
| 10 | SEAL | hashPoolOff | hashLen | — | — | — | Record artifact integrity (the document hash). |
| 11 | HALT | — | — | — | — | — | Terminate the computation. |

`REJECT` is never emitted by the compiler. The VM records it in the
evidence ledger when it rejects a task (budget, expression, or
constitution failure).

## Emission order

`emitIR` (`mxml/ir.as`) lowers a validated document in two passes.
The counting pass fixes the pool start before any byte is written,
because the pool sits after the instruction stream and its position
depends on the final instruction count. Then it emits, in order:

1. `SEAL` — the document `raw_hash`, first.
2. `ASSERT` — one per constitutional axiom, in declaration order.
3. Per task, in declaration order:
   - `DEPEND` — one per prerequisite.
   - `BIND` — one per input entry.
   - `RESERVE` — one worker slot and one tool call per task.
   - `ADMIT` — authorize the task.
   - `DISPATCH` — invoke the authorized handler (by command index).
   - `VERIFY` — validate the result.
   - `RELEASE` — free the budget.
4. `HALT` — terminate the computation.

The IR declares the dependency graph; it does not impose an
execution order. The VM's scheduler reorders execution
topologically. For `parallel-example` the blob is 733 bytes with 25
instructions and a 117-byte pool: `SEAL`, 3 `ASSERT`s, three
per-task groups (t3 carries two `DEPEND`s, to t1 and t2), then
`HALT`.

Per-task instruction count is `depCount + inputCount + 5`
(`RESERVE`, `ADMIT`, `DISPATCH`, `VERIFY`, `RELEASE`). The pool
holds the document hash, every axiom ref, and every input key and
value.

## Validation

`validateIR(blobPtr, blobLen)` (`mxml/ir.as`, re-exported by the VM
as `validateBlob` in `vm/instructions.as`) returns `E_OK` or `E_IR`.
It checks, in order:

- The blob is at least 16 bytes (the header).
- Magic is `0x4D495231` and version is `1`.
- `instrCount` and `poolLen` are non-negative.
- `blobLen` is exactly `16 + instrCount * 24 + poolLen`.
- Every opcode is in the range 1–11.
- Every pool reference is in range: for `ASSERT` and `SEAL`,
  `(A, B)`; for `BIND`, `(B, C)` and `(D, E)`. Offsets and lengths
  must be non-negative and `off + len` must not exceed `poolLen`.

The VM calls `validateBlob` again on load (`loadIR`), so a blob that
fails validation never executes.

## Expression bytecode

`BIND` values that are `{expr}` bindings carry the expression source
text in the pool. The VM compiles it at run time
(`vm/expressions_eval.as`, same grammar and bytecode as
`mxml/expressions.as`): a postfix stream evaluated with a value
stack.

| Bytecode | Code | Layout | Meaning |
|---------:|-----:|--------|---------|
| PUSH_INT | 1 | value `i32` | push an integer literal |
| PUSH_STR | 2 | `u16` len + bytes | push a string literal |
| PUSH_BOOL | 3 | `u8` value | push a boolean literal |
| PUSH_IDENT | 4 | `u16` len + bytes | push an identifier (dotted path, resolved by the VM) |
| ADD | 10 | — | integer addition |
| SUB | 11 | — | integer subtraction |
| MUL | 12 | — | integer multiplication |
| DIV | 13 | — | integer division (divisor 0 is `E_EXPR`) |
| MOD | 14 | — | integer remainder (divisor 0 is `E_EXPR`) |
| EQ | 15 | — | equal |
| NE | 16 | — | not equal |
| LT | 17 | — | less than |
| GT | 18 | — | greater than |
| LE | 19 | — | less or equal |
| GE | 20 | — | greater or equal |
| AND | 21 | — | boolean and |
| OR | 22 | — | boolean or |
| NOT | 23 | — | boolean not |
| NEG | 24 | — | integer negation |

Arithmetic is checked with `i64` intermediates; overflow is
`E_EXPR`. Identifiers resolve against the current task's bindings
and `limits.*` (the five limits stored by `setLimits`). A runtime
type mismatch is `E_EXPR`. The compiler (`mxml/expressions.as`)
type-checks the same grammar at compile time with types `INT`,
`STR`, `BOOL`; an identifier has unknown type at compile time and
is enforced by the VM at run time.

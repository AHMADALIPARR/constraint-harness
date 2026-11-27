// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Node test harness for the deterministic constraint VM.
// Loads mxml/build/mxml.wasm and vm/build/vm.wasm. For each valid
// fixture it runs the mxml compiler, feeds the real IR bytes it emits
// into the VM, and checks: topological order respects every DEPEND,
// all tasks end DONE, the ledger has one entry per event and its
// hash chain verifies, the trace has one entry per state transition,
// the expr-example binding evaluates to 7, and deterministic replay
// reproduces the ledger (and rejects a tampered ledger).
// Hand-built negative IR blobs (cycle, budget, unknown dep, bad
// expression, failed assertion) check the VM's error paths.
// Usage: node tests/run.js --mxml-wasm ../mxml/build/mxml.wasm
//          --vm-wasm build/vm.wasm --fixtures ../mxml/tests/valid

const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

function parseArgs(argv) {
  const out = { mxmlWasm: null, vmWasm: null, fixtures: null };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--mxml-wasm') out.mxmlWasm = argv[++i];
    else if (argv[i] === '--vm-wasm') out.vmWasm = argv[++i];
    else if (argv[i] === '--fixtures') out.fixtures = argv[++i];
  }
  if (!out.mxmlWasm || !out.vmWasm || !out.fixtures) {
    console.error('usage: node tests/run.js --mxml-wasm <wasm> --vm-wasm <wasm> --fixtures <dir>');
    process.exit(2);
  }
  return out;
}

// Error codes (must match mxml/schema.as).
const E = {
  OK: 0, CYCLE: 21, UNKNOWN_DEP: 22, EXPR: 24, BUDGET: 25, IR: 26, VM: 27, STATE: 28, REPLAY: 29,
};
const ST = { PENDING: 0, ADMITTED: 1, RUNNING: 2, DONE: 3, REJECTED: 4 };
const OP = {
  ADMIT: 1, REJECT: 2, ASSERT: 3, DEPEND: 4, BIND: 5, RESERVE: 6,
  RELEASE: 7, DISPATCH: 8, VERIFY: 9, SEAL: 10, HALT: 11,
};

async function loadWasm(file) {
  const bytes = fs.readFileSync(file);
  const { instance } = await WebAssembly.instantiate(bytes, {
    env: {
      abort: (msg, file, line, col) => {
        throw new Error(`wasm abort: msg=${msg} file=${file} line=${line} col=${col}`);
      },
    },
  });
  return instance.exports;
}

// Build an IR blob: header + instructions + pool.
// instrs: array of [op, a, b, c, d, e]. pool: Buffer.
function buildIR(instrs, pool) {
  const header = Buffer.alloc(16);
  header.writeUInt32LE(0x4D495231, 0); // "MIR1"
  header.writeUInt32LE(1, 4);
  header.writeUInt32LE(instrs.length, 8);
  header.writeUInt32LE(pool.length, 12);
  const body = Buffer.alloc(instrs.length * 24);
  instrs.forEach((ins, i) => {
    const p = i * 24;
    body.writeUInt8(ins[0], p);
    body.writeUInt8(0, p + 1);
    body.writeUInt8(0, p + 2);
    body.writeUInt8(0, p + 3);
    body.writeInt32LE(ins[1], p + 4);
    body.writeInt32LE(ins[2], p + 8);
    body.writeInt32LE(ins[3], p + 12);
    body.writeInt32LE(ins[4], p + 16);
    body.writeInt32LE(ins[5], p + 20);
  });
  return Buffer.concat([header, body, pool]);
}

// String pool builder: add(str) returns {off, len} (pool-relative).
function poolBuilder() {
  const parts = [];
  let len = 0;
  return {
    add(str) {
      const b = Buffer.from(str, 'utf8');
      const off = len;
      parts.push(b);
      len += b.length;
      return { off, len: b.length };
    },
    bytes() { return Buffer.concat(parts); },
  };
}

// Verify a ledger's hash chain. Returns null when valid, or an error
// string. Entry (80 bytes): seq u32, tick u32, op u8, taskIdx i32,
// prevHash 32 bytes, entryHash 32 ASCII hex chars.
// entryHash = first 32 hex chars of SHA-256(prevHash || seq || tick
// || opcode || taskIdx).
function verifyLedgerChain(vm) {
  const buf = Buffer.from(vm.memory.buffer);
  const ptr = vm.getLedgerPtr();
  const len = vm.getLedgerLen();
  if (len % 80 !== 0) return `ledger length ${len} is not a multiple of 80`;
  const count = len / 80;
  for (let i = 0; i < count; i++) {
    const p = ptr + i * 80;
    const seq = buf.readUInt32LE(p);
    const tick = buf.readUInt32LE(p + 4);
    const op = buf.readUInt8(p + 8);
    const taskIdx = buf.readInt32LE(p + 12);
    const prevHash = buf.slice(p + 16, p + 48);
    const entryHash = buf.slice(p + 48, p + 80).toString('utf8');
    if (seq !== i) return `entry ${i}: seq ${seq} != ${i}`;
    if (i === 0) {
      if (!prevHash.equals(Buffer.alloc(32))) return 'entry 0: prevHash is not zero';
    } else {
      const prevEntryHash = buf.slice(ptr + (i - 1) * 80 + 48, ptr + (i - 1) * 80 + 80);
      if (!prevHash.equals(prevEntryHash)) return `entry ${i}: prevHash does not match entry ${i - 1} hash`;
    }
    const pre = Buffer.alloc(45);
    prevHash.copy(pre, 0);
    pre.writeUInt32LE(seq, 32);
    pre.writeUInt32LE(tick, 36);
    pre.writeUInt8(op, 40);
    pre.writeInt32LE(taskIdx, 41);
    const want = crypto.createHash('sha256').update(pre).digest('hex').slice(0, 32);
    if (entryHash !== want) return `entry ${i}: entryHash ${entryHash} != ${want}`;
  }
  return null;
}

// Parse DEPEND instructions out of an IR blob (for order checks).
function irDepends(ir) {
  const count = ir.readUInt32LE(8);
  const deps = [];
  for (let i = 0; i < count; i++) {
    const p = 16 + i * 24;
    if (ir.readUInt8(p) === OP.DEPEND) {
      deps.push([ir.readInt32LE(p + 4), ir.readInt32LE(p + 8)]);
    }
  }
  return deps;
}

async function main() {
  const args = parseArgs(process.argv.slice(2));
  const mxml = await loadWasm(args.mxmlWasm);
  const vm = await loadWasm(args.vmWasm);
  const vmMem = () => new Uint8Array(vm.memory.buffer);
  const mxmlMem = () => new Uint8Array(mxml.memory.buffer);
  let failures = 0;
  const fail = (msg) => { console.error(`FAIL ${msg}`); failures++; };
  const pass = (msg) => { console.log(`PASS ${msg}`); };

  // Run the VM on an IR blob with the given limits. Returns the
  // run() code (or the loadIR code when loading failed).
  function runVM(irBytes, limits) {
    vmMem().set(irBytes, vm.getInputPtr());
    vm.setLimits(
      limits.max_workers, limits.max_revisions, limits.timeout_seconds,
      limits.max_tasks, limits.max_tool_calls,
    );
    const lc = vm.loadIR(vm.getInputPtr(), irBytes.length);
    if (lc !== E.OK) return lc;
    return vm.run();
  }

  // --- Valid fixtures: real IR from the mxml compiler. ---
  const dir = args.fixtures;
  const files = fs.readdirSync(dir).filter((f) => f.endsWith('.mxml')).sort();
  for (const file of files) {
    const base = file.replace(/\.mxml$/, '');
    const src = fs.readFileSync(path.join(dir, file));
    const expected = JSON.parse(fs.readFileSync(path.join(dir, base + '.expected.json'), 'utf8'));
    mxmlMem().set(src, mxml.getInputPtr());
    let code;
    try {
      code = mxml.run(src.length);
    } catch (e) {
      fail(`${file}: mxml compiler threw: ${e.message}`);
      continue;
    }
    if (code !== E.OK) {
      fail(`${file}: mxml compiler returned ${code}, expected E_OK`);
      continue;
    }
    const irLen = mxml.getIRLen();
    const irBytes = Buffer.from(mxmlMem().slice(mxml.getIRPtr(), mxml.getIRPtr() + irLen));
    const limits = {
      max_workers: mxml.getMaxWorkers(),
      max_revisions: mxml.getMaxRevisions(),
      timeout_seconds: mxml.getTimeoutSeconds(),
      max_tasks: mxml.getMaxTasks(),
      max_tool_calls: mxml.getMaxToolCalls(),
    };
    let rc;
    try {
      rc = runVM(irBytes, limits);
    } catch (e) {
      fail(`${file}: vm threw: ${e.message}`);
      continue;
    }
    if (rc !== E.OK) {
      fail(`${file}: vm run() returned ${rc}, expected E_OK (result ${vm.getResultCode()})`);
      continue;
    }
    const problems = [];
    const taskCount = expected.tasks.length;
    if (vm.getTaskCount() !== taskCount) problems.push(`taskCount ${vm.getTaskCount()} != ${taskCount}`);
    // All tasks end DONE.
    for (let i = 0; i < taskCount; i++) {
      if (vm.getTaskState(i) !== ST.DONE) problems.push(`task ${i} state ${vm.getTaskState(i)} != DONE`);
    }
    // Topological order: every task index exactly once, and every
    // DEPEND (u depends on v) has v before u.
    const orderLen = vm.getOrderLen();
    if (orderLen !== taskCount) problems.push(`order length ${orderLen} != ${taskCount}`);
    const order = Array.from({ length: orderLen }, (_, i) => vm.getOrderAt(i));
    const pos = new Map(order.map((t, i) => [t, i]));
    if (new Set(order).size !== taskCount) problems.push(`order ${order} repeats or misses a task`);
    for (const [u, v] of irDepends(irBytes)) {
      if (pos.get(u) <= pos.get(v)) problems.push(`order violates DEPEND: task ${u} at ${pos.get(u)} before dep ${v} at ${pos.get(v)}`);
    }
    if (base === 'parallel-example' && order[order.length - 1] !== 2) {
      problems.push(`parallel-example: t3 (index 2) is not last in order ${order}`);
    }
    // Ledger: one entry per event, hash chain verifies.
    const wantLedger = 1 + (expected.axioms || []).length + 5 * taskCount + 1;
    if (vm.getLedgerCount() !== wantLedger) {
      problems.push(`ledger count ${vm.getLedgerCount()} != ${wantLedger}`);
    }
    const chainErr = verifyLedgerChain(vm);
    if (chainErr) problems.push(`ledger chain: ${chainErr}`);
    // Trace: one entry per state transition (3 per task).
    if (vm.getTraceCount() !== 3 * taskCount) {
      problems.push(`trace count ${vm.getTraceCount()} != ${3 * taskCount}`);
    }
    // Expression fixture: {1 + 2 * 3} evaluates to 7 (INT).
    if (base === 'expr-example') {
      if (vm.getEvalType() !== 1) problems.push(`expr type ${vm.getEvalType()} != INT(1)`);
      if (vm.getEvalInt() !== 7) problems.push(`expr value ${vm.getEvalInt()} != 7`);
      if (vm.getBindingCount() !== 1) problems.push(`binding count ${vm.getBindingCount()} != 1`);
    }
    if (problems.length > 0) {
      fail(`${file}: ${problems.join('; ')}`);
      continue;
    }
    pass(`${file}: vm E_OK, order [${order}], ${taskCount} task(s) DONE, ledger ${vm.getLedgerCount()} entries (chain OK), trace ${vm.getTraceCount()} entries`);
    // Deterministic replay: the recorded final entry must reproduce.
    const ledgerBytes = Buffer.from(vmMem().slice(vm.getLedgerPtr(), vm.getLedgerPtr() + vm.getLedgerLen()));
    const lastEntry = ledgerBytes.slice(ledgerBytes.length - 80);
    vmMem().set(lastEntry, vm.getReplayPtr());
    let rpc;
    try {
      rpc = vm.replay(vm.getInputPtr(), irBytes.length, vm.getReplayPtr(), 80);
    } catch (e) {
      fail(`${file}: replay threw: ${e.message}`);
      continue;
    }
    if (rpc !== E.OK) {
      fail(`${file}: replay returned ${rpc}, expected E_OK`);
      continue;
    }
    pass(`${file}: replay E_OK (ledger reproduced)`);
    // Tampered replay: flip one byte of the recorded final hash.
    const tampered = Buffer.from(lastEntry);
    tampered[48] ^= 0x01;
    vmMem().set(tampered, vm.getReplayPtr());
    let trc;
    try {
      trc = vm.replay(vm.getInputPtr(), irBytes.length, vm.getReplayPtr(), 80);
    } catch (e) {
      fail(`${file}: tampered replay threw: ${e.message}`);
      continue;
    }
    if (trc !== E.REPLAY) {
      fail(`${file}: tampered replay returned ${trc}, expected E_REPLAY (${E.REPLAY})`);
      continue;
    }
    pass(`${file}: tampered replay rejected with E_REPLAY`);
  }

  // --- Hand-built negative IR blobs. ---
  const generous = {
    max_workers: 4, max_revisions: 1, timeout_seconds: 30,
    max_tasks: 256, max_tool_calls: 64,
  };
  function taskInstrs(t) {
    return [
      [OP.RESERVE, t, 1, 1, 0, 0],
      [OP.ADMIT, t, 0, 0, 0, 0],
      [OP.DISPATCH, t, 0, 0, 0, 0],
      [OP.VERIFY, t, 0, 0, 0, 0],
      [OP.RELEASE, t, 0, 0, 0, 0],
    ];
  }

  // Cycle: t0 depends on t1 and t1 depends on t0.
  {
    const pb = poolBuilder();
    const hash = pb.add('ab');
    const ir = buildIR([
      [OP.SEAL, hash.off, hash.len, 0, 0, 0],
      [OP.DEPEND, 0, 1, 0, 0, 0],
      [OP.DEPEND, 1, 0, 0, 0, 0],
      ...taskInstrs(0),
      ...taskInstrs(1),
      [OP.HALT, 0, 0, 0, 0, 0],
    ], pb.bytes());
    const rc = runVM(ir, generous);
    if (rc === E.CYCLE) pass('cycle: rejected with E_CYCLE');
    else fail(`cycle: expected E_CYCLE (${E.CYCLE}), got ${rc}`);
  }

  // Budget: one task reserves 2 workers with max_workers=1.
  {
    const pb = poolBuilder();
    const hash = pb.add('ab');
    const ir = buildIR([
      [OP.SEAL, hash.off, hash.len, 0, 0, 0],
      [OP.RESERVE, 0, 2, 1, 0, 0],
      [OP.ADMIT, 0, 0, 0, 0, 0],
      [OP.DISPATCH, 0, 0, 0, 0, 0],
      [OP.VERIFY, 0, 0, 0, 0, 0],
      [OP.RELEASE, 0, 0, 0, 0, 0],
      [OP.HALT, 0, 0, 0, 0, 0],
    ], pb.bytes());
    const rc = runVM(ir, { ...generous, max_workers: 1 });
    if (rc === E.BUDGET && vm.getTaskState(0) === ST.REJECTED) {
      pass('budget: RESERVE rejected with E_BUDGET, task REJECTED');
    } else {
      fail(`budget: expected E_BUDGET (${E.BUDGET}) + REJECTED, got ${rc} + state ${vm.getTaskState(0)}`);
    }
  }

  // Unknown dependency: t0 depends on task 99 (out of range).
  {
    const pb = poolBuilder();
    const hash = pb.add('ab');
    const ir = buildIR([
      [OP.SEAL, hash.off, hash.len, 0, 0, 0],
      [OP.DEPEND, 0, 99, 0, 0, 0],
      ...taskInstrs(0),
      ...taskInstrs(1),
      [OP.HALT, 0, 0, 0, 0, 0],
    ], pb.bytes());
    const rc = runVM(ir, generous);
    if (rc === E.UNKNOWN_DEP) pass('unknown-dep: rejected with E_UNKNOWN_DEP');
    else fail(`unknown-dep: expected E_UNKNOWN_DEP (${E.UNKNOWN_DEP}), got ${rc}`);
  }

  // Bad expression: BIND value {1 / 0} (division by zero).
  {
    const pb = poolBuilder();
    const hash = pb.add('ab');
    const key = pb.add('code');
    const val = pb.add('{1 / 0}');
    const ir = buildIR([
      [OP.SEAL, hash.off, hash.len, 0, 0, 0],
      [OP.BIND, 0, key.off, key.len, val.off, val.len],
      ...taskInstrs(0),
      [OP.HALT, 0, 0, 0, 0, 0],
    ], pb.bytes());
    const rc = runVM(ir, generous);
    if (rc === E.EXPR && vm.getTaskState(0) === ST.REJECTED) {
      pass('bad-expr: {1 / 0} rejected with E_EXPR, task REJECTED');
    } else {
      fail(`bad-expr: expected E_EXPR (${E.EXPR}) + REJECTED, got ${rc} + state ${vm.getTaskState(0)}`);
    }
  }

  // Failed assertion: ASSERT with an empty axiom ref.
  {
    const pb = poolBuilder();
    const hash = pb.add('ab');
    const ir = buildIR([
      [OP.SEAL, hash.off, hash.len, 0, 0, 0],
      [OP.ASSERT, 0, 0, 0, 0, 0],
      ...taskInstrs(0),
      [OP.HALT, 0, 0, 0, 0, 0],
    ], pb.bytes());
    const rc = runVM(ir, generous);
    if (rc === E.VM && vm.getFailingAxiomLen() === 0) {
      pass('bad-assert: empty axiom rejected with E_VM, failing axiom len 0');
    } else {
      fail(`bad-assert: expected E_VM (${E.VM}) + failing len 0, got ${rc} + len ${vm.getFailingAxiomLen()}`);
    }
  }

  if (failures > 0) {
    console.error(`${failures} failure(s)`);
    process.exit(1);
  }
  console.log('all vm tests passed');
}

main().catch((e) => {
  console.error(`harness error: ${e.message}`);
  process.exit(1);
});

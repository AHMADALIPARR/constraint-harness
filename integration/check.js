// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Integration check: end-to-end on mxml/tests/valid/parallel-example.mxml.
// One flow, one process: compile with mxml.wasm, run the real IR bytes
// in vm.wasm, verify the ledger hash chain with Node's crypto, replay
// the IR and compare the final ledger hash. Prints machine-readable
// lines (VM_ORDER, LEDGER_FINAL_HASH, REPLAY) for run.sh to cross-check
// against the ASP solve. Exits non-zero on any mismatch.
// Usage: node check.js [--mxml <file>] [--vm <file>]
//   Defaults: ../mxml/build/mxml.wasm, ../vm/build/vm.wasm.

const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const E = { OK: 0, REPLAY: 29 };
const ST = { DONE: 3 };
const OP = {
  ADMIT: 1, REJECT: 2, ASSERT: 3, DEPEND: 4, BIND: 5, RESERVE: 6,
  RELEASE: 7, DISPATCH: 8, VERIFY: 9, SEAL: 10, HALT: 11,
};

function parseArgs(argv) {
  const out = {
    mxmlWasm: path.join(__dirname, '..', 'mxml', 'build', 'mxml.wasm'),
    vmWasm: path.join(__dirname, '..', 'vm', 'build', 'vm.wasm'),
    doc: path.join(__dirname, '..', 'mxml', 'tests', 'valid', 'parallel-example.mxml'),
  };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--mxml') out.mxmlWasm = argv[++i];
    else if (argv[i] === '--vm') out.vmWasm = argv[++i];
    else if (argv[i] === '--doc') out.doc = argv[++i];
  }
  return out;
}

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

async function main() {
  const args = parseArgs(process.argv.slice(2));
  const failures = [];
  const fail = (msg) => { console.error(`FAIL ${msg}`); failures.push(msg); };
  const pass = (msg) => { console.log(`PASS ${msg}`); };

  const mxml = await loadWasm(args.mxmlWasm);
  const vm = await loadWasm(args.vmWasm);
  const vmMem = () => new Uint8Array(vm.memory.buffer);
  const mxmlMem = () => new Uint8Array(mxml.memory.buffer);

  // (a) Compile the document with mxml.wasm.
  const src = fs.readFileSync(args.doc);
  mxmlMem().set(src, mxml.getInputPtr());
  const code = mxml.run(src.length);
  if (code !== E.OK) {
    fail(`compile: mxml.run returned ${code} (stage ${mxml.getDiagStage()}, offset ${mxml.getDiagOffset()})`);
    process.exit(1);
  }
  const irLen = mxml.getIRLen();
  const irBytes = Buffer.from(mxmlMem().slice(mxml.getIRPtr(), mxml.getIRPtr() + irLen));
  // IR header sanity: magic "MIR1", version 1, exact blob length.
  if (irBytes.readUInt32LE(0) !== 0x4D495231) fail('compile: IR magic is not MIR1');
  if (irBytes.readUInt32LE(4) !== 1) fail('compile: IR version is not 1');
  const instrCount = irBytes.readUInt32LE(8);
  const poolLen = irBytes.readUInt32LE(12);
  if (irLen !== 16 + instrCount * 24 + poolLen) {
    fail(`compile: IR length ${irLen} != 16 + ${instrCount}*24 + ${poolLen}`);
  }
  if (failures.length > 0) process.exit(1);
  pass(`compile: ${path.basename(args.doc)} -> IR ${irLen} bytes, ${instrCount} instructions, pool ${poolLen} bytes`);
  // The document raw_hash lives in the string pool at POOL_PTR + hashOff.
  const POOL_PTR = 65536; // must match mxml/schema.as POOL_PTR
  console.log(`IR_HASH=${Buffer.from(mxmlMem().slice(POOL_PTR + mxml.getHashOff(), POOL_PTR + mxml.getHashOff() + mxml.getHashLen())).toString('utf8')}`);

  // (b) Run the real IR bytes in vm.wasm.
  const limits = {
    max_workers: mxml.getMaxWorkers(),
    max_revisions: mxml.getMaxRevisions(),
    timeout_seconds: mxml.getTimeoutSeconds(),
    max_tasks: mxml.getMaxTasks(),
    max_tool_calls: mxml.getMaxToolCalls(),
  };
  vmMem().set(irBytes, vm.getInputPtr());
  vm.setLimits(limits.max_workers, limits.max_revisions, limits.timeout_seconds, limits.max_tasks, limits.max_tool_calls);
  const lc = vm.loadIR(vm.getInputPtr(), irBytes.length);
  if (lc !== E.OK) {
    fail(`vm: loadIR returned ${lc}`);
    process.exit(1);
  }
  const rc = vm.run();
  if (rc !== E.OK) {
    fail(`vm: run() returned ${rc} (result ${vm.getResultCode()})`);
    process.exit(1);
  }
  const taskCount = vm.getTaskCount();
  if (taskCount !== 3) fail(`vm: taskCount ${taskCount} != 3`);
  for (let i = 0; i < taskCount; i++) {
    if (vm.getTaskState(i) !== ST.DONE) fail(`vm: task ${i} state ${vm.getTaskState(i)} != DONE(3)`);
  }
  const orderLen = vm.getOrderLen();
  const order = Array.from({ length: orderLen }, (_, i) => vm.getOrderAt(i));
  if (orderLen !== 3 || order.join(',') !== '0,1,2') {
    fail(`vm: order [${order}] != [0,1,2]`);
  }
  // Ledger: 1 SEAL + 3 ASSERT + 5 per task x 3 + 1 HALT = 20.
  if (vm.getLedgerCount() !== 20) fail(`vm: ledger count ${vm.getLedgerCount()} != 20`);
  const chainErr = verifyLedgerChain(vm);
  if (chainErr) fail(`vm: ledger chain: ${chainErr}`);
  if (vm.getTraceCount() !== 9) fail(`vm: trace count ${vm.getTraceCount()} != 9`);
  if (failures.length > 0) process.exit(1);
  pass(`vm: E_OK, order [${order}], 3 tasks DONE, ledger 20 entries (chain OK), trace 9 entries`);
  console.log(`VM_ORDER=${order.join(',')}`);
  const finalHash = Buffer.from(vmMem().slice(vm.getFinalHashPtr(), vm.getFinalHashPtr() + 32)).toString('utf8');
  console.log(`LEDGER_FINAL_HASH=${finalHash}`);

  // (c) Replay: re-execute the IR and compare the final ledger hash.
  const ledgerBytes = Buffer.from(vmMem().slice(vm.getLedgerPtr(), vm.getLedgerPtr() + vm.getLedgerLen()));
  const lastEntry = ledgerBytes.slice(ledgerBytes.length - 80);
  vmMem().set(lastEntry, vm.getReplayPtr());
  const rpc = vm.replay(vm.getInputPtr(), irBytes.length, vm.getReplayPtr(), 80);
  if (rpc !== E.OK) {
    fail(`replay: returned ${rpc}, expected E_OK`);
    process.exit(1);
  }
  pass('replay: E_OK (ledger reproduced)');
  console.log('REPLAY=OK');
  const tampered = Buffer.from(lastEntry);
  tampered[48] ^= 0x01;
  vmMem().set(tampered, vm.getReplayPtr());
  const trc = vm.replay(vm.getInputPtr(), irBytes.length, vm.getReplayPtr(), 80);
  if (trc !== E.REPLAY) {
    fail(`replay: tampered replay returned ${trc}, expected E_REPLAY (${E.REPLAY})`);
    process.exit(1);
  }
  pass('replay: tampered replay rejected with E_REPLAY');

  if (failures.length > 0) process.exit(1);
  console.log('all integration wasm stages passed');
}

main().catch((e) => {
  console.error(`integration error: ${e.message}`);
  process.exit(1);
});

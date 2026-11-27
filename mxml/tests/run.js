// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Node test harness for the MXML -> WASM pipeline.
// Loads build/mxml.wasm, writes each fixture's bytes at INPUT_PTR, and
// drives parse -> validate -> codegen. Two modes:
//   --fixtures tests/valid           valid fixtures: expect E_OK (0),
//                                    then check every document field and the
//                                    SHA-256 raw_hash against the Python
//                                    baseline recorded in the .expected.json.
//   --fixtures tests/invalid --reject
//                                    negative fixtures: expect the exact
//                                    error code recorded in the .expected.json.
// Usage: node tests/run.js --wasm build/mxml.wasm --fixtures tests/valid
//        node tests/run.js --wasm build/mxml.wasm --fixtures tests/invalid --reject

const fs = require('fs');
const path = require('path');

function parseArgs(argv) {
  const out = { wasm: null, fixtures: null, reject: false };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--wasm') out.wasm = argv[++i];
    else if (argv[i] === '--fixtures') out.fixtures = argv[++i];
    else if (argv[i] === '--reject') out.reject = true;
  }
  if (!out.wasm || !out.fixtures) {
    console.error('usage: node tests/run.js --wasm <wasm> --fixtures <dir> [--reject]');
    process.exit(2);
  }
  return out;
}

// Error codes (must match schema.as).
const E = {
  OK: 0, XML: 1, WRONG_ROOT: 2, MISSING_VERSION: 3, MISSING_CHILD: 4,
  MISSING_ATTR: 5, BAD_INT: 6, NEG_INT: 7, DUP_CMD_ID: 8, DUP_TASK_ID: 9,
  BAD_ISOLATION: 10, NO_COMMAND: 11, NO_TASK: 12, BOUNDS: 13,
  UNKNOWN_TAG: 14, BAD_REVISION: 15, MAX_WORKERS: 16, TIMEOUT: 17,
  TOO_MANY_TASKS: 18, UNKNOWN_COMMAND: 19, SELF_DEP: 20, CYCLE: 21,
};

async function main() {
  const args = parseArgs(process.argv.slice(2));
  const bytes = fs.readFileSync(args.wasm);
  const { instance } = await WebAssembly.instantiate(bytes, {
    env: {
      abort: (msg, file, line, col) => {
        throw new Error(`wasm abort: msg=${msg} file=${file} line=${line} col=${col}`);
      },
    },
  });
  const ex = instance.exports;
  const mem = () => new Uint8Array(ex.memory.buffer);
  const INPUT_PTR = ex.getInputPtr();
  const CODEGEN_PTR = ex.getCodegenPtr();
  const POOL_PTR = 65536; // must match schema.as POOL_PTR

  function readSlice(off, len) {
    return Buffer.from(mem().slice(POOL_PTR + off, POOL_PTR + off + len)).toString('utf8');
  }

  const dir = args.fixtures;
  const files = fs.readdirSync(dir).filter((f) => f.endsWith('.mxml')).sort();
  if (files.length === 0) {
    console.error(`no .mxml fixtures in ${dir}`);
    process.exit(2);
  }
  let failures = 0;
  for (const file of files) {
    const base = file.replace(/\.mxml$/, '');
    const src = fs.readFileSync(path.join(dir, file));
    const expPath = path.join(dir, base + '.expected.json');
    if (!fs.existsSync(expPath)) {
      console.error(`FAIL ${file}: missing ${base}.expected.json`);
      failures++;
      continue;
    }
    const expected = JSON.parse(fs.readFileSync(expPath, 'utf8'));
    // Write the fixture bytes at INPUT_PTR.
    mem().set(src, INPUT_PTR);
    let code;
    try {
      code = ex.run(src.length);
    } catch (e) {
      console.error(`FAIL ${file}: wasm threw: ${e.message}`);
      failures++;
      continue;
    }
    if (args.reject) {
      // Negative fixture: expect the exact error code.
      const want = expected.error;
      if (code === want) {
        console.log(`PASS ${file}: rejected with code ${code} (${expected.error_name}) at offset ${ex.getErrorOffset()}`);
      } else {
        console.error(`FAIL ${file}: expected error ${want} (${expected.error_name}), got ${code}`);
        failures++;
      }
      continue;
    }
    // Valid fixture: expect E_OK, then check every field.
    if (code !== E.OK) {
      console.error(`FAIL ${file}: expected E_OK, got ${code} at offset ${ex.getErrorOffset()}`);
      failures++;
      continue;
    }
    const problems = [];
    const check = (label, got, want) => {
      if (got !== want) problems.push(`${label}: got ${JSON.stringify(got)}, want ${JSON.stringify(want)}`);
    };
    check('version', readSlice(ex.getVersionOff(), ex.getVersionLen()), expected.version);
    check('runtime', readSlice(ex.getRuntimeIdOff(), ex.getRuntimeIdLen()), expected.runtime);
    check('hash', readSlice(ex.getHashOff(), ex.getHashLen()), expected.hash);
    check('max_workers', ex.getMaxWorkers(), expected.limits.max_workers);
    check('max_revisions', ex.getMaxRevisions(), expected.limits.max_revisions);
    check('timeout_seconds', ex.getTimeoutSeconds(), expected.limits.timeout_seconds);
    check('max_tasks', ex.getMaxTasks(), expected.limits.max_tasks);
    check('max_tool_calls', ex.getMaxToolCalls(), expected.limits.max_tool_calls);
    check('axioms', Array.from({ length: ex.getAxiomCount() }, (_, i) => readSlice(ex.getAxiomOff(i), ex.getAxiomLen(i))).join(','), (expected.axioms || []).join(','));
    check('command_count', ex.getCommandCount(), expected.commands.length);
    expected.commands.forEach((c, i) => {
      check(`commands[${i}].id`, readSlice(ex.getCommandIdOff(i), ex.getCommandIdLen(i)), c.id);
      check(`commands[${i}].type`, readSlice(ex.getCommandTypeOff(i), ex.getCommandTypeLen(i)), c.type);
      check(`commands[${i}].isolation`, readSlice(ex.getCommandIsoOff(i), ex.getCommandIsoLen(i)), c.isolation);
      check(`commands[${i}].version`, readSlice(ex.getCommandVerOff(i), ex.getCommandVerLen(i)), c.version);
    });
    check('task_count', ex.getTaskCount(), expected.tasks.length);
    expected.tasks.forEach((t, i) => {
      check(`tasks[${i}].id`, readSlice(ex.getTaskIdOff(i), ex.getTaskIdLen(i)), t.id);
      check(`tasks[${i}].command`, readSlice(ex.getTaskCmdOff(i), ex.getTaskCmdLen(i)), t.command);
      const deps = Array.from({ length: ex.getTaskDepCount(i) }, (_, j) => readSlice(ex.getTaskDepOff(i, j), ex.getTaskDepLen(i, j)));
      check(`tasks[${i}].deps`, deps.join(','), (t.depends_on || []).join(','));
      const inputs = {};
      for (let j = 0; j < ex.getTaskInputCount(i); j++) {
        inputs[readSlice(ex.getTaskInputKeyOff(i, j), ex.getTaskInputKeyLen(i, j))] =
          readSlice(ex.getTaskInputValOff(i, j), ex.getTaskInputValLen(i, j));
      }
      check(`tasks[${i}].input`, JSON.stringify(inputs), JSON.stringify(t.input || {}));
      const hasRev = ex.getTaskHasRevLimit(i) === 1;
      check(`tasks[${i}].has_revision_limit`, hasRev, t.revision_limit !== null && t.revision_limit !== undefined);
      if (hasRev) check(`tasks[${i}].revision_limit`, ex.getTaskRevLimit(i), t.revision_limit);
    });
    // Codegen output must be non-empty and deterministic (run twice, same bytes).
    const cgLen1 = ex.getCodegenLen();
    const cg1 = Buffer.from(mem().slice(CODEGEN_PTR, CODEGEN_PTR + cgLen1)).toString('utf8');
    mem().set(src, INPUT_PTR);
    const code2 = ex.run(src.length);
    const cgLen2 = ex.getCodegenLen();
    const cg2 = Buffer.from(mem().slice(CODEGEN_PTR, CODEGEN_PTR + cgLen2)).toString('utf8');
    if (code2 !== E.OK) problems.push(`second run: got ${code2}`);
    if (cgLen1 === 0) problems.push('codegen produced empty output');
    if (cg1 !== cg2) problems.push('codegen output is not deterministic');
    if (expected.codegen_contains) {
      for (const needle of expected.codegen_contains) {
        if (!cg1.includes(needle)) problems.push(`codegen missing: ${JSON.stringify(needle)}`);
      }
    }
    if (problems.length > 0) {
      console.error(`FAIL ${file}:`);
      for (const p of problems) console.error(`  ${p}`);
      failures++;
    } else {
      console.log(`PASS ${file}: E_OK, hash=${expected.hash}, commands=${expected.commands.length}, tasks=${expected.tasks.length}, codegen=${cgLen1} bytes`);
    }
  }
  if (failures > 0) {
    console.error(`${failures} failure(s)`);
    process.exit(1);
  }
  console.log(`all ${files.length} fixture(s) passed`);
}

main().catch((e) => {
  console.error('harness error:', e);
  process.exit(1);
});

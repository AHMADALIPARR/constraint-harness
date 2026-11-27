// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// facts.js — Generate ASP facts from a real MXML document.
// Loads the compiled mxml wasm, parses and validates the MXML file,
// and emits ASP facts on stdout. The wasm is the only MXML parser;
// this script does not reimplement MXML parsing.
// Usage: node facts.js [--wasm <wasm>] <file.mxml>
//   Defaults: --wasm ../mxml/build/mxml.wasm

const fs = require('fs');
const path = require('path');

function parseArgs(argv) {
  const out = { wasm: path.join(__dirname, '..', 'mxml', 'build', 'mxml.wasm'), file: null };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--wasm') out.wasm = argv[++i];
    else if (!argv[i].startsWith('-')) out.file = argv[i];
  }
  if (!out.file) {
    console.error('usage: node facts.js [--wasm <wasm>] <file.mxml>');
    process.exit(2);
  }
  return out;
}

// Sanitize an MXML identifier into a valid ASP atom: lowercase, replace
// any character outside [a-z0-9_] with _, and prefix with x_ if it starts
// with a digit. Identifiers that are already valid ASP atoms pass through
// unchanged (t1, py, authorization, ...).
function sanitize(s) {
  let out = s.toLowerCase().replace(/[^a-z0-9_]/g, '_');
  if (/^[0-9]/.test(out)) out = 'x_' + out;
  if (out.length === 0) out = 'x_';
  return out;
}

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
  const POOL_PTR = 65536; // must match schema.as POOL_PTR

  function readSlice(off, len) {
    return Buffer.from(mem().slice(POOL_PTR + off, POOL_PTR + off + len)).toString('utf8');
  }

  const src = fs.readFileSync(args.file);
  mem().set(src, INPUT_PTR);
  const code = ex.run(src.length);
  if (code !== 0) {
    console.error(`facts.js: ${args.file}: wasm rejected the document with error ${code} at offset ${ex.getErrorOffset()}`);
    process.exit(1);
  }

  const facts = [];
  const maxWorkers = ex.getMaxWorkers();
  const maxToolCalls = ex.getMaxToolCalls();
  const timeout = ex.getTimeoutSeconds();

  // Commands.
  for (let i = 0; i < ex.getCommandCount(); i++) {
    facts.push(`command(${sanitize(readSlice(ex.getCommandIdOff(i), ex.getCommandIdLen(i)))}).`);
  }
  // Limits.
  facts.push(`limit(max_workers,${maxWorkers}).`);
  facts.push(`limit(max_tool_calls,${maxToolCalls}).`);
  // Axioms.
  for (let i = 0; i < ex.getAxiomCount(); i++) {
    facts.push(`axiom(${sanitize(readSlice(ex.getAxiomOff(i), ex.getAxiomLen(i)))}).`);
  }
  // Tasks, with their per-task facts. Duration defaults to 1 time unit
  // (the MXML grammar has no per-task duration); deadline defaults to
  // the contract timeout_seconds; each task needs 1 worker and 1 tool
  // call; admit and dispatch are requested for every task.
  const taskIds = [];
  for (let i = 0; i < ex.getTaskCount(); i++) {
    const id = sanitize(readSlice(ex.getTaskIdOff(i), ex.getTaskIdLen(i)));
    taskIds.push(id);
    facts.push(`task(${id}).`);
    facts.push(`needs(${id},1,1).`);
    facts.push(`duration(${id},1).`);
    facts.push(`deadline(${id},${timeout}).`);
    facts.push(`action(${id},admit).`);
    facts.push(`action(${id},dispatch).`);
  }
  // Dependencies.
  for (let i = 0; i < ex.getTaskCount(); i++) {
    const id = taskIds[i];
    for (let j = 0; j < ex.getTaskDepCount(i); j++) {
      const dep = sanitize(readSlice(ex.getTaskDepOff(i, j), ex.getTaskDepLen(i, j)));
      facts.push(`depends(${id},${dep}).`);
    }
  }

  // Deterministic order: sort the facts so the output is stable.
  facts.sort();
  for (const f of facts) console.log(f);
}

main().catch((e) => {
  console.error('facts.js error:', e);
  process.exit(1);
});

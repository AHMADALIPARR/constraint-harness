// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Standalone MXML execution entrypoint.
// Pipeline: parse (parser.as) -> validate (validator.as) -> lower
// (codegen.as). The host writes the MXML source bytes at INPUT_PTR and
// calls run(inputLen). Returns E_OK (0) on success, or the error code.
// The generated handler source is at CODEGEN_PTR (see getCodegenLen).

import { E_OK, INPUT_PTR, CODEGEN_PTR, IR_PTR } from "./schema";
import { parseMXML, getDoc, getErrorCode, getErrorOffset } from "./parser";
import { validateMXML } from "./validator";
import { codegenMXML, getCodegenLen, getCodegenError } from "./codegen";
import { emitIR, getIRLen } from "./ir";
import {
  setDiagnostic, getDiagCode, getDiagOffset, getDiagStage,
  errorNameInto, stageNameInto, getErrorNamePtr,
  STAGE_PARSE, STAGE_VALIDATE, STAGE_CODEGEN, STAGE_IR
} from "./diagnostics";

// Re-export the parser/validator/codegen surface so the test harness can
// drive each stage and read the document out.
export { parseMXML, getDoc, getErrorCode, getErrorOffset } from "./parser";
export { validateMXML } from "./validator";
export { codegenMXML, getCodegenLen, getCodegenError } from "./codegen";
export { emitIR, getIRLen } from "./ir";
export {
  setDiagnostic, getDiagCode, getDiagOffset, getDiagStage,
  errorNameInto, stageNameInto, getErrorNamePtr
} from "./diagnostics";
export {
  getVersionOff, getVersionLen, getRuntimeIdOff, getRuntimeIdLen,
  getHashOff, getHashLen, getMaxWorkers, getMaxRevisions, getTimeoutSeconds,
  getMaxTasks, getMaxToolCalls, getCommandCount, getTaskCount, getAxiomCount,
  getCommandIdOff, getCommandIdLen, getCommandTypeOff, getCommandTypeLen,
  getCommandIsoOff, getCommandIsoLen, getCommandVerOff, getCommandVerLen,
  getTaskIdOff, getTaskIdLen, getTaskCmdOff, getTaskCmdLen, getTaskDepCount,
  getTaskDepOff, getTaskDepLen, getTaskInputCount, getTaskInputKeyOff,
  getTaskInputKeyLen, getTaskInputValOff, getTaskInputValLen, getTaskRevLimit,
  getTaskHasRevLimit, getAxiomOff, getAxiomLen
} from "./parser";

export function getInputPtr(): i32 { return INPUT_PTR; }
export function getCodegenPtr(): i32 { return CODEGEN_PTR; }
export function getIRPtr(): i32 { return IR_PTR; }

// Full pipeline: parse, validate, lower, emit IR. Returns 0 on success.
// On failure the diagnostic (code, offset, stage) is recorded; read it
// with getDiagCode / getDiagOffset / getDiagStage / errorNameInto.
export function run(inputLen: i32): i32 {
  let code: i32 = parseMXML(inputLen);
  if (code != E_OK) {
    setDiagnostic(code, getErrorOffset(), STAGE_PARSE);
    return code;
  }
  code = validateMXML(getDoc());
  if (code != E_OK) {
    setDiagnostic(code, 0, STAGE_VALIDATE);
    return code;
  }
  let outLen: i32 = codegenMXML(getDoc());
  if (outLen < 0) {
    let cgCode: i32 = getCodegenError();
    if (cgCode == E_OK) cgCode = -1; // buffer overflow (no specific code)
    setDiagnostic(cgCode, 0, STAGE_CODEGEN);
    return cgCode;
  }
  let irLen: i32 = emitIR(getDoc());
  if (irLen < 0) {
    setDiagnostic(-1, 0, STAGE_IR);
    return -1;
  }
  setDiagnostic(E_OK, 0, 0);
  return E_OK;
}

export function main(): i32 {
  return 0;
}

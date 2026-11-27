# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# constraint-harness/vm Makefile.
# Builds the deterministic constraint virtual machine (vm/machine.as)
# to WebAssembly. Toolchain: asc (AssemblyScript 0.27.30) installed
# once into a scratch deps dir OUTSIDE this repo (see ASC_DEPS). The
# repo itself has zero npm, pip, or crates.io dependencies: no
# package.json, no node_modules, no lockfiles.
# The .as sources are staged as .ts in build/stage/ (mirroring the
# repo tree: vm/, mxml/, evidence/) because asc appends .ts to its
# entry file; no .ts file is ever committed. build/vm.wasm and
# build/vm.wat are committed build outputs.

ASC_DEPS ?= $(HOME)/workspace/.tools/mxml-asc
ASC ?= $(ASC_DEPS)/node_modules/.bin/asc
ASC_VERSION ?= 0.27.30
NODE ?= node

SRC_VM := machine.as schema.as instructions.as scheduler.as state.as clock.as resources.as permissions.as expressions_eval.as
SRC_MXML := ir.as schema.as
SRC_EVIDENCE := ledger.as digest.as trace.as replay.as
BUILD_DIR := build
STAGE_DIR := $(BUILD_DIR)/stage
WASM := $(BUILD_DIR)/vm.wasm
WAT := $(BUILD_DIR)/vm.wat
MXML_WASM := ../mxml/build/mxml.wasm

.PHONY: build test clean toolchain

# Install the asc toolchain once into the scratch deps dir (host tooling,
# not a repo dependency). Reuses the existing install when present.
toolchain:
	@if [ ! -x "$(ASC)" ]; then \
	  echo "installing assemblyscript $(ASC_VERSION) into $(ASC_DEPS)"; \
	  mkdir -p "$(ASC_DEPS)" && \
	  (cd "$(ASC_DEPS)" && npm init -y >/dev/null 2>&1 && npm install "assemblyscript@$(ASC_VERSION)" --no-audit --no-fund); \
	fi
	@$(ASC) --version

# Stage the .as sources as .ts (asc entry-file rule) and compile to
# .wasm plus its .wat text form. The .wasm and .wat are committed
# build outputs; the staged .ts files in build/stage/ are scratch
# and never committed.
build: toolchain
	@mkdir -p "$(STAGE_DIR)/vm" "$(STAGE_DIR)/mxml" "$(STAGE_DIR)/evidence"
	@for f in $(SRC_VM); do cp "$$f" "$(STAGE_DIR)/vm/$${f%.as}.ts"; done
	@for f in $(SRC_MXML); do cp "../mxml/$$f" "$(STAGE_DIR)/mxml/$${f%.as}.ts"; done
	@for f in $(SRC_EVIDENCE); do cp "../evidence/$$f" "$(STAGE_DIR)/evidence/$${f%.as}.ts"; done
	@$(ASC) "$(STAGE_DIR)/vm/machine.ts" \
	  --outFile "$(WASM)" \
	  --textFile "$(WAT)" \
	  --target release --runtime stub --optimize --initialMemory 4
	@echo "build: $(WASM) ($$(stat -c%s $(WASM)) bytes), $(WAT) ($$(stat -c%s $(WAT)) bytes)"

# Run the VM test harness: real IR from the mxml compiler plus
# hand-built negative IR blobs (cycle, budget, unknown dep, bad
# expression, failed assertion).
test: build
	@$(NODE) tests/run.js --mxml-wasm $(MXML_WASM) --vm-wasm $(WASM) --fixtures ../mxml/tests/valid

clean:
	@rm -rf "$(BUILD_DIR)"

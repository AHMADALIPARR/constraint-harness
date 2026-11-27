# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# constraint-harness/mxml Makefile.
# Builds the MXML -> ActionScript/AssemblyScript -> WebAssembly pipeline.
# Toolchain: asc (AssemblyScript 0.27.30) installed once into a scratch deps
# dir OUTSIDE this repo (see ASC_DEPS). The repo itself has zero npm, pip,
# or crates.io dependencies: no package.json, no node_modules, no lockfiles.
# The .as sources are staged as .ts in the build dir because asc appends
# .ts to its entry file; no .ts file is ever committed.

ASC_DEPS ?= $(HOME)/workspace/.tools/mxml-asc
ASC ?= $(ASC_DEPS)/node_modules/.bin/asc
ASC_VERSION ?= 0.27.30
NODE ?= node

SRC := runtime.as schema.as parser.as validator.as codegen.as ir.as expressions.as diagnostics.as
BUILD_DIR := build
STAGE_DIR := $(BUILD_DIR)/stage
WASM := $(BUILD_DIR)/mxml.wasm
WAT := $(BUILD_DIR)/mxml.wat

.PHONY: build test verify-reject clean toolchain

# Install the asc toolchain once into the scratch deps dir (host tooling,
# not a repo dependency). Reuses the existing install when present.
toolchain:
	@if [ ! -x "$(ASC)" ]; then \
	  echo "installing assemblyscript $(ASC_VERSION) into $(ASC_DEPS)"; \
	  mkdir -p "$(ASC_DEPS)" && \
	  (cd "$(ASC_DEPS)" && npm init -y >/dev/null 2>&1 && npm install "assemblyscript@$(ASC_VERSION)" --no-audit --no-fund); \
	fi
	@$(ASC) --version

# Stage the .as sources as .ts (asc entry-file rule) and compile to .wasm
# plus its .wat text form. The .wasm and .wat are committed build outputs;
# the staged .ts files in build/stage/ are scratch and never committed.
build: toolchain
	@mkdir -p "$(STAGE_DIR)"
	@for f in $(SRC); do cp "$$f" "$(STAGE_DIR)/$${f%.as}.ts"; done
	@$(ASC) "$(STAGE_DIR)/runtime.ts" \
	  --outFile "$(WASM)" \
	  --textFile "$(WAT)" \
	  --target release --runtime stub --optimize --initialMemory 4
	@echo "build: $(WASM) ($$(stat -c%s $(WASM)) bytes), $(WAT) ($$(stat -c%s $(WAT)) bytes)"

# Run the valid fixtures and verify parity with the Python baseline.
test: build
	@$(NODE) tests/run.js --wasm $(WASM) --fixtures tests/valid

# Run the negative fixtures; each must fail with its exact expected code.
verify-reject: build
	@$(NODE) tests/run.js --wasm $(WASM) --fixtures tests/invalid --reject

clean:
	@rm -rf "$(BUILD_DIR)"

# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# constraint-harness/asp Makefile.
# ASP constitutional engine: constitution, dependencies, resources,
# temporal, optimization. clingo 5.6.2.
#
# clingo exit codes: 10 = SATISFIABLE (a model found; the search stopped
# after the first model when more exist), 20 = UNSATISFIABLE,
# 30 = search complete (all models enumerated) or OPTIMUM FOUND (with
# --opt-mode=optN). Deterministic single-model programs exit 30 on SAT;
# multi-model programs exit 10. Every SAT test therefore accepts 10 or
# 30, every UNSAT test requires 20, and every OPTIMUM test requires 30.
# Each test also greps the output for SATISFIABLE / UNSATISFIABLE /
# OPTIMUM FOUND plus the expected atoms; a mismatch fails the target.

SHELL := /bin/bash
CLINGO ?= clingo
CLINGO_OPTS := --opt-mode=optN
NODE ?= node
WASM := ../mxml/build/mxml.wasm
PARALLEL_MXML := ../mxml/tests/valid/parallel-example.mxml
BASIC_MXML := ../mxml/tests/valid/basic-example.mxml
ALL_LP := constitution.lp dependencies.lp resources.lp temporal.lp optimization.lp

.PHONY: test facts solve
.PHONY: test-facts test-constitution test-constitution-missing
.PHONY: test-dependencies test-dependencies-cycle
.PHONY: test-resources test-resources-overbudget
.PHONY: test-temporal test-temporal-deadline test-optimization

# Run every ASP test. Each case asserts clingo's exit code and the
# expected atoms in the output; any mismatch fails the target.
test: test-facts test-constitution test-constitution-missing \
      test-dependencies test-dependencies-cycle \
      test-resources test-resources-overbudget \
      test-temporal test-temporal-deadline \
      test-optimization
	@echo "all asp tests passed"

# facts.js output for parallel-example.mxml must match the pinned
# parallel.facts.lp (same facts, modulo ordering and comments).
test-facts:
	@echo "== facts: facts.js vs examples/parallel.facts.lp =="
	@$(NODE) facts.js --wasm $(WASM) $(PARALLEL_MXML) | sort > /tmp/asp_facts_gen.txt
	@grep -v '^[[:space:]]*%' examples/parallel.facts.lp | grep -v '^[[:space:]]*$$' | sort > /tmp/asp_facts_want.txt
	@diff -u /tmp/asp_facts_want.txt /tmp/asp_facts_gen.txt || (echo "FAIL: facts.js output does not match examples/parallel.facts.lp"; exit 1)
	@rm -f /tmp/asp_facts_gen.txt /tmp/asp_facts_want.txt
	@echo "PASS facts: facts.js matches examples/parallel.facts.lp"

test-constitution:
	@echo "== constitution: parallel (all axioms present) =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) constitution.lp examples/parallel.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 10 ] && [ $$ec -ne 30 ]; then echo "FAIL constitution/parallel: clingo exit $$ec (want 10 or 30)"; cat $$out; exit 1; fi; \
	grep -q "SATISFIABLE" $$out || { echo "FAIL constitution/parallel: SATISFIABLE not in output"; cat $$out; exit 1; }; \
	for t in t1 t2 t3; do grep -q "admissible($$t)" $$out || { echo "FAIL constitution/parallel: admissible($$t) missing"; cat $$out; exit 1; }; done; \
	if grep -q "violation(" $$out; then echo "FAIL constitution/parallel: unexpected violation"; cat $$out; exit 1; fi; \
	echo "PASS constitution/parallel: all tasks admissible, no violation"

test-constitution-missing:
	@echo "== constitution: missing_axiom (provenance omitted) =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) constitution.lp examples/missing_axiom.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 10 ] && [ $$ec -ne 30 ]; then echo "FAIL constitution/missing_axiom: clingo exit $$ec (want 10 or 30)"; cat $$out; exit 1; fi; \
	grep -q "SATISFIABLE" $$out || { echo "FAIL constitution/missing_axiom: SATISFIABLE not in output"; cat $$out; exit 1; }; \
	for t in t1 t2 t3; do grep -q "violation($$t)" $$out || { echo "FAIL constitution/missing_axiom: violation($$t) missing"; cat $$out; exit 1; }; done; \
	if grep -q "admissible(" $$out; then echo "FAIL constitution/missing_axiom: unexpected admissible"; cat $$out; exit 1; fi; \
	echo "PASS constitution/missing_axiom: all tasks violate, none admissible"

test-dependencies:
	@echo "== dependencies: parallel (t3 depends on t1,t2) =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) dependencies.lp examples/parallel.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 10 ] && [ $$ec -ne 30 ]; then echo "FAIL dependencies/parallel: clingo exit $$ec (want 10 or 30)"; cat $$out; exit 1; fi; \
	grep -q "SATISFIABLE" $$out || { echo "FAIL dependencies/parallel: SATISFIABLE not in output"; cat $$out; exit 1; }; \
	grep -q "rank(t1,0)" $$out || { echo "FAIL dependencies/parallel: rank(t1,0) missing"; cat $$out; exit 1; }; \
	grep -q "rank(t2,0)" $$out || { echo "FAIL dependencies/parallel: rank(t2,0) missing"; cat $$out; exit 1; }; \
	grep -q "rank(t3,1)" $$out || { echo "FAIL dependencies/parallel: rank(t3,1) missing"; cat $$out; exit 1; }; \
	echo "PASS dependencies/parallel: rank(t1,0) rank(t2,0) rank(t3,1)"

test-dependencies-cycle:
	@echo "== dependencies: cyclic (t1<->t2) =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) dependencies.lp examples/cyclic.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 20 ]; then echo "FAIL dependencies/cyclic: clingo exit $$ec (want 20)"; cat $$out; exit 1; fi; \
	grep -q "UNSATISFIABLE" $$out || { echo "FAIL dependencies/cyclic: UNSATISFIABLE not in output"; cat $$out; exit 1; }; \
	echo "PASS dependencies/cyclic: UNSATISFIABLE"

test-resources:
	@echo "== resources: dependencies+resources + parallel =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) dependencies.lp resources.lp examples/parallel.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 10 ] && [ $$ec -ne 30 ]; then echo "FAIL resources/parallel: clingo exit $$ec (want 10 or 30)"; cat $$out; exit 1; fi; \
	grep -q "SATISFIABLE" $$out || { echo "FAIL resources/parallel: SATISFIABLE not in output"; cat $$out; exit 1; }; \
	grep -q "workers_at(0,2)" $$out || { echo "FAIL resources/parallel: workers_at(0,2) missing"; cat $$out; exit 1; }; \
	grep -q "workers_at(1,1)" $$out || { echo "FAIL resources/parallel: workers_at(1,1) missing"; cat $$out; exit 1; }; \
	grep -q "calls_total(3)" $$out || { echo "FAIL resources/parallel: calls_total(3) missing"; cat $$out; exit 1; }; \
	echo "PASS resources/parallel: workers_at(0,2) workers_at(1,1) calls_total(3)"

test-resources-overbudget:
	@echo "== resources: overbudget (3 tasks at rank 0, max_workers 2) =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) resources.lp examples/overbudget.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 20 ]; then echo "FAIL resources/overbudget: clingo exit $$ec (want 20)"; cat $$out; exit 1; fi; \
	grep -q "UNSATISFIABLE" $$out || { echo "FAIL resources/overbudget: UNSATISFIABLE not in output"; cat $$out; exit 1; }; \
	echo "PASS resources/overbudget: UNSATISFIABLE"

test-temporal:
	@echo "== temporal: dependencies+temporal + parallel =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) dependencies.lp temporal.lp examples/parallel.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 10 ] && [ $$ec -ne 30 ]; then echo "FAIL temporal/parallel: clingo exit $$ec (want 10 or 30)"; cat $$out; exit 1; fi; \
	grep -q "SATISFIABLE" $$out || { echo "FAIL temporal/parallel: SATISFIABLE not in output"; cat $$out; exit 1; }; \
	grep -q "start(" $$out || { echo "FAIL temporal/parallel: no start/2 in output"; cat $$out; exit 1; }; \
	grep -q "end(" $$out || { echo "FAIL temporal/parallel: no end/2 in output"; cat $$out; exit 1; }; \
	echo "PASS temporal/parallel: SATISFIABLE, start/end assigned"

test-temporal-deadline:
	@echo "== temporal: missed_deadline (duration 5 > deadline 3) =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) dependencies.lp temporal.lp examples/missed_deadline.facts.lp > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 20 ]; then echo "FAIL temporal/missed_deadline: clingo exit $$ec (want 20)"; cat $$out; exit 1; fi; \
	grep -q "UNSATISFIABLE" $$out || { echo "FAIL temporal/missed_deadline: UNSATISFIABLE not in output"; cat $$out; exit 1; }; \
	echo "PASS temporal/missed_deadline: UNSATISFIABLE"

test-optimization:
	@echo "== optimization: all five programs + parallel, --opt-mode=optN =="
	@out=$$(mktemp); trap 'rm -f $$out' EXIT; \
	$(CLINGO) $(ALL_LP) examples/parallel.facts.lp $(CLINGO_OPTS) > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 30 ]; then echo "FAIL optimization: clingo exit $$ec (want 30)"; cat $$out; exit 1; fi; \
	grep -q "OPTIMUM FOUND" $$out || { echo "FAIL optimization: OPTIMUM FOUND not in output"; cat $$out; exit 1; }; \
	grep -q "makespan(2)" $$out || { echo "FAIL optimization: makespan(2) missing"; cat $$out; exit 1; }; \
	grep -q "rank(t3,1)" $$out || { echo "FAIL optimization: rank(t3,1) missing"; cat $$out; exit 1; }; \
	grep -q "start(t3,1)" $$out || { echo "FAIL optimization: start(t3,1) missing"; cat $$out; exit 1; }; \
	grep -q "end(t3,2)" $$out || { echo "FAIL optimization: end(t3,2) missing"; cat $$out; exit 1; }; \
	grep -q "admissible(t3)" $$out || { echo "FAIL optimization: admissible(t3) missing"; cat $$out; exit 1; }; \
	echo "PASS optimization: OPTIMUM FOUND, makespan 2, t3 after t1 and t2"

# Generate ASP facts for the example MXML files.
facts:
	@echo "== facts for mxml/tests/valid/basic-example.mxml =="
	@$(NODE) facts.js --wasm $(WASM) $(BASIC_MXML)
	@echo "== facts for mxml/tests/valid/parallel-example.mxml =="
	@$(NODE) facts.js --wasm $(WASM) $(PARALLEL_MXML)

# End-to-end: generate facts from the real parallel-example.mxml, solve
# with all five programs, print the optimal schedule. optimization.lp
# needs temporal.lp (makespan is defined over end/2), so all five
# programs run here.
solve:
	@echo "== solve: parallel-example.mxml -> facts -> clingo (all five programs) =="
	@facts=$$(mktemp --suffix=.lp); out=$$(mktemp); trap 'rm -f $$facts $$out' EXIT; \
	$(NODE) facts.js --wasm $(WASM) $(PARALLEL_MXML) > $$facts || { echo "FAIL solve: facts.js"; exit 1; }; \
	$(CLINGO) $(ALL_LP) $$facts $(CLINGO_OPTS) > $$out 2>&1; ec=$$?; \
	if [ $$ec -ne 30 ]; then echo "FAIL solve: clingo exit $$ec (want 30 OPTIMUM)"; cat $$out; exit 1; fi; \
	grep -q "OPTIMUM FOUND" $$out || { echo "FAIL solve: OPTIMUM FOUND not in output"; cat $$out; exit 1; }; \
	grep -q "makespan(2)" $$out || { echo "FAIL solve: makespan(2) missing"; cat $$out; exit 1; }; \
	grep -q "rank(t3,1)" $$out || { echo "FAIL solve: rank(t3,1) missing"; cat $$out; exit 1; }; \
	grep -q "start(t3,1)" $$out || { echo "FAIL solve: start(t3,1) missing"; cat $$out; exit 1; }; \
	grep -q "end(t3,2)" $$out || { echo "FAIL solve: end(t3,2) missing"; cat $$out; exit 1; }; \
	echo "--- facts ---"; cat $$facts; \
	echo "--- optimal schedule ---"; cat $$out; \
	echo "PASS solve: OPTIMUM FOUND, makespan 2, t3 after t1 and t2"

# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# AS3 XSLT Sandbox – zero-dependency Makefile
# Requires only: make, xsltproc, xmllint, POSIX shell

SHELL := /bin/sh
XSLT := xsltproc
XMLLINT := xmllint
IR_DIR := ir
XSLT_DIR:= xslt
BUILD := build
TEST_DIR:= tests

IR_FILES := \
 $(IR_DIR)/functions.xml \
 $(IR_DIR)/classes.xml \
 $(IR_DIR)/closures.xml \
 $(IR_DIR)/assertions.xml \
 $(IR_DIR)/dependencies.xml \
 $(IR_DIR)/assets.xml

.PHONY: all ir-check transform test clean help

all: ir-check transform test
	@echo "All targets completed successfully."

help:
	@echo "Targets:"
	@echo " all – validate IR, run transforms, run tests"
	@echo " ir-check – well-formedness + basic structural checks"
	@echo " transform – apply all XSLT modules → $(BUILD)/"
	@echo " test – run transformation & conformance tests"
	@echo " clean – remove generated files under $(BUILD)/"

# ---------------------------------------------------------------------------
# IR validation
# ---------------------------------------------------------------------------
ir-check: $(IR_FILES)
	@echo "==> Checking IR well-formedness"
	@for f in $(IR_FILES); do \
	 $(XMLLINT) --noout $$f || exit 1; \
	 echo " OK $$f"; \
	done
	@echo "==> Structural sanity checks"
	@$(XMLLINT) --xpath 'count(//*[local-name()="function"])' $(IR_DIR)/functions.xml > /dev/null
	@$(XMLLINT) --xpath 'count(//*[local-name()="class"])' $(IR_DIR)/classes.xml > /dev/null
	@echo " IR structure looks consistent."

# ---------------------------------------------------------------------------
# XSLT transformations
# ---------------------------------------------------------------------------
transform: $(BUILD)/functions.out.xml \
           $(BUILD)/dispatch.out.xml \
           $(BUILD)/assertions.out.xml \
           $(BUILD)/patterns.out.xml \
           $(BUILD)/assets.out.xml \
           $(BUILD)/flatten.out.xml
	@echo "==> All transformations written to $(BUILD)/"

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/functions.out.xml: $(XSLT_DIR)/functions.xsl $(IR_DIR)/functions.xml | $(BUILD)
	$(XSLT) $(XSLT_DIR)/functions.xsl $(IR_DIR)/functions.xml > $@

$(BUILD)/dispatch.out.xml: $(XSLT_DIR)/dispatch.xsl $(IR_DIR)/classes.xml $(IR_DIR)/functions.xml | $(BUILD)
	$(XSLT) --stringparam functions-doc ../ir/functions.xml \
	 $(XSLT_DIR)/dispatch.xsl $(IR_DIR)/classes.xml > $@

$(BUILD)/assertions.out.xml: $(XSLT_DIR)/assertions.xsl $(IR_DIR)/assertions.xml | $(BUILD)
	$(XSLT) $(XSLT_DIR)/assertions.xsl $(IR_DIR)/assertions.xml > $@

$(BUILD)/patterns.out.xml: $(XSLT_DIR)/patterns.xsl $(IR_DIR)/functions.xml $(IR_DIR)/classes.xml | $(BUILD)
	$(XSLT) $(XSLT_DIR)/patterns.xsl $(IR_DIR)/functions.xml > $@

$(BUILD)/assets.out.xml: $(XSLT_DIR)/assets.xsl $(IR_DIR)/assets.xml | $(BUILD)
	$(XSLT) $(XSLT_DIR)/assets.xsl $(IR_DIR)/assets.xml > $@

$(BUILD)/flatten.out.xml: $(XSLT_DIR)/flatten.xsl $(IR_FILES) | $(BUILD)
	$(XSLT) $(XSLT_DIR)/flatten.xsl $(IR_DIR)/functions.xml > $@

# ---------------------------------------------------------------------------
# Tests
# ---------------------------------------------------------------------------
test: transform
	@echo "==> Running transformation tests"
	@$(SHELL) $(TEST_DIR)/transformations/run-tests.sh
	@echo "==> Running conformance checks"
	@$(SHELL) $(TEST_DIR)/conformance/run-conformance.sh
	@echo "All tests passed."

# ---------------------------------------------------------------------------
# Cleanup
# ---------------------------------------------------------------------------
clean:
	rm -rf $(BUILD)
	@echo "Cleaned $(BUILD)/"

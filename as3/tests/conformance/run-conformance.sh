#!/bin/sh
# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# Conformance checks – pure shell + xmllint
# Validates that every transform output in build/ is well-formed XML and
# that the key counts in the outputs match the IR documents.
set -e

BUILD=build
FAIL=0

check() {
    desc="$1"
    file="$2"
    xpath="$3"
    expected="$4"

    if [ ! -f "$file" ]; then
        echo " FAIL $desc (missing $file)"
        FAIL=1
        return
    fi

    actual=$(xmllint --xpath "$xpath" "$file" 2>/dev/null || echo "ERROR")
    if [ "$actual" = "$expected" ]; then
        echo " PASS $desc"
    else
        echo " FAIL $desc (got '$actual', expected '$expected')"
        FAIL=1
    fi
}

echo "Conformance checks:"

# Every transform output must be well-formed XML.
for f in functions dispatch assertions patterns assets flatten; do
    if xmllint --noout "$BUILD/$f.out.xml" 2>/dev/null; then
        echo " PASS $f.out.xml is well-formed"
    else
        echo " FAIL $f.out.xml is not well-formed"
        FAIL=1
    fi
done

# Output counts must match the IR.
check "functions.out.xml: 5 functions" \
      "$BUILD/functions.out.xml" \
      "count(//*[local-name()='function'])" \
      "5"

check "dispatch.out.xml: 4 vtables (one per class)" \
      "$BUILD/dispatch.out.xml" \
      "count(//*[local-name()='vtable'])" \
      "4"

check "dispatch.out.xml: 5 vtable slots total" \
      "$BUILD/dispatch.out.xml" \
      "count(//*[local-name()='slot'])" \
      "5"

check "assertions.out.xml: total 3" \
      "$BUILD/assertions.out.xml" \
      "//*[local-name()='total']/text()" \
      "3"

check "patterns.out.xml: 1 factory method" \
      "$BUILD/patterns.out.xml" \
      "count(//*[local-name()='factory'])" \
      "1"

check "patterns.out.xml: 2 event handlers" \
      "$BUILD/patterns.out.xml" \
      "count(//*[local-name()='handler'])" \
      "2"

check "patterns.out.xml: 2 final classes" \
      "$BUILD/patterns.out.xml" \
      "count(//*[local-name()='class'])" \
      "2"

check "patterns.out.xml: 1 static method" \
      "$BUILD/patterns.out.xml" \
      "count(//*[local-name()='method'])" \
      "1"

check "assets.out.xml: 3 assets" \
      "$BUILD/assets.out.xml" \
      "//*[local-name()='total-assets']/text()" \
      "3"

check "assets.out.xml: 2 embeds" \
      "$BUILD/assets.out.xml" \
      "//*[local-name()='total-embeds']/text()" \
      "2"

check "flatten.out.xml: functions-count 5" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='functions-count']/text()" \
      "5"

check "flatten.out.xml: classes-count 4" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='classes-count']/text()" \
      "4"

check "flatten.out.xml: closures-count 2" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='closures-count']/text()" \
      "2"

check "flatten.out.xml: assertions-count 3" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='assertions-count']/text()" \
      "3"

check "flatten.out.xml: assets-count 3" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='assets-count']/text()" \
      "3"

# Cross-check against the IR sources themselves.
check "ir/functions.xml: 5 functions" \
      "ir/functions.xml" \
      "count(//*[local-name()='function'])" \
      "5"

check "ir/classes.xml: 4 classes" \
      "ir/classes.xml" \
      "count(//*[local-name()='class'])" \
      "4"

check "ir/closures.xml: 2 closures" \
      "ir/closures.xml" \
      "count(//*[local-name()='closure'])" \
      "2"

check "ir/assertions.xml: 3 assertions" \
      "ir/assertions.xml" \
      "count(//*[local-name()='assertion'])" \
      "3"

check "ir/assets.xml: 3 assets" \
      "ir/assets.xml" \
      "count(//*[local-name()='asset'])" \
      "3"

if [ "$FAIL" -ne 0 ]; then
    echo "Some conformance checks failed."
    exit 1
fi

echo "All conformance checks passed."
exit 0

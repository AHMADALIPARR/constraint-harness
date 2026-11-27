#!/bin/sh
# Copyright (C) 2026 AHMADALIPARR
# SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
# Transformation regression tests – pure shell + xmllint / grep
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

echo "Transformation tests:"

# functions.xsl
check "functions: five functions emitted" \
      "$BUILD/functions.out.xml" \
      "count(//*[local-name()='function'])" \
      "5"

check "functions: static factory present" \
      "$BUILD/functions.out.xml" \
      "string(//*[local-name()='function'][@name='factory']/@static)" \
      "true"

# assertions.xsl
check "assertions: total == 3" \
      "$BUILD/assertions.out.xml" \
      "//*[local-name()='total']/text()" \
      "3"

check "assertions: two errors" \
      "$BUILD/assertions.out.xml" \
      "string(//*[local-name()='summary']/*[local-name()='errors'])" \
      "2"

# assets.xsl
check "assets: three assets" \
      "$BUILD/assets.out.xml" \
      "//*[local-name()='total-assets']/text()" \
      "3"

# flatten.xsl
check "flatten: meta functions-count == 5" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='functions-count']/text()" \
      "5"

check "flatten: meta classes-count == 4" \
      "$BUILD/flatten.out.xml" \
      "//*[local-name()='classes-count']/text()" \
      "4"

if [ "$FAIL" -ne 0 ]; then
    echo "Some transformation tests failed."
    exit 1
fi

echo "All transformation tests passed."
exit 0

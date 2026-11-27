Copyright (C) 2026 AHMADALIPARR
SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001

# AS3 XSLT Sandbox

Zero-dependency ActionScript 3 intermediate-representation sandbox.
Canonical IR documents in XML, transformed by XSLT 1.0 stylesheets
into normalised views, dispatch tables, reports, pattern lists and
one flattened document. Requires only `make`, `xsltproc`, `xmllint`
and a POSIX shell — no Python, no npm, no external packages.

## Layout

```
as3/
  ir/            canonical IR documents (the source of truth)
    functions.xml    5 functions: Main init / setupListeners /
                     onEnterFrame / update, Factory create
    classes.xml      4 classes: Main, Entity, Player, Factory
    closures.xml     2 closures: anon_enterFrame_helper,
                     anon_factory_map
    assertions.xml   3 assertions (2 error, 1 warning)
    dependencies.xml package imports + 7 class dependencies
    assets.xml       3 assets (Bitmap, Sound, MovieClip), 2 embeds
  xslt/          the six stylesheets
    functions.xsl    normalise function IR: param-count,
                     has-optional, signature string
    dispatch.xsl     virtual-dispatch table from classes +
                     functions (vtable slots per class)
    assertions.xsl   assertion report grouped by severity
    patterns.xsl     structural patterns: factory methods,
                     event handlers, final classes, statics
    assets.xsl       asset linkage table (which class embeds
                     which asset, in which property)
    flatten.xsl      single flattened IR document for
                     downstream tools
  src/           the ActionScript 3 sources the IR describes
    Main.as          com.example.Main
    Factory.as       com.example.Factory
  tests/
    transformations/run-tests.sh   regression tests over the
                                   transform outputs
    conformance/run-conformance.sh well-formedness + count
                                   checks against the IR
  build/         generated transform outputs (gitignored)
  Makefile       zero-dependency build
```

## How to run

```sh
make all     # ir-check + transform + test
make test    # transformation tests + conformance checks
make clean   # remove build/
```

`make all` validates the IR with `xmllint`, runs all six transforms
into `build/`, then runs both test scripts. Every check is a shell +
`xmllint` XPath assertion against the generated output.

## Transforms

| stylesheet | input | output |
| --- | --- | --- |
| functions.xsl | ir/functions.xml | build/functions.out.xml |
| dispatch.xsl | ir/classes.xml (+ ir/functions.xml) | build/dispatch.out.xml |
| assertions.xsl | ir/assertions.xml | build/assertions.out.xml |
| patterns.xsl | ir/functions.xml, ir/classes.xml | build/patterns.out.xml |
| assets.xsl | ir/assets.xml | build/assets.out.xml |
| flatten.xsl | all six IR documents | build/flatten.out.xml |

`dispatch.xsl`, `patterns.xsl` and `flatten.xsl` load the other IR
documents with `document()` relative to the stylesheet location
(`../ir/...`). The Makefile passes `functions-doc` as
`ir/functions.xml` for dispatch; that parameter is resolved relative
to the source document, which is also correct for the invocation
from the `as3/` directory.

## Measured results

`make all` from a clean state: ir-check 6/6 well-formed,
6 transforms written, transformation tests 7/7 PASS, conformance
checks 26/26 PASS. Dispatch output carries 4 vtables with 5 slots
(Main: init, setupListeners, onEnterFrame, update; Factory: create).
Patterns output lists the factory method, the 2 event handlers
(setupListeners, onEnterFrame), the 2 final classes (Player, Factory)
and the static factory method.
Flatten output carries all six sections with meta counts 5/4/2/3/3.

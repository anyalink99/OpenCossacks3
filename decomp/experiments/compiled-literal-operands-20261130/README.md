# Literal operands from a fresh compile of the installed reader layers (owner decision 2026-11-30)

Installed Pascal bodies read constants that Delphi 7 places in CODE next to the routine:
* Single/Double/Extended literals;
* set constants;
* small local typed constants.

The reader body is installed, but many of these bytes still come from the native image. The probe recorded
each read as a pinned link_proof patch with an access width (`literal_read`): the compiled operand address, the
native one and the width. This family takes the literal's bytes from **a fresh DCC32 compile of the reader's
layer** at the compiled address, for exactly the access width.

* **Pairing** ([discover.py](discover.py)): a pinned patch of an installed body with `access_width > 0` and a
  native target in CODE. TypeInfo self cells and VMT cells are left out: those are references, not literals,
  and belong to the type families.
* **Value**: the `access_width` compiled bytes at the compiled target. Every layer is compiled with its own
  settings and profile by the accepted carrier compiler, through compiled-typeinfo-tails-20261130's pinned plan.
* **Selection**: bytes unowned in the inventory, inside one opaque read, outside every excluded reservation, and
  equal to the compiled value. When several reads hit one literal, the first read in layer order is kept and
  overlapping reads are skipped. The value differs from native in 6 B, which are left out.
* **Emission**: the accepted type emitter of editor-type-declarations-20261126 (chunk rewrite
  `compiled_literal_operands_30/`), as in compiled-typeinfo-tails-20261130.

## What this batch owns (scratch base 948c63512, after families 1 and 2)

| Width | Bytes |
| ---: | ---: |
| 4 (Single, Integer, sets) | 604 |
| 10 (Extended) | 200 |
| 1 | 57 |
| 2 | 40 |
| **total: 248 literals from 76 layers** | **901** |

## Checks (verify.py)

1. Pins: this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py, the accepted
   producer/adapter/verifier, the carrier compilers, DCC32, every library DCU and NASM.
2. Each row's patch (function, compiled target, native target, width) must still be a pinned patch of an
   installed layer with identical settings. Every layer is compiled afresh, and the bytes at the compiled target
   must be the row's value.
3. Native values. Then the accepted verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk. `--install` writes the chunks, the manifest rows and proof.json.

## Not covered

* Reads by bodies accepted before the probe wrote binding lists. Those patches have no access width, so the
  readers need a re-probe (SMALL P2: 2,381 B). The same composition then reaches them.
* Literals in chunks that other rewrite families own, without an opaque read (SMALL P2/P4: 1,012 B).
* AnsiString headers in front of PChar-bound literals: the header is not read, so it has no patch.
* Source-edit and runtime stages are pending. An edited constant changes the compiled value, and verify.py
  refuses it until discover.py regenerates the selection.

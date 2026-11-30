# Alignment fill before type-information records (owner decision 2026-11-30)

Delphi 7 starts every type-information record on a four-byte boundary. The record begins with a
PPTypeInfo self cell followed by the TTypeKind byte. The gap before the record is filled with the
code fill `90` / `8B C0` / `8D 40 00`, as before a procedure. The batch-6..18 generators classify a
neighbour by its source path, so records built by typed-description producers outside `/asm/` were
classed as `string`, which demands zero, and were skipped.

This family takes the kind from the item type instead ([typed.py](typed.py)): an owned item of a
typed-description producer is `struct`. It emits **528 fills, 1,059 bytes**, in 55 chunks, before:

* self cells of editor-type-declarations-20261126 records (`<kind>.<Type>.self`);
* self cells of detached-class-type-headers-20261128 records;
* enum-typeinfo-20261125 records (`<Unit>.<Type> type information`).

## Evidence

* **Witness** ([witness.py](witness.py)). A fresh DCC32 compile of a fixture references the TypeInfo of
  enumerations, a set, a record and a method type. Every record is found by its self cell.
  Enumeration and set records are parsed to their end using the TypInfo.pas layout. The bytes up to
  the next self cell are the code fill for 1, 2 and 3 bytes.
* **Procedure padding witness.** The installed-pascal-alignment-20261124 witness confirms the three
  code fills.
* **Emission and checks.** The fills are declared rows `{offset, size, fill: code, prev, next: struct}`
  of `source_alignment_fill`. The accepted installer `alignment_fill_install.py` emits them from its
  rule, and `check()` accepts code before a declared `struct`. The adapter re-applies the rule from
  the declaration and compares the image. `verify.py --inventory` checks two things against the
  physical inventory:
  * the following owned item opens a type-information record of a typed producer;
  * the preceding item has the declared kind.

## Selection

[generate.py](generate.py) selects an unowned 1-3 byte CODE gap that meets all of these:

* it ends on a four-byte boundary;
* it lies inside one opaque read of a chunk with the checked emission route;
* it lies outside every active claim;
* it is followed by such a record start that is not a manifest item;
* it is preceded by an owned range.

Gaps with other native bytes stay native: 5 B. Gaps in chunks without a `source_strings` route are
reported and stay native: 6 B.

## Checks run on a scratch copy

* `verify.py --install` compiles both witnesses. It poisons every fill and requires the production
  emitter to restore the native chunk, then installs.
* The guarded inventory passes and yields 1,059 B with this proof as evidence.
  `verify.py --inventory` reports 0 failing.
* Negative tests refuse each of these changes:
  * zero fill before a declared struct (installer check);
  * changed declaration (adapter);
  * poisoned image;
  * edited additions.json.
* Edit test: one row declared `zero` changes exactly the two fill bytes through the production
  emitter.

## Not covered

Gaps before `.references` items of editor-typed-ansistrings (55 B), niotid chunk fields and
resource descriptors. Their record type is not a type-information record, so the rule is not
witnessed for them.

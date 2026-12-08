# Initialized DATA globals, batch 37 (IG36 code plus the VMT name binding)

Code: [initialized-globals-36-20261208](../initialized-globals-36-20261208/README.md) unchanged except names (prefix
`initialized_globals_37_01/`, scratch path) plus one binding for relocated pointers inside an IG object
(`plan.vmt_by_name`, `vmt-name` placements). Extension decided and logged by POOL17 (wave 14, coordinator item 4:
remaining DATA cells), not a new principle: it is compiled-typeinfo-tails' accepted VMT `name` binding (`vmt_key`).

Since IG7/IG9 a relocated pointer inside an object is bound only through the reader layer's own anchors (`addr`):
pinned patches and installed entries. A class reference has neither, so it stayed native. compiled-typeinfo-tails
binds a VMT by its class name when that name names exactly one VMT in the compiled image and exactly one in the
native image (no owner record). IG37 applies the same rule to a relocated compiled value that is either a class
pointer V (`[V-76] = V`) or the VMT start V-76 (the vmtSelfPtr cell). For a class-method constant `TX.Method`, DCC32
stores the VMT start as the Data half of the method pointer. The native target is N or N-76. The value is still the
compiled one, and every field is compared with the native bytes.

Selection (inventory C:/Temp/integ15/inv-pack-8; base: POOL17's clone-proved stack up to IG36, 216fd8519;
reservations: every active claim except POOL17's own): `{"targets": 101, "layers_compiled": 82,
"pointer_bytes_by_rule": {"vmt-name": 4}, "objects": 1, "fields": 1, "bytes": 4, "pointers": 4, "layers": 1,
"mismatch_bytes": 0}`.

| Cell | Field | Value |
| --- | --- | --- |
| 0x8F4C60 | RegExpr.RegExprInvertCaseFunction + 4 (Data of `TRegExpr.InvertCaseFunction`; +0 is compiled-data-values-30's) | TRegExpr VMT start 0x4AAC98 (class 0x4AACE4, unique by name in both images) |

tests.py: 23 tests (IG35 layout witness 6, IG36 name witness 10, IG37 VMT name 7: vmtSelfPtr cell, class pointer,
two native classes, two compiled classes, missing native class, off by 4, native name mismatch). Pending:
source-edit/runtime stages; full-EXE checkpoint.

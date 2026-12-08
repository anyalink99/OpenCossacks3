# Initialized DATA globals, batch 36 (IG35 code plus the IG36 name witness)

Code: [initialized-globals-35-20261208](../initialized-globals-35-20261208/README.md) unchanged except names (prefix
`initialized_globals_36_01/`, scratch path) plus the name witness for single-point import cells. Wave 14 POOL17,
coordinator decision Q-POOL17-1 (2026-12-08): approved as an extension of the IG33 form (companions bound through
an accepted layer's native bindings and proof), not a new principle.

IG35 pairs an import cell of a reader layer with the public BSS variable `M.X` it holds when the declaring module's
layout points in the same compile give one delta over at least two points. A module with a single point (one import
cell, no direct access) gets no layout witness. IG36 then accepts the cell when the native pointee `t` is bound to
`M.X` by accepted installed layers (`plan.name_witness`, `plan.bss_bindings`, `plan.NameWitness`):

- (a) an accepted installed layer other than the reader has a pinned link_proof patch with native target exactly `t`,
  whose compiled target is the unique non-`dep_` BSS public `X` of module `M` in that layer's fresh detailed MAP;
- (b) every accepted binding at `t` names `M.X` (any other public, or a patch whose compiled target is not a public,
  refuses);
- (c) no accepted binding puts `M.X` at another VA.

Every installed layer with a pinned patch to `t` is consulted, compiled afresh, and recorded in
`witness-layers.json` (verify.py requires exactly the installed settings and exactly the consulted set). Bindings of
layers that are not accepted/installed are ignored. The placement's via is `['bss-name', reader, function, compiled
cell, native cell, compiled pointee, module, witnesses]`.

tests.py: 6 layout-witness tests and 10 name-witness tests, including the coordinator's negatives: a binding from an
unaccepted layer, a symbol-name mismatch (name and module), a conflicting second binding, a pointee VA off by 4.

Selection (inventory C:/Temp/integ15/inv-pack-7; base: POOL17's clone-proved stack up to IG35, ba8e53f99):
`{"targets": 115, "layers_compiled": 86, "pointer_bytes_by_rule": {"bss-name": 4}, "objects": 1, "fields": 1,
"bytes": 4, "pointers": 4, "layers": 1, "mismatch_bytes": 0}`.

| Cell | Pointee | Reader | Name witnesses |
| --- | --- | --- | --- |
| 0x8FC604 | Menus.PopupList (0x900060) | fast-tnt-112 (TTntPopupList.WndProc) | fast-vcl-117, fast-vcl-129 (no other binding at 0x900060) |

Refused: 0x8FCD40 (pointee 0x8FFD08). fast-rtl-123 binds `Classes.GlobalNameSpace` there, but the accepted
game-template-bodies-324 binds `GB0042A928_V1.GlobalNameSpace` (its template unit's own declaration) at the same VA.
That is a conflicting binding under rule (b). Pairing it would need the template unit to use Classes' variable (a
source revision of layer 324), not a weaker witness. Pending: source-edit/runtime stages; full-EXE checkpoint.

# Source revision: PrepareCoronaTangentLookup in its real unit OSWImposter

No byte credit. The accepted row 0x55E79C (346 B, module glscene-corona-tangent-20261122-fast-behaviours-156, the stock
GLImposter body `TGLStaticImposterBuilderCoronas.PrepareCoronaTangentLookup` on the borrowed view TCoronaLookupView;
its layer holds only this row and stays in place with no rows, source revision v3) moves into one revision layer whose
unit is the real OSWImposter with its declarations up to the coronas (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWImposter-20261204/README.md)). The builder is round
315's (as in the XClouds revision) with the names changed and one versioned addition, typed-const-cell-v1 (module
docstring; Q-ANONJ-1, COORDINATOR extension of round 30's cell binding, approved 2026-12-04): GLScene's typed
constant cPIdiv180 of the companion OSWGeometry is read through its imported-data cell (native 0x8FCB48 ->
0x8F4BE0) and is bound like a round-30 GC variable, with its compiled bytes compared to the native Single
(35 FA 8E 3C). verify.py is the XClouds revision's verifier with COUNT/BYTES 1/346.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.5` (0x55C1AC, `array of
TCoronaTangentLookup`, element size 12) with the native name and unit; the routine's SetLength references it. A
compiled-typeinfo-tails batch then owns it.

Bindings (targets.json): the coronas' item reader 0x55E6AC (GLScene's GetItems) and OSWGeometry's Tan of an Extended
0x4A6914 as dep_<VA> placeholders, cPIdiv180 0x8F4BE0 (typed-const-cell-v1); TCollection.GetCount and the System
helpers by name; the 0.5 literal by round 31's float rule.

Owner decisions used: V1 (dep_<VA> placeholders), Q-META6-1 A (TImposter and TOSWImposterBuilder as type stubs), B3
(GLScene names in the OSW fork: the record, its fields, the corona fields), Q-ANONI3 (source revision v3: the revised
layer is fully retired), Q-ANONJ-1 (typed-const-cell-v1, approved by the coordinator 2026-12-04). Behavior and
source-edit tests: pending.

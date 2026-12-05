# Source revision: TXPerfView.SetLogicWidth in its real unit XPerformanceView

No byte credit. The accepted row 0x5BBC5C (game-template-bodies-96-20261123, 97 B, `GB005BBC5C.TX.sub_005BBC5C`, the
performance view's LogicWidth setter on a borrowed view) moves into one revision layer whose unit is the real
XPerformanceView with its only class TXPerfView and its complete field layout, on the GUI control chain of the real
unit OSWGui (TOSWBaseGui, TOSWBaseGuiControl, TOSWBaseGuiTextControl with their complete field layouts; see
[the unit README](../../recovered/pascal-game-template-bodies-XPerformanceView-20261205/README.md)). The body is the
override of TOSWBaseGui's virtual slot 44; its `inherited` call binds to the native setter 0x8687C0 (targets.json).
The builder is round 315's (as in the OSWLensFlare and XObjectEffect revisions) with the names changed; verify.py is
that revision's verifier with COUNT/BYTES 1/97. The revised layer game-template-bodies-96-20261123 keeps its other 63
rows (a partial revision; its ten rows retired earlier all went to recorded source revisions, no absorption round).

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x5BB34C: the samples'
`array of Single`, element Single, varType 4, unit XPerformanceView) with the native name; SetLogicWidth's SetLength
references it. A compiled-typeinfo-tails batch then owns the record.

[declarations.json](declarations.json): for every declared field of the four classes (offset, name, type, width) the
count and examples of the game instructions that read or write it with exactly its width (Self-tracked accesses in the
routines of OSWGui and of the units of its descendant controls; owner decision V4 for accesses by descendants). Lab
checks (DCC32 7.0, layer flags): every field offset and the InstanceSizes 0x114/0x188/0x20C/0x22C equal the native
VMTs; SetLogicWidth 34 instructions, 0 differences; `.2` emitted (element Single, unit XPerformanceView).

Owner decisions used: V2 (TOSWBaseSceneObject's virtual slots 41..43 as placeholders bound to their native bodies, so
TOSWBaseGui's SetLogicWidth is slot 44), V1 (the inherited setter bound to 0x8687C0), V4, B2 (the graph line, the
bitmap font, the space text and the hit mask typed with their nearest declarable ancestors), B3 (GLScene GLWindows
event names). Behavior and source-edit tests: pending.

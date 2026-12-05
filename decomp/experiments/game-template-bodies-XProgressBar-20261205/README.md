# Source revision: TXProgressBar.AddPart in its real unit XProgressBar

No byte credit. The accepted row 0x76AF20 (game-template-bodies-136-20261123, 88 B, `GB0076AF20.TX.sub_0076AF20`, the
progress bar's part append on a borrowed view) moves into one revision layer whose unit is the real XProgressBar with
its ten progress kind classes as type stubs and TXProgressBar with its complete field layout, on the real units
XGuiLayer (TXGuiLayer) and OSWGui (TOSWBaseGui .. TOSWImageGuiControl), all with complete field layouts (see
[the unit README](../../recovered/pascal-game-template-bodies-XProgressBar-20261205/README.md)). The body calls only the
RTL (no boundary; targets.json is empty). The builder is round 315's (as in the XObjectEffect and XPerformanceView
revisions) with the names changed; verify.py is that revision's verifier with COUNT/BYTES 1/88. The revised layer
game-template-bodies-136-20261123 keeps its other 105 rows (a partial revision; its 27 rows retired earlier all went
to recorded source revisions, no absorption round).

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.12` (native record name `.21`,
0x76996C: the parts' `array of TXProgressBarPart`, element size 8, no element TypeInfo, unit XProgressBar) with the
native name; AddPart's SetLength references it. A compiled-typeinfo-tails batch then owns the record.

[declarations.json](declarations.json): for every declared field of the six classes TOSWBaseGui, TOSWBaseGuiControl,
TOSWBaseGuiTextControl, TOSWImageGuiControl, TXGuiLayer and TXProgressBar (offset, name, type, width) the count and
examples of the game instructions that read or write it with exactly its width (Self-tracked accesses in the routines
of OSWGui, XGuiLayer, XProgressBar and the units of the descendant controls; owner decision V4 for accesses by
descendants). Lab checks (DCC32 7.0, layer flags): every field offset and the InstanceSizes 0x20C/0x264/0x27C/0x298
equal the native VMTs; AddPart 26 instructions, 0 differences; `.21` emitted with the native bytes (except its own
address).

Owner decisions used: B2 (the image control's material, TXGuiLayer's three collections), Q-META6-1 A (the ten kind
classes and TXProject as type stubs), V4, B3 and V2 as in the XPerformanceView revision (OSWGui's event names and
OSWScene's slot placeholders). Behavior and source-edit tests: pending.

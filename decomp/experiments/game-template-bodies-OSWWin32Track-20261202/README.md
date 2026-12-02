# Source revision: UnTrackWindow in its real unit OSWWin32Context

No byte credit. The accepted row 0x577CD4 (round 185, 193 B, `GB00577CD4.F`) moves into one revision layer whose unit
is the real OSWWin32Context with the OSWWin32Context revision's class declarations and GLScene's window tracking
variables (see [the unit README](../../recovered/pascal-game-template-bodies-OSWWin32Track-20261202/README.md)). The
builder is the XTopology revision's (round 231's) with the names changed; verify.py is that revision's with
COUNT/BYTES 1/193. The layer is named OSWWin32Track because game-template-bodies-OSWWin32Context-20261202 exists.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.6` and `.7` (0x577B5C, 0x577B84:
the tracked window handles and their events) with the native names and unit, which compiled-typeinfo-tails-18-20261202
then owns through the body's patches. The variables bind to their native cells by their MAP symbols (owner decision
2026-12-01: BSS targets bind by the MAP symbol of a layer at the patch's compiled_target).

Owner decisions used: B3/B2 and V5 of the OSWWin32Context revision's declarations (unchanged).

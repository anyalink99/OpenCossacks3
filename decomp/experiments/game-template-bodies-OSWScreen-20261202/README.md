# Source revision: TryToAddToList and the finalization in their real unit OSWScreen

No byte credit. The accepted rows 0x57A5A4 (round 76, 322 B, `GB0057A5A4.sub_0057A5A4`) and 0x57A9A8 (round 143, 78 B,
`GB0057A9A8.Finalization`) move into one revision layer whose unit is the real OSWScreen with GLScene's video mode
record and variables (see [the unit README](../../recovered/pascal-game-template-bodies-OSWScreen-20261202/README.md)).
The builder is the XTopology revision's (round 231's) with the names changed; verify.py is that revision's with
COUNT/BYTES 2/400.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x57A498: vVideoModes) with
the native name and unit, which compiled-typeinfo-tails-20-20261202 then owns through the bodies' patches. The
variables bind to their native cells by their MAP symbols (owner decision 2026-12-01).

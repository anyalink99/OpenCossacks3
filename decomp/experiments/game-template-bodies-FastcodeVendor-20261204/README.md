# Source revision: the FastCode CPU vendor routine with its vendor ID table as a typed constant

No byte credit. The accepted row 0x4131F8 (round 136, 133 B, `GB004131F8.sub_004131F8`, IDR `_Unit9`) moves into the
revision layer [pascal-game-template-bodies-FastcodeVendor-20261204](../../recovered/pascal-game-template-bodies-FastcodeVendor-20261204/README.md)
whose unit is FastcodeCPUID (unit name evidenced by the game's PACKAGEINFO). The round declared the vendor table as a
`dep_008F2A3C` variable; the revision declares it as a typed constant `VendorIDString: array[0..10] of string[12]`
(owner decision Q-DATA9-1: identifier not evidenced in this repository - value, type and placement proved by the
compile). The builder is round 315's (as in the XPatternMask revision) with the names changed; verify.py is the
XPatternMask revision's verifier with COUNT/BYTES 1/133. targets.json = the round's boundaries plus the table.
Purpose: an initialized-globals batch (IG11 route) then owns 0x8F2A3C..0x8F2ACB (143 B); the `90` fill byte at
0x8F2ACB is then a DATA alignment fill (data-alignment-fill rule). Behavior and source-edit tests: pending.

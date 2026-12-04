# Source revision: the OSWObjects finalization with its two attribute names as initialized AnsiStrings

No byte credit. The accepted row 0x8793DC (round 10, 68 B, `GB008793DC.Finalization`, IDR `OSWObjects.Finalization`)
moves into the revision layer
[pascal-game-template-bodies-OSWObjectsTangent-20261204](../../recovered/pascal-game-template-bodies-OSWObjectsTangent-20261204/README.md)
whose unit is OSWObjects (PACKAGEINFO/IDR). The round declared `dep_008FAD8C, dep_008FAD90: AnsiString`; the revision
declares the initialized variables TangentAttribName = 'Tangent' and BinormalAttribName = 'Binormal' (owner decision
Q-DATA9-1: identifiers not evidenced - value, type and placement proved by the compile). The builder is round 315's with
the names changed; verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/68. Purpose: the AnsiString
pair route (initialized-globals-14 + compiled-literal-pools-7). Behavior and source-edit tests: pending.

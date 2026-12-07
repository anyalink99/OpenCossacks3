# Source revision: a terrain routine with its sign index table as a typed constant

No byte credit. The accepted row 0x8312D0 (round 136, 317 B, `GB008312D0.TV008312D0.sub_008312D0`, IDR
`XTerrainData.sub_008312D0`) moves into the revision layer
[pascal-game-template-bodies-SignIndices-20261207](../../recovered/pascal-game-template-bodies-SignIndices-20261207/README.md).
The round declared `dep_008FA722: array[0..9] of Byte`; the revision declares the typed constant
SignIndices: array[-2..2] of Byte = (0, 1, 2, 3, 4) (identifier not evidenced; value, type and placement proved by the
compile, owner decision Q-DATA9-1). Native 0x8FA720..0x8FA725 (5 B); the body reads it as `[reg + 0x8FA722]`
(element 0 of the low bound -2). The bytes 0x8FA722..0x8FA728 are declared in the frozen InitializedGlobals as
`G008FA722: array[0..5] of Byte = (2, 3, 4, 141, 64, 0)` (the object tail plus the `8D4000` fill): that declaration
is superseded by the versioned initialized-globals-v2 batch that pairs this typed constant (DATA14W, coordinator
order 2026-12-07); the frozen unit is not edited.
The builder and verifier are the SignedSteps revision's (game-template-bodies-SignedSteps-20261205: round 315's builder
with d7-declared-global-spans-v1, COORDINATOR Q-DATA11-2) with COUNT/BYTES 1/317. Wave 14 DATA14W.
Behavior and source-edit tests: pending.

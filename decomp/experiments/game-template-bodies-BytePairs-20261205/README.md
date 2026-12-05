# Source revision: a unit initialization with its two 2-byte globals as initialized variables

No byte credit. The accepted row 0x541840 (round 42, 38 B, `GB00541840.GB00541840`, IDR `_Unit160.Initialization`) moves into the
revision layer [pascal-game-template-bodies-BytePairs-20261205](../../recovered/pascal-game-template-bodies-BytePairs-20261205/README.md).
The round declared `dep_008F6140, dep_008F6141, dep_008F6144, dep_008F6145: Byte`; the revision declares the
initialized variables BytePairA, BytePairB: array[0..1] of Byte = (0, 0) (identifier not evidenced; value, type and
placement proved by the compile, owner decision Q-DATA9-1; DATA10's DCC32 oracle: each starts on a 4-byte boundary and
is followed by the 8BC0 fill, as natively at 0x8F6140..0x8F6147). The element [1] stores bind through the declared
global spans (Q-DATA11-2). Value bytes 4 B (0x8F6140/41, 0x8F6144/45); the two 2-byte fills stay for the DATA fill rule.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/38. Purpose: the value bytes (4 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

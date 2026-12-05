# Source revision: a terrain routine with its signed step table as a typed constant

No byte credit. The accepted row 0x831E10 (round 125, 454 B, `GB00831E10.TX.sub_00831E10`, IDR `XTerrainData.sub_00831E10`) moves into the
revision layer [pascal-game-template-bodies-SignedSteps-20261205](../../recovered/pascal-game-template-bodies-SignedSteps-20261205/README.md).
The round declared `dep_008FA718: array[0..255] of ShortInt`; the revision declares the typed constant
SignedSteps: array[0..4] of ShortInt = (-2, -1, 0, 1, 2) (identifier not evidenced; value, type and placement proved by
the compile, owner decision Q-DATA9-1). Native 0x8FA718..0x8FA71D (5 B); the `8D4000` fill after it stays for the DATA
fill rule.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/454. Purpose: the table (5 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

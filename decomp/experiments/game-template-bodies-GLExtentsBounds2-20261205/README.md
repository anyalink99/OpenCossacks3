# Source revision: a GLScene extent routine with cBigValue/cSmallValue as typed constants

No byte credit. The accepted row 0x505D98 (round 78, 329 B, `GB00505D98.TX.sub_00505D98`, IDR `OSWVectorFileObjects.sub_00505D98`) moves into the
revision layer [pascal-game-template-bodies-GLExtentsBounds2-20261205](../../recovered/pascal-game-template-bodies-GLExtentsBounds2-20261205/README.md).
The round declared `dep_008F5C98, dep_008F5C9C: Single`; the revision declares GLScene's typed constants
cBigValue: Single = 1e50 and cSmallValue: Single = -1e50 (GLVectorFileObjects GetExtents: names, type and values; 1e50
is +Inf in a Single, the native bytes 0000807F/000080FF), at unit level (COORDINATOR Q-DATA11-1), as DATA11's
GLExtentsBounds revision does for rounds 90/133. Native pair 0x8F5C98..0x8F5CA0 (8 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/329. Purpose: the pair (8 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

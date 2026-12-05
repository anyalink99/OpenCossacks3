# Source revision: a graph material routine with its glColorMaterial mode table as a typed constant

No byte credit. The accepted row 0x5422C0 (round 260, 1560 B, `GB005422C0sm.TX.sub_005422C0`, IDR `OSWGraph.sub_005422C0`) moves into the
revision layer [pascal-game-template-bodies-ColorMaterialModesSm-20261205](../../recovered/pascal-game-template-bodies-ColorMaterialModesSm-20261205/README.md).
The round declared `dep_008F6144: array[0..255] of Integer` (the read `[FD0*4 + 008F6144h]`, FD0 = 1..4, named
the address 4 bytes before the table, a 2-byte global of round 42); the revision declares the typed constant
ColorMaterialModes: array[1..4] of Integer = (GL_EMISSION, GL_AMBIENT, GL_DIFFUSE, GL_AMBIENT_AND_DIFFUSE)
(identifier not evidenced, owner decision Q-DATA9-1). Native table 0x8F6148..0x8F6158 (16 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/1560. Purpose: the table (16 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

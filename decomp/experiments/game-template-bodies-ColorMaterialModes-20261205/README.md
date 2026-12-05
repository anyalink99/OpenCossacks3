# Source revision: a material apply routine with its glColorMaterial mode table as a typed constant

No byte credit. The accepted row 0x813AC8 (round 117, 1318 B, `GB00813AC8.TX.sub_00813AC8`) moves into the
revision layer [pascal-game-template-bodies-ColorMaterialModes-20261205](../../recovered/pascal-game-template-bodies-ColorMaterialModes-20261205/README.md).
The round declared `dep_008FA680: array[0..255] of Integer` (the read `[F150*4 + 008FA680h]`, F150 = 1..4, named
the address 4 bytes before the table); the revision declares the typed constant ColorMaterialModes: array[1..4] of
Integer = (GL_EMISSION, GL_AMBIENT, GL_DIFFUSE, GL_AMBIENT_AND_DIFFUSE) (identifier not evidenced, owner decision
Q-DATA9-1). Native table 0x8FA684..0x8FA694; its last element 0x8FA690 is already owned (initialized-globals-20261130
G008FA690), so 12 B are new.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/1318. Purpose: 12 B of the table (0x8FA684..0x8FA690) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

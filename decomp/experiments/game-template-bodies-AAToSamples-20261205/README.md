# Source revision: a pbuffer pixel-format chooser with its anti-aliasing sample table as a typed constant

No byte credit. The accepted row 0x578238 (round 92, 770 B, `GB00578238.sub_00578238`, IDR `sub_00578238`) moves into the
revision layer [pascal-game-template-bodies-AAToSamples-20261205](../../recovered/pascal-game-template-bodies-AAToSamples-20261205/README.md).
The round declared `dep_008F6FF0: array[0..255] of Integer` (the read `[F1C*4 + 008F6FF0h]`, F1C = 2..5, named the
address 4 bytes before the table, the last cell of Classes.UtilWindowClass); the revision declares the typed constant
cAAToSamples: array[1..5] of Integer = (1, 2, 2, 4, 4) (WGL_SAMPLES_ARB by anti-aliasing mode; GLScene's name for this
pattern, not evidenced by the repository snapshots: owner decision Q-DATA9-1). Native table 0x8F6FF4..0x8F7008 (20 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/770. Purpose: the table (20 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

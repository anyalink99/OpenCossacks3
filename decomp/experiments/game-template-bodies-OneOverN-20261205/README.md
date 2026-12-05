# Source revision: an atmosphere sampler with its reciprocal table as a typed constant

No byte credit. The accepted row 0x7FF020 (round 92, 467 B, `GB007FF020.sub_007FF020`, IDR `OSWAtmosphere.sub_007FF020`) moves into the
revision layer [pascal-game-template-bodies-OneOverN-20261205](../../recovered/pascal-game-template-bodies-OneOverN-20261205/README.md).
The round declared `dep_008FA624: array[0..10] of Single` (the read `[N*4 + 008FA624h]`, N = 2..10, named the
address 8 bytes before the table, which holds two AnsiString cells of another table); the revision declares the typed
constant OneOverN: array[2..20] of Single = (1/2, .., 1/20) (identifier not evidenced; value, type and placement
proved by the compile, owner decision Q-DATA9-1). Native table 0x8FA62C..0x8FA678 (76 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/467. Purpose: the table (76 B) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.

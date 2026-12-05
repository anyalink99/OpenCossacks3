# Source revision: a camera routine with its Z axis vector as an initialized variable

No byte credit. The accepted row 0x55F5B0 (round 110, 2116 B, `GB0055F5B0.TX.sub_0055F5B0`, IDR `sub_0055F5B0`) moves into the
revision layer [pascal-game-template-bodies-ZAxisVector-20261205](../../recovered/pascal-game-template-bodies-ZAxisVector-20261205/README.md).
The round declared `dep_008FCA04: ^TV3` (the native imported-data cell 0x8FCA04 modelled as a pointer variable);
the revision passes ZAxisVector: TV3 = (0, 0, 1), an initialized variable of the companion unit GC0055F5B0 (identifier
not evidenced, owner decision Q-DATA9-1) reached through its imported-data cell. Native object 0x8F4B14 (12 B) and its
cell 0x8FCA04 (4 B); the Single 1.0 at 0x8F4B20 stays native (no reader evidence that it belongs to the object).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/2116. Purpose: the vector and its cell (16 B) through an initialized-globals copy (cell mode 'both': the object and its imported-data cell).
Behavior and source-edit tests: pending.

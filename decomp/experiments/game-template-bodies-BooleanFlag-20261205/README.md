# Source revision: a Boolean getter with its flag as an initialized variable

No byte credit. The accepted row 0x611250 (round 9, 8 B, `GB00611250.sub_00611250`, IDR `sub_00611250`) moves into the
revision layer [pascal-game-template-bodies-BooleanFlag-20261205](../../recovered/pascal-game-template-bodies-BooleanFlag-20261205/README.md).
The round declared `dep_008FCD0C: P00611250` (^Boolean; the native imported-data cell 0x8FCD0C); the revision
returns BooleanFlag: Boolean = False, an initialized variable of the companion unit GC00611250 (identifier not
evidenced, owner decision Q-DATA9-1) read through its imported-data cell. Native object 0x8FA2E8 (1 B + 3 B DCC32 fill)
and its cell 0x8FCD0C (4 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/8. Purpose: the flag and its cell (8 B) through an initialized-globals copy (cell mode 'both': the object and its imported-data cell).
Behavior and source-edit tests: pending.

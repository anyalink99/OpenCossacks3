# Source revision: a terrain brush routine with its sampled height as an initialized variable

No byte credit. The accepted row 0x59BAF8 (round 78, 380 B, `GB0059BAF8.TV0059BAF8.sub_0059BAF8`, IDR `_Unit266.sub_0059BAF8`) moves into the
revision layer [pascal-game-template-bodies-TerrainSampleHeight-20261205](../../recovered/pascal-game-template-bodies-TerrainSampleHeight-20261205/README.md).
The round declared `dep_008FCCD0: PSingle` (the native imported-data cell 0x8FCCD0 modelled as a pointer variable);
the revision writes and reads TerrainSampleHeight: Single = 0, an initialized variable of the companion unit GC0059BAF8
(identifier not evidenced, owner decision Q-DATA9-1) reached through its imported-data cell. Native object 0x8F617C (4 B,
initialized 0.0 in DATA) and its cell 0x8FCCD0 (4 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/380. Purpose: the height and its cell (8 B) through an initialized-globals copy (cell mode 'both': the object and its imported-data cell).
Behavior and source-edit tests: pending.

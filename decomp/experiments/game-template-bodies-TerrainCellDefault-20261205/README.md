# Source revision: a terrain cell accessor with its default cell as a typed constant

No byte credit. The accepted row 0x59B808 (round 82, 76 B, `GB0059B808.TX.sub_0059B808`, IDR `_Unit266.sub_0059B808`) moves into the
revision layer [pascal-game-template-bodies-TerrainCellDefault-20261205](../../recovered/pascal-game-template-bodies-TerrainCellDefault-20261205/README.md).
The round declared `dep_008FC33C: TG` (the native imported-data cell 0x8FC33C modelled as a class-reference variable,
read at +8); the revision reads DefaultTerrainCell.V, where DefaultTerrainCell: TRec = (A: 0; B: 0; V: (1, 1, 1, 1)) is
a typed constant of the companion unit GC0059B808 (the grid's own cell type TRec; identifier not evidenced, owner
decision Q-DATA9-1) read through its imported-data cell, as the GLColorVectors revision reads clrYellow. Native object
0x8F6164..0x8F617C (24 B, read whole by sub_0059B854 of the same round) and its cell 0x8FC33C (4 B).
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/76. Purpose: the default cell and its cell (28 B) through an initialized-globals copy (cell mode 'both': the object and its imported-data cell).
Behavior and source-edit tests: pending.

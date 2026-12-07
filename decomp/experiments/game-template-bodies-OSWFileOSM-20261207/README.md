# Source revision: TOSWOSMVectorFile.SaveToStream in its real unit with the frame name as a typed constant

No byte credit. The accepted row 0x553F4C (round 357, 1,079 B, `GB00553F4C_B1.TOSWOSMVectorFile.SaveToStream`) moves
into the revision layer [pascal-game-template-bodies-OSWFileOSM-20261207](../../recovered/pascal-game-template-bodies-OSWFileOSM-20261207/README.md)
as `OSWFileOSM.TOSWOSMVectorFile.SaveToStream`: the unit is renamed to its IDR name and the 16-character frame record
name is the typed constant FrameName (native 0x8F6214) instead of dep_008F6214. build.py is round 357's with the names
changed; verify.py is the SetResultConstants revision's verifier with COUNT/BYTES 1/1,079; targets.json is round
357's with the unit renamed. Dry build: 1 function, 1,079 B matched.

Purpose: initialized-globals-28 owns the native object 0x8F6214 (16 B) from this layer's compiled value. Behavior and
source-edit tests: pending.

# Source revision: two GLScene extent routines with their extent seeds as typed constants

No byte credit. The accepted rows 0x4F2DAC (round 90, 187 B, `GB004F2DAC.TX.sub_004F2DAC`, IDR `OSWMesh.sub_004F2DAC`)
and 0x509758 (round 133, 219 B, `GB00509758.TX.sub_00509758`, IDR `OSWVectorFileObjects.sub_00509758`) move into the
revision layer [pascal-game-template-bodies-GLExtentsBounds-20261205](../../recovered/pascal-game-template-bodies-GLExtentsBounds-20261205/README.md).
The rounds declared `dep_008F5BDC, dep_008F5BE0: Single` and `dep_008F5CB4, dep_008F5CB8: Single`; the revision declares
in each unit GLScene's typed constants cBigValue: Single = 1e50 and cSmallValue: Single = -1e50 (GLMesh.pas
TVertexList.GetExtents / GLVectorFileObjects.pas GetExtents: names, type and values; 1e50 is +Inf in a Single, the
native bytes 0000807F/000080FF). GLScene declares them local to GetExtents; they are unit-level here (question
Q-DATA11-1, COORDINATOR). The builder is round 315's with the names changed; verify.py is the FastcodeVendor revision's
verifier with COUNT/BYTES 2/406. Purpose: the two pairs (16 B) through an initialized-globals-13 copy. Behavior and
source-edit tests: pending.

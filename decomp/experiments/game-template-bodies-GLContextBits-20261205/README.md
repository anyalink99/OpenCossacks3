# Source revision: the frmConfig GPU test with GLScene's colour/depth bit tables as typed constants

No byte credit. The accepted row 0x8EC7A8 (round 318, 1,497 B, `GB008EC7A8_OUT5.TestRendering`, IDR
`frmConfig.sub_008EC7A8`, profile d7-except-complete-multiframe-v1) moves into the revision layer
[pascal-game-template-bodies-GLContextBits-20261205](../../recovered/pascal-game-template-bodies-GLContextBits-20261205/README.md).
The round declared `dep_008FB9C4, dep_008FB9DC: Integer`; the revision declares GLScene's typed constants
cColorDepthToColorBits: array[cdDefault..cdFloat128bits] of Integer = (24, 8, 16, 24, 64, 128) and
cDepthPrecisionToDepthBits: array[dpDefault..dp32bits] of Integer = (24, 16, 24, 32) (names, types and values from
GLScene.pas TGLSceneBuffer.SetupRCOptions; the native tables 0x8FB9C4/0x8FB9DC hold exactly these values and the test
reads the default entries). GLScene declares them local to SetupRCOptions; they are unit-level here so that the compile
publishes them (question Q-DATA11-1, COORDINATOR). The builder is round 315's (= round 318's) with the names changed;
verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/1497. Purpose: the two tables (40 B) through an
initialized-globals-13 copy. Behavior and source-edit tests: pending.

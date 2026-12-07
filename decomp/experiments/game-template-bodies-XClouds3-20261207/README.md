# Source revision: XClouds v3, the cloud's reset in its real unit

No byte credit. The accepted row 0x59094C (save-replay-06, pascal-environment-state, 132 B,
`C3EnvironmentState.TCloudItem.Reset`) moves into the revision layer
[pascal-game-template-bodies-XClouds3-20261207](../../recovered/pascal-game-template-bodies-XClouds3-20261207/README.md)
as `XClouds.TXCloud.Reset` (save-replay-06 keeps its other rows; partial revision as in the XDMScript revision). The
material options are the set literal `[moNoLighting]` (natively the routine's pool 0x5909D0 = 02 00 00 00); the
default position is VectorGeometry's NullHmgPoint read through the imported-data cell 0x8FC308 (cell binding of the
round 30 convention, companion unit GCVectorGeometry). The builder is round 315's with the names changed; verify.py is
the SetResultConstants revision's verifier with COUNT/BYTES 1/132. Dry build: 1 function, 132 B matched; the compiled
bytes after the body equal native 0x5909D0..0x5909D4.

Purpose: a compiled-body-trailers batch owns the 4-byte trailer 0x5909D0..0x5909D4. Behavior and source-edit tests:
pending.

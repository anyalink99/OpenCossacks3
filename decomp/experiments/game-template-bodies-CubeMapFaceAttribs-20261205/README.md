# Source revision: the pbuffer cube-map target setter with its attribute list as an initialized variable

No byte credit. The accepted row 0x578C44 (round 228, 51 B, `GB00578C44_P4a.TOSWWin32Context.SetPBufferTarget`, IDR
`TOSWWin32Context.vmt[2]`) moves into the revision layer
[pascal-game-template-bodies-CubeMapFaceAttribs-20261205](../../recovered/pascal-game-template-bodies-CubeMapFaceAttribs-20261205/README.md).
The round declared `dep_008F7010: array[0..2] of Integer`; the revision declares the initialized variable
CubeMapFaceAttribs: array[0..2] of Integer = (WGL_CUBE_MAP_FACE_ARB ($207C), 0, 0) (owner decision Q-DATA9-1:
identifier not evidenced - value, type and placement proved by the compile; the unit name stays the round's stand-in).
The builder is round 315's with the names changed; verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES
1/51. Purpose: the list (12 B) through an initialized-globals-13 copy. Behavior and source-edit tests: pending.

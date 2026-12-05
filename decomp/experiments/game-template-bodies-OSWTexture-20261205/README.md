# Source revision: the cube map image's Assign in its real unit OSWTexture (v1)

No byte credit. The accepted row 0x4EB25C (round 81, 102 B, `GB004EB25C.TC004E7644.Assign`) moves into one revision
layer whose unit is the real OSWTexture with its first ten classes in native order (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWTexture-20261205/README.md)). The builder is the
XSpacePartition revision's (round 315's with vmt-real-name-v1) with the names changed and REAL_CLASSES =
TOSWCubeMapImage; verify.py is that revision's with COUNT/BYTES 1/102. Round 81's layer keeps its other rows (a
partial revision).

Purpose: TOSWCubeMapImage declares the unit's managed static array of the six face file names, `.11` (0x4E7630,
`array[cmtPX..cmtNZ] of string`). The library body links the class (`Pointer(TOSWCubeMapImage)`, as in the XMapCover
v1 revision; a class only tested by `is` is not linked by Delphi 7), so the compile emits its VMT, whose InitTable
names `.11` with the native name. A compiled-typeinfo-tails batch with the InitTable witness (Q-ANONJ-2, COORDINATOR)
then owns the record.

Bindings: none in targets.json; TPersistent.Assign (`inherited`), System.@IsClass and System.@LStrAsg by name; the
`is` test's class reference by vmt-real-name-v1 (native name, InstanceSize 0x60 and parent TOSWTextureImage equal the
compiled ones). TPicture.Assign and Invalidate are virtual calls (slots 2 and 13).

Owner/coordinator decisions used: Q-META6-1 A (the other classes as type stubs), Q-ANONJ2-2 (a) (vmt-real-name-v1),
V2 (two fork slots of TOSWTextureImage as placeholders), B2 (the bitmap field typed TPersistent), B3 (GLScene names),
Q-ANONL-2 (COORDINATOR: unlinked classes keep their places for the numbering). Behavior and source-edit tests: pending.

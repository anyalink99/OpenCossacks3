# Source revision v2 of OSWTexture-20261205: the cube map image's published section (wave 14 CLS21)

No byte credit. The one accepted row of the revision layer
[game-template-bodies-OSWTexture-20261205](../game-template-bodies-OSWTexture-20261205/README.md) (0x4EB25C,
TOSWCubeMapImage.Assign, 102 B) moves unchanged into this layer (the v1 layer is fully retired, source revision v3,
owner decision Q-ANONI3). The sources are v1's with one change (COORDINATOR 2026-12-09, extension of the XCameraTrack2
precedent): v1 declared TOSWCubeMapImage's layout without its published properties, a real divergence from the game's
TypeInfo 0x4E76FC (own published property count 0 against 6). v2 adds GLScene's published section PicturePX, PictureNX,
PicturePY, PictureNY, PicturePZ, PictureNZ (index cmtPX..cmtNZ = 0..5); reader and writer are the boundaries of the
installed bodies GetPicture 0x4EB578 (pilot-bodies-20261122) and SetPicture 0x4EB560 (glscene-scene-batch pass08)
(dep_<VA>; no placeholder of an uninstalled body). The builder and verify.py are v1's with the names changed. Dry
build: 1 function, 102 B matched.

Purpose: with the layer's TOSWCubeMapImage equal to the native TypeInfo, its InstanceSize and InitTable rows
(0x4E7668, 0x4E76DE..0x4E76E5) can be owned (class witness route 54). Behavior and source-edit tests: pending.

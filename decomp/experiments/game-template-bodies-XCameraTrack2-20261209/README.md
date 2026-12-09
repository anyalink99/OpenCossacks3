# Source revision v2 of XCameraTrack-20261204: the camera track list's published section (wave 14 FREE20)

No byte credit. The one accepted row of the published revision layer
[game-template-bodies-XCameraTrack-20261204](../game-template-bodies-XCameraTrack-20261204/README.md) (0x598138,
TXCameraTrack.PrepareMove, 1,355 B) moves unchanged into this layer (the v1 layer is fully retired, source revision
v3, owner decision Q-ANONI3). The sources are v1's with one change (COORDINATOR 2026-12-08): v1 declared
TXCameraTrackList's layout without its published properties, a real divergence from the game's TypeInfo 0x597928 that
made the class witness routes refuse the class (own published property count 0 against 6). v2 adds the published
section in its native order (Camera, DateTimeManager, CurrentTrackIndex, CurrentTrackName, Enable, Cadencer); the
accessors are boundaries of the installed bodies (dep_<VA>: 0x599888, 0x59988C, 0x599890, 0x5998AC, 0x5998E4,
0x599900, 0x599904, IDR XCameraTrack.TXCameraTrackList.Set*/GetCurrentTrackName, all accepted; no placeholder of an
uninstalled body). FDateTimeManager / FCadencer take their real classes (B2 ancestors TObject / TComponent before),
declared as type stubs (owner decision Q-META6-1 A) in their native units XDateTimeManager (detached TypeInfo
0x872AE0) and OSWCadencer (TypeInfo 0x50A294). The builder and verify.py are v1's with the names changed. Dry build:
1 function, 1,355 B matched.

Purpose: with the layer's TXCameraTrackList equal to the native TypeInfo, the class witness routes' declaration of
the class (route 34) is no longer contradicted, and its InstanceSize row (0x5978B0, 4 B) can be owned.
Audit (after 100%): the two type stubs (unify with the class witness declarations of TXDateTimeManager /
TOSWCadencer). Behavior and source-edit tests: pending.

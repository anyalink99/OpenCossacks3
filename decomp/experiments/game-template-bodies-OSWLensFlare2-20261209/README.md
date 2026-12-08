# Source revision v2 of OSWLensFlare-20261204: the lens flare's published section (wave 14 CLS21)

No byte credit. The one accepted row of the revision layer
[game-template-bodies-OSWLensFlare-20261204](../game-template-bodies-OSWLensFlare-20261204/README.md) (0x582090,
TOSWLensFlare.SetResolution, 267 B) moves unchanged into this layer (the v1 layer is fully retired, source revision v3,
owner decision Q-ANONI3). The sources are v1's with one change (COORDINATOR 2026-12-09, extension of the XCameraTrack2
precedent): v1 declared TOSWLensFlare's layout without its published properties, a real divergence from the game's
TypeInfo 0x57F3A8 that made the class witness routes refuse the class (own published property count 0 against 24).
v2 adds the published section in its native order with the native defaults and stored specifiers. Readers and the
FlareIsNotOccluded/Dynamic writers are fields; the other writers and the stored functions StoreSqueeze 0x582008 /
StoreStreakWidth 0x58204C are boundaries of installed ledger bodies (dep_<VA>: 0x581F44, 0x581F60, 0x581F7C, 0x581F98,
0x581FB4, 0x581FD0, 0x581FE0, 0x581FF0, 0x582024, 0x582034, 0x582068, 0x582080, 0x58219C, 0x5821B4, 0x5821DC; no
placeholder of an uninstalled body); Resolution is written by this layer's own installed body SetResolution (Q-CLS21-1).
The six republished properties need GLScene's public properties of TOSWBaseSceneObject: the companion OSWScene takes
FREE20's OSWSceneRenderPoint2 additions exactly (public properties with dep_<VA> accessors of installed OSWScene bodies,
the slot-14 SetVisible parameter, TOSWCustomSceneObject.Hint, TOSWImmaterialSceneObject with its 15-property published
section), and FPreRenderPoint takes its real class TOSWRenderPoint (B2 ancestor TOSWBaseSceneObject before), declared as a
type stub (owner decision Q-META6-1 A; the native class has own fields). The builder and verify.py are v1's with the
names changed. Dry build: 1 function, 267 B matched.

Purpose: with the layer's TOSWLensFlare equal to the native TypeInfo, the class witness routes are no longer
contradicted, and its InstanceSize and InitTable rows (0x57F294, 0x57F376..0x57F395) can be owned (route 54).
Audit (after 100%): the type stub TOSWRenderPoint (unify with the OSWSceneRenderPoint declaration). Behavior and
source-edit tests: pending.

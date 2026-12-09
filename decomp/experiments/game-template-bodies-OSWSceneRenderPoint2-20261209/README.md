# Source revision v2 of OSWSceneRenderPoint-20261207: the immaterial scene object's published section (wave 14 FREE20)

No byte credit. The six accepted rows of the published revision layer
[game-template-bodies-OSWSceneRenderPoint-20261207](../game-template-bodies-OSWSceneRenderPoint-20261207/README.md)
(TOSWRenderPoint.RegisterCallBack 0x4CEF34, UnRegisterCallBack 0x4CEFB0, Clear 0x4CF0AC; TOSWSceneBuffer
PopModelViewMatrix 0x4D19AC, PushProjectionMatrix 0x4D19F8, PopProjectionMatrix 0x4D1A54; 700 B) move unchanged into
this layer (the v1 layer is fully retired, source revision v3, owner decision Q-ANONI3). The sources are v1's with one
change (COORDINATOR 2026-12-08): v1 declared TOSWImmaterialSceneObject without the 15 properties its native TypeInfo
publishes (GLScene TGLImmaterialSceneObject), so the layer's TOSWCameraInvariantObject and TOSWRenderPoint compiled
with a total property count of 2 against the native 17 and the class witness routes refused them (and TXSkyDome
below the camera-invariant object). v2 publishes them: TOSWBaseSceneObject declares GLScene's public properties with
its fields and dep_<VA> boundaries of the installed accessor bodies (0x4CB1B4, 0x4CB374, 0x4CB524, 0x4CB5E4, 0x4CB5F4,
0x4CB604, 0x4CB6C4, 0x4CB6D0, 0x4CC340, 0x4CC354, 0x4CC37C, 0x4CC3B4, 0x4CC3C0, 0x4CC3CC, 0x4CC3E4, 0x4CC418,
0x4CC430; all accepted, no placeholder of an uninstalled body), the virtual slot-14 placeholder 0x4CC3A4 (the Visible
setter) takes GLScene's Boolean parameter, and TOSWCustomSceneObject declares the public Hint. Declaration order,
layouts, VMT slots and the anonymous numbering (`.1`-`.30`) are unchanged. The builder and verify.py are v1's with the
names changed. Dry build: 6 functions, 700 B matched.

Audit (after 100%): the memberless TOSWSceneObject stub of this layer (unify with the class witness declaration).
Behavior and source-edit tests: pending.

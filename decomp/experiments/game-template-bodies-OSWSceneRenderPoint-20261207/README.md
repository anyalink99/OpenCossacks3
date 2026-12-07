# Source revision: the render point's callback-array routines in their real unit OSWScene

No byte credit. The three accepted rows of library-glscene-renderpoint-arrays-20261121 (RegisterCallBack 0x4CEF34,
121 B; UnRegisterCallBack 0x4CEFB0, 251 B; Clear 0x4CF0AC, 89 B; IDR `OSWScene.sub_<VA>`), compiled there as methods
of the borrowed view TRenderPointView (a 164-byte gap array for the inherited fields), move into one revision layer
whose unit is the real OSWScene, as methods of TOSWRenderPoint (see [the unit README](../../recovered/pascal-game-template-bodies-OSWSceneRenderPoint-20261207/README.md)).
The library layer keeps no row (fully retired, owner decision Q-ANONI3). The builder is the OSWVFO BuildList
revision's with the names changed; verify.py is that revision's with COUNT/BYTES 6/700. The scene buffer's three
matrix-stack routines (PopModelViewMatrix 0x4D19AC, 74 B, fast-script-98ae; PushProjectionMatrix 0x4D19F8, 91 B, round 136; PopProjectionMatrix 0x4D1A54, 74 B,
round 142) move in as methods of TOSWSceneBuffer (one row each retired from those layers, none emptied).
PushModelViewMatrix (0x4D1950) stays in glscene-lifecycle-svn-2004-06-30-GLScene: its original proof is
glscene-lifecycle-20261025/pass06/report.json, which record v7 cannot join (no single original proof). The bodies' text is the
library layer's (GLScene 2004's TGLRenderPoint routines) with the class renamed.

Purpose: the render point's FCallBacks / FFreeCallBacks are OSWScene's anonymous `.18`/`.19` (native records
0x4C7A58/0x4C7A7C, element size 8, unowned). In the real unit (14 classes before the render point `.1`-`.14`, the two
unexplained ordinals `.15`/`.16`, owner decision 2026-12-07, TOSWRenderPoint `.17`) the compile emits them with the
native names, element sizes and unit, and a compiled-typeinfo-tails batch pairs them through the bodies' TypeInfo
patches. Likewise TOSWSceneBuffer's FModelViewMatrixStack/FProjectionMatrixStack are `.29`/`.30` (0x4C8B14/0x4C8B38,
element size 64) after the five stubs `.20`-`.24`, Gap3-Gap5 `.25`-`.27` (owner decision 2026-12-07) and the buffer `.28`.

Bindings (targets.json): none besides the RTL (bound by IDR name). Behavior and source-edit tests: pending.

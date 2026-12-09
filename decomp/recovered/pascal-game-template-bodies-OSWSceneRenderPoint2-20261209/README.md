# Real unit OSWScene: the render point's callback arrays (source revision v2, no byte credit)

v2 (FREE20, wave 14): TOSWImmaterialSceneObject publishes its 15 native properties (GLScene's public
properties of TOSWBaseSceneObject with dep_<VA> boundaries of the installed accessors, TOSWCustomSceneObject's public
Hint, the slot-14 Visible setter with its Boolean parameter). Everything else as v1.

`OSWScene.pas` declares the native unit's classes in their VMT order (the 23 classes all builds of the fork link with
TypeInfo, and EOpenGLError) and implements the three accepted routines of library-glscene-renderpoint-arrays-20261121
as `TOSWRenderPoint.RegisterCallBack/UnRegisterCallBack/Clear` (0x4CEF34, 0x4CEFB0, 0x4CF0AC; 461 B), and the scene
buffer's matrix stacks as `TOSWSceneBuffer.PopModelViewMatrix/PushProjectionMatrix/PopProjectionMatrix` (0x4D19AC
of fast-script-98ae, 0x4D19F8 of round 136, 0x4D1A54 of round 142; 239 B; GLScene 2004 text). Together 6 bodies /
700 B. PushModelViewMatrix (0x4D1950, glscene-lifecycle-svn-2004-06-30-GLScene) stays in its layer: its only original
proof is the pass06 report.json, which the source-revision record (v7) cannot join; moving it needs a record tool
that accepts that proof shape. Evidence for
every declaration is in the unit header.

* TOSWBaseSceneObject, TOSWCustomSceneObject, TOSWImmaterialSceneObject, TOSWSceneObject and the behaviour/effect
  classes: the WideDelimiters revision's declarations (reordered to the native VMT order; forward declarations of
  TOSWBehaviours/TOSWObjectEffects). TOSWCameraInvariantObject: class-metadata-witness-43. TOSWRenderPoint: GLScene's
  FCallBacks/FFreeCallBacks at +A8/+AC (InstanceSize $B0, InitTable 0x4C7B9x lists both). TOSWSceneBuffer: the fields
  +18..+AC of round 270's accepted view (GB004D10C8_CL2) with GLScene's names (FModelViewMatrix/FModelViewMatrixStack
  for the view's FViewMatrix/FViewMatrixStack); FRenderingContext as TObject (owner decision B2; the view says
  TOSWContext). Every declared field is accessed by an accepted body, so no FUnknown filler is used; the fields after
  +AC are not described. Other classes: member-less
  type stubs with their native parents (Q-META6-1 A).
* Anonymous TypeInfo: `.1`-`.14` classes, `.15`/`.16` Gap1/Gap2, `.17` TOSWRenderPoint, `.18`/`.19` its arrays,
  `.20`-`.24` the five stubs, `.25`-`.27` Gap3-Gap5, `.28` TOSWSceneBuffer, `.29`/`.30` its stacks (0x4C8B14/0x4C8B38).

Owner decision 2026-12-07 (post-100% naturalness audit list): `Gap1: record end;` and `Gap2: record end;` (unit-level
variables in the interface, separate declarations so that each takes one ordinal) fill the two ordinals before the
render point that no build explains (GLScene 2004 has TGLObjectPreEffect/TGLObjectAfterEffect there, which no build
of the fork links; the fork has TOSWObjectPrePostEffect instead). Their exact positions are not known. Likewise
`Gap3`, `Gap4`, `Gap5` fill the three ordinals between TOSWFogEnvironment and TOSWSceneBuffer (GLScene 2004 has
TPickRecord/TGLPickList there; not declared, coordinator decision 2026-12-07).

Companion units: OSWCollection, OSWMisc, OSWVectorTypes, OSWPersistentClasses (WideDelimiters revision, unchanged);
OSWTexture, OSWGeometry, OSWState (XDecal revision, unchanged; TRenderContextInfo is the parameter type of
TDirectRenderEvent only). Eliminated dependency: the view TRenderPointView and its gap array. Remaining: the unit's
other routines stay with their layers; TOSWSceneBuffer's fields after +AC are not declared.
Eliminated dependency (bodies 4-6): the
borrowed views of rounds 136/142 (GB004D19F8/GB004D1A54) and the old GLScene/fast-script classes for these rows.
Behavior and source-edit tests: pending.

# Real unit OSWScene: the render point's callback arrays (source revision, no byte credit)

`OSWScene.pas` declares the native unit's classes in their VMT order (the 23 classes all builds of the fork link with
TypeInfo, and EOpenGLError) and implements the three accepted routines of library-glscene-renderpoint-arrays-20261121
as `TOSWRenderPoint.RegisterCallBack/UnRegisterCallBack/Clear` (0x4CEF34, 0x4CEFB0, 0x4CF0AC; 461 B). Evidence for
every declaration is in the unit header.

* TOSWBaseSceneObject, TOSWCustomSceneObject, TOSWImmaterialSceneObject, TOSWSceneObject and the behaviour/effect
  classes: the WideDelimiters revision's declarations (reordered to the native VMT order; forward declarations of
  TOSWBehaviours/TOSWObjectEffects). TOSWCameraInvariantObject: class-metadata-witness-43. TOSWRenderPoint: GLScene's
  FCallBacks/FFreeCallBacks at +A8/+AC (InstanceSize $B0, InitTable 0x4C7B9x lists both). Other classes: member-less
  type stubs with their native parents (Q-META6-1 A).
* Anonymous TypeInfo: `.1`-`.14` classes, `.15`/`.16` Gap1/Gap2, `.17` TOSWRenderPoint, `.18`/`.19` its arrays.

Owner decision 2026-12-07 (post-100% naturalness audit list): `Gap1: record end;` and `Gap2: record end;` (unit-level
variables in the interface, separate declarations so that each takes one ordinal) fill the two ordinals before the
render point that no build explains (GLScene 2004 has TGLObjectPreEffect/TGLObjectAfterEffect there, which no build
of the fork links; the fork has TOSWObjectPrePostEffect instead). Their exact positions are not known.

Companion units: OSWCollection, OSWMisc, OSWVectorTypes, OSWPersistentClasses (WideDelimiters revision, unchanged);
OSWTexture, OSWGeometry, OSWState (XDecal revision, unchanged; TRenderContextInfo is the parameter type of
TDirectRenderEvent only). Eliminated dependency: the view TRenderPointView and its gap array. Remaining: the unit's
other routines stay with their layers; TOSWSceneBuffer's layout and matrix stacks (`.29`/`.30`) are not declared.
Behavior and source-edit tests: pending.

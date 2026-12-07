# Source revision: the mesh object renderer TMeshObject.BuildList in its real unit OSWVectorFileObjects

No byte credit. The accepted row 0x4FA860 (round 146, 1,079 B, `GB004FA860.TMO.sub_004FA860`) moves into one revision
layer whose unit is the real OSWVectorFileObjects, as TMeshObject.BuildList (IDR name `sub_004FA860`, inside the
unit's code segment 0x4F2B0C..0x50A294; see [the unit README](../../recovered/pascal-game-template-bodies-OSWVFOBuildList-20261207/README.md)).
The builder is the XPattern Stand revision's (round 315's) with the names changed; verify.py is that revision's with
COUNT/BYTES 1/1079. Round 146's layer keeps its other rows (a partial revision).

Purpose: BuildList's local `array of Boolean` (gotTexCoordsEx) is OSWVectorFileObjects' anonymous `.35` (native
record 0x4FA834, name '.53' with the digits reversed; 0x4FA82E..0x4FA85F unowned: round 146 names it after its
template unit). In the real unit (32 classes `.1`-`.32`, the implementation section `.33`, the unexplained ordinal
`.34`, owner decision 2026-12-07) the compile emits it with the native name, element size and unit, and a
compiled-typeinfo-tails batch pairs it through the body's TypeInfo patch.

Type reconciliation with round 146's views: the mesh object, its lists and the face groups are the real classes
(TMeshObject on TBaseMeshObject with the accepted mesh-geometry layout, TAffineVectorList/TVectorList with GLScene's
Count/List, TFaceGroup with its virtual BuildList at the native slot +44 after TPersistentObject's slots, TFaceGroups
with GetFaceGroup); round 146's views TMO, TVL, TCL, TFG, TFGs, TLst and the anonymous options set are eliminated.
The render context, the state cache and the library material stay round 146's borrowed views (companion GB004FA860):
the accepted declarations of the render context name the field at +4C lightmapLibrary, while the native code keeps
the material library there (see GB004FA860).

Bindings (targets.json): round 146's 17 dep_<VA> boundaries of this body, renamed for the moved declarations (the
mesh object's and face group list's own routines and the render-group counter in OSWVectorFileObjects, the GL
thunks in GC004FA860). Behavior and source-edit tests: pending.

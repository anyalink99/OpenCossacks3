# TypeInfo PropCount of chains that redeclare a published property (version 3, owner question Q-TINFO-2)

Version 3 of [class-typeinfo-counts-20261130](../class-typeinfo-counts-20261130/README.md) (wave 13 TINFO). The
declaration list is version 2's, read in place (the editor-type-declarations and detached-class-type-headers lists plus
TObject); model, producer, adapter and replay are the accepted editor-type-declarations ones; chunk prefix
`class_typeinfo_counts_32/`.

## Rule

Version 2 excluded 23 classes because a class of their chain redeclares an inherited published name ("a redeclared
property replaces the inherited entry"), so PropCount is not the sum of the published lists, and 27 classes whose chain
leaves the declarations. Version 3 computes PropCount as the number of **distinct** published names of the class and
its ancestors (declare.distinct_count; equal to version 2's sum when nothing is redeclared) and adds
[types-v3.json](types-v3.json): the four VCL ancestors TControl (9 published), TScrollingWinControl (2), TCustomForm (0)
and TGraphic (0), each required to equal `official_class()` of the pinned official Delphi 7 unit (Controls, Forms,
Graphics: the single non-forward class declaration, its ancestor and its published property names in order). The
declared TPersistent/TComponent/TWinControl/TForm/TBitmap entries of the predecessor lists equal the official units too.
Every value is computed from the declarations before the native comparison (0 mismatches).

The rule is tied to the pinned compiler: verify.py `oracle()` compiles a probe with DCC32 ($M+ TA with published X, Y;
TB = class(TA) redeclaring `property X default 5;` and adding Z) and requires PropCount TA = 2, TB = 3 (own PropData
count 2). Lab check (wave 13 TINFO): the same program printing GetTypeData(TB.ClassInfo)^.PropCount prints 3.

## Selection (inventory v6 of main 082211925, C:/Temp/integ10/inv-m10): 33 fields, 66 B

PropCount of TOSWSceneObject, TOSWMesh, TOSWBaseMesh, TOSWPerlinPFXManager, TOSWSpaceText, TOSWSpaceText2D,
TOSWHeightField, TXBaseActor, TXLODActor, TXCoverMesh, TXSkyDome, TXParticleCube, TXTerrainBorders, TOSWTrail, TXDecal,
TXSoundVolume, TOSWLineBase, TOSWNodedLines, TOSWLines, TOSWParticleFXManager, TOSWDynamicPFXManager,
TOSWLifeColoredPFXManager, TOSWBaseSpritePFXManager (redeclaring chains); TExecuteForm, TAIXEditor, TAIXArgsEditor,
TAIXVarsEditor, TFrmScriptFields, TFormStateMachines, TFormDWSDebugger, TFormConfig (TForm chain, 94), TOSWSceneViewer
(TWinControl chain, 49) and TTGAImage (TGraphic chain) (recovery-targets.json, 2 B each). 7 classes still have an
undeclared root.

Full EXE checkpoint, source-edit and runtime stages are pending.

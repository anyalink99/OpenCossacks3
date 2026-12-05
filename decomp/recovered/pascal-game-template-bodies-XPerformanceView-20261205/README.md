# Real unit XPerformanceView for one accepted body (source revision, no byte credit)

`XPerformanceView.pas` declares the unit's only class TXPerfView (VMT 0x5BB3C0, parent OSWGui's
TOSWBaseGuiTextControl, size 0x22C) with its complete field layout and implements one accepted body: the LogicWidth
setter 0x5BBC5C (round 96) as TXPerfView.SetLogicWidth, the override of TOSWBaseGui's virtual slot 44. The layout
evidence (the constructor, Destroy, DoProgress, the measuring routines, the render routine and the body itself) is
listed in the unit header; names are descriptive (none reaches the image). The own fields start at 0x210: Delphi 7
rounds the parent's InstanceSize 0x20C up to the largest alignment of the class's fields, inherited ones included (8:
the controls' method pointers and the Double at 0x220).

Anonymous TypeInfo: one number per class declaration, then the class's field types in declaration order: TXPerfView
`.1`, the samples' `array of Single` `.2` (0x5BB34C, element Single, unit XPerformanceView), measured in the compiled
image. SetLogicWidth's SetLength references `.2`; a compiled-typeinfo-tails batch then owns the record.

Companion units:
* `OSWGui.pas` (new): the GUI control chain of the OSW fork of GLScene: the enumerations TOSWHAlign/TOSWVAlign (TypeInfo
  0x866EF8/0x866F88, unit OSWGui), TOSWBaseGui (VMT 0x867120, size 0x114), TOSWBaseGuiControl (0x867298, 0x188) and
  TOSWBaseGuiTextControl (0x867480, 0x20C) with their complete field layouts (names from the classes' own XML readers
  where they exist; evidence in the experiment's declarations.json and in the unit header), TOSWBaseGui's virtual slot
  44 SetLogicWidth (bound to the native body 0x8687C0) and the property LogicWidth.
* `OSWScene.pas`: the XObjectEffect revision's, with TOSWBaseSceneObject's last virtual slots 41..43 (0x4CB948,
  0x4CB8DC, 0x4CC514) added as placeholders bound to the native bodies (owner decision V2), so TOSWBaseGui's first own
  slot is 44 as in the game.
* `OSWMisc.pas`, `OSWVectorTypes.pas`, `OSWCollection.pas`, `OSWPersistentClasses.pas`: unchanged copies (XObjectEffect
  revision).

Eliminated dependency: round 96's borrowed view GB005BBC5C.TX for this body. Remaining: the unit's other routines (their
rounds); TXPerfView's other methods; the OSWGui classes' methods and the later classes of OSWGui. Behavior and
source-edit tests: pending.

# Real unit XProgressBar for one accepted body (source revision, no byte credit)

`XProgressBar.pas` declares the unit's classes in their native order and implements one accepted body: the part
append 0x76AF20 (round 136) as TXProgressBar.AddPart, a static method. The ten progress kind classes
(TXProgressBarTypeBase, VMT 0x7694D4, and its nine descendants up to TXProgressBarTypeSetup, 0x76993C) are type stubs
with their real names and parents (owner decision Q-META6-1 A); TXProgressBar (VMT 0x7699DC, parent XGuiLayer's
TXGuiLayer, size 0x298) has its complete field layout (evidence in the unit header and in the experiment's
declarations.json; FullScreen is the attribute name of its XML reader and writer, the other names are descriptive).
The parts are an `array of TXProgressBarPart` (a named record of two Integers, weight and progress). The own fields
start at 0x280: Delphi 7 rounds the parent's InstanceSize 0x27C up to the largest alignment of the class's fields,
inherited ones included (8: the controls' method pointers), so 0x27C..0x27F is an alignment gap.

Anonymous TypeInfo: one number per class declaration, then the class's field types in declaration order; named
records take none: the ten kinds `.1`..`.10`, TXProgressBar `.11`, the parts' array `.12` (native name `.21`, digits
stored least significant first; 0x76996C, element size 8, no element TypeInfo, unit XProgressBar), measured in the
compiled image. AddPart's SetLength references `.12`; a compiled-typeinfo-tails batch then owns the record.

Companion units:
* `XGuiLayer.pas` (new): TXGuiLayer (VMT 0x5A8E74, parent OSWGui's TOSWImageGuiControl, size 0x27C) with its complete
  field layout: the button, font and wide font collections (typed with their nearest declarable ancestor TCollection,
  owner decision B2), the default cursor index and the scroll-bar flag; 0x264..0x267 is an alignment gap.
* `XProject.pas`: the XDMScript revision's type stub TXProject (comment adapted); TXProgressBar's project field has
  this type.
* `OSWGui.pas`: the XPerformanceView revision's, extended with the fade options TOSWFadeOption/TOSWFadeOptions (the
  element names of the reader's table 0x8FAD24) and TOSWImageGuiControl (VMT 0x867850, size 0x264) with its complete
  field layout (names from its XML reader 0x86C244 and the image's GUI script functions; the material typed with its
  nearest declarable ancestor TOSWUpdateAbleObject, B2); 0x20C..0x20F is an alignment gap. TOSWBaseGui's slot-44
  placeholder stays (nothing in this layer calls it, so it is not bound here).
* `OSWScene.pas`, `OSWMisc.pas`, `OSWVectorTypes.pas`, `OSWCollection.pas`, `OSWPersistentClasses.pas`: unchanged
  copies of the XPerformanceView revision's (TPersistentObjectList types TXProgressBar's kind list).

Eliminated dependency: round 136's borrowed view GB0076AF20.TX for this body. Remaining: the unit's other routines
(their rounds: Create 0x769C6C round 12, Destroy 0x769CD4 round 87, the reset 0x76AF78 round 142, others not yet
accepted); the kinds' members and TXProgressBar's other methods; XGuiLayer's and OSWGui's methods and later classes.
Behavior and source-edit tests: pending.

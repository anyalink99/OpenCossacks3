# Source revision XClouds4-20261209 of XClouds-20261204 (CORE18, wave 14; no byte credit)

TXCloudsBlock publishes its native properties (Visible and twelve field properties); its object fields have their
real classes (type stubs in XMaterialLibraryInterface, XAir, XDateTimeManager, XColorTable); TOSWBaseSceneObject
declares GLScene's public Visible (default True). Everything else as the old layer:

# Real unit XClouds for one template body (source revision, no byte credit)

`XClouds.pas` declares the unit's four classes in their native order, TXCloudItem (VMT 0x58F554, size 0x44),
TXCloudsCollection (VMT 0x58F83C, size 0x1C), TXCloud (VMT 0x58F928, a type stub) and TXCloudsBlock (VMT 0x58FB68,
size 0x76C), the first, second and fourth with complete field layouts, and implements one accepted body: the clouds
block's list builder 0x591904 (round 120) as TXCloudsBlock.UpdateCloudLists. The layout evidence (published
properties, the block's initializer, progress routine, loader and renderer) is listed in the unit header. Names:
published property names for fields that have one; the others (FColor, FLastTime, FCloudsFileName, FCloudLists,
FWeatherCounts, FWeatherDistances, FReserved) and the method name are invented (they do not reach the image).

Anonymous TypeInfo: one number per class declaration, in declaration order: TXCloudItem `.1`, TXCloudsCollection `.2`,
TXCloud `.3`, TXCloudsBlock `.4`, then the block's `array[0..3, 0..99] of array of Word`: `.5` = native 0x58FAEC
(unit XClouds, element Word) and the static level `.6` (one TypeInfo for both dimensions, as native 0x58FB0C),
measured in the compiled image. The body's `:= nil` and SetLength calls reference `.5`; a compiled-typeinfo-tails
batch then owns it.

Companion units: the XCliff revision's declarations (OSWCollection, OSWPersistentClasses, OSWVectorTypes, OSWMisc,
OSWScene unchanged) and a new OSWGeometry with the two routine placeholders 0x4A6E54/0x4A6A5C.

Boundaries: the item reader 0x590364 and the two OSWGeometry routines as dep_<VA> placeholders (targets.json);
TCollection.GetCount is the stock method. Eliminated dependencies: round 120's gap views of the block (TX) and of the
cloud item (the record view TCl). Remaining: the unit's other routines (their rounds), the published interfaces of
TXCloud and TXCloudsBlock. Behavior and source-edit tests: pending.

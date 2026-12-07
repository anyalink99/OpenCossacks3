# XManager: TXEditManager.Destroy in its real unit (source revision, no byte credit)

`XManager.pas` declares TXEditManager with its full native layout (InstanceSize $2F0; InitTable 0x73BBEC with the five
managed fields +$6C, +$118, +$130, +$1A4, +$1B4) and the unit's managed records TXEventGameObject ($4C),
TXEventDecalPaint ($18), TXEventPatternPaint ($0C) in native order, and revises the accepted body 0x73C2E8 (round 94,
`GB0073C2E8.TX.Destroy`, 61 B) as `TXEditManager.Destroy`. The companion `XBrush` declares the brush records
TXBrushGameObject ($34), TXBrushDecalPaint ($10), TXBrushPatternPaint ($04) of the types-only native unit IDR
`_Unit334` (unit name attributed by name, see its header) and the editor brush's 196-byte pick record. The compile
emits the six tkRecord TypeInfo records with the native sizes, managed-field tables and alignment fill
(0x574270.., 0x73BB24..), so a compiled-typeinfo-tails batch can own their tails.

Layout evidence (unit header): the native accesses of TXEditManager's 47 methods on Self, the InitTable, the record
TypeInfos. Field types follow the access widths (coordinator decision 2026-12-08 (A), extension of the OSWState
precedent; the width-typed members are listed for the audit in .local/wave13/ANON17/QUESTIONS.md). Embedded records: two
TXTerrainCellInfo (+$C0, +$18C; companion XTerrain, widths of round 115's view TPRec), two TXEditPoint (+$150,
+$1B8), TXBrushPickInfo (+$1F0) with GLScene's THmgBoundingBox (companion OSWGeometryBB). TXEditManager's fields carry
descriptive role names from the code ("identifier not evidenced; role from code", coordinator decision Q-ANON17-W60);
the record members keep offset names.

Owner decisions used (post-100% naturalness audit list):
* (a) `FUnknownD6: Word` (TXEditManager +$D6..+$D7): no access in any build.
* (A) 2026-12-08: width-typed members (list in .local/wave13/ANON17/QUESTIONS.md for the audit).

Companion units: XBrush, XTerrain (TXTerrainCellInfo), OSWGeometryBB (THmgBoundingBox), OSWPersistentClasses (the
OSWObjects revision's copy plus TPersistentObjectList's boundary dep_0089E1B4), OSWApplicationFileIO and
OSWVectorTypes copied unchanged.

Eliminated dependency: round 94's views TX/TF of this body. Remaining: TXGameManager (the unit's second class,
$194), the other 46 TXEditManager methods and the unit's routines stay with their layers; TXEditManager's own class
metadata (InstanceSize row 0x73BBC4) is outside this layer's credit. Behavior and source-edit tests: pending.

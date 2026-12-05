# Real unit XAIRegion: the AI region's two script notifications (source revision, no byte credit)

`XAIRegion.pas` declares the native unit's interface in its native order: the enumeration TXAIRegionScanMode, the
classes TXAIRegion (VMT 0x7664EC, size 0x74, complete layout), TXAIRegions (VMT 0x766A04, parent TCollection; type
stub) and TXAIRegionManager (VMT 0x766AD8, parent TOSWUpdateAbleComponent; type stub), and after them the typed
constant of the scan mode names (`array[TXAIRegionScanMode] of string = ('airsmGameObjects', 'airsmGroups')`). It
implements two accepted bodies of round 133 as methods of TXAIRegion: GB007682C4.TX.sub_007682C4 (0x7682C4, 186 B)
and GB007683A4.TX.sub_007683A4 (0x7683A4, 186 B), the notifications that the region's enter/leave routines
(0x768490, 0x7684C4) call with an object: with ExecuteAsFunc they run the script function OnInclude / OnDeclude
(code object compiled once by 0x70E9FC and cached at 64 / 68) on the arguments (Self, P) in a local
`array of Pointer`; otherwise they notify the region (0x7681BC) and pass the state name to the state machine
(0x8638E0). The bodies are round 133's text with the view's offset names replaced by the real fields (round 133's
view named the fields at 58/5C `F5C`, 64/68 `F68`; its `F5C = nil` test is the string test `= ''`, same code). Lab
check (DCC32 7.0, layer flags): 65 instructions each, 0 differences.

Anonymous TypeInfo (DCC32 numbering, measured with a model of the unit under 7.0 and 7.1, lab
C:/Temp/w13-ANONM-lab/o/xair.py): TXAIRegion `.1`, TXAIRegions `.2`, TXAIRegionManager `.3`, the typed constant's
anonymous managed array type `.4` (no TypeInfo record: the unit finalization 0x769438 passes the element TypeInfo
String and the count 2), the implementation section `.5`, the notifications' locals `.6` (0x7682A4) and `.7`
(0x768384). This is the native numbering; the compile emits both records with the native names, element size 4
and nil element types. Without the typed constant the oracle gives `.5` and `.6`. Declared after the classes (in
the interface after the types, as here, or at the start of the implementation: same numbers, same bytes) its
literals follow TXAIRegionManager's RTTI and precede the unit's first routine, as natively (0x766C64, 0x766C80;
first routine 0x766C8C); declared before the classes the oracle puts them before TXAIRegion's VMT (not native).

Evidence of the typed constant: literals 0x766C64/0x766C80 ('airsmGameObjects', 'airsmGroups' = the enumeration's
value names), cells DATA 0x8FA554/0x8FA558 (pointers to these literals), the two unit routines 0x766C8C and 0x766CA8
that index the cells, finalization 0x769438 (FinalizeArray(@0x8FA554, TypeInfo(String), 2)). The literals, cells,
routines and finalization stay owned by their layers/families; the identifier is not evidenced (descriptive, owner
decision Q-DATA9-1).

TXAIRegion's fields: published properties at their RTTI offsets (TypeInfo 0x766550); the fields without RTTI are
named by their offsets: 34/38 two TPersistentObjectList and 3C a TIntegerList (created by the constructor 0x766E0C),
64/68 the cached code objects. Types: TXStateMachine (40) keeps round 133's view TF, the code objects round 133's view
TR, TXPlayer (50) and TIntegerList (3C) are typed TObject (owner decision B2, native class in the comment).

Companion units: GB007682C4 (round 133's views of the native targets, unchanged except that TX is now TXAIRegion and
the two string parameters are `const S: string`), OSWMisc and OSWVectorTypes (the XCliff v2 revision's copies;
TOSWUpdateAbleComponent, parent of TXAIRegionManager), OSWPersistentClasses (the XCliff v2 revision's copy;
TPersistentObjectList). Classes stay outside XAIRegion except the unit's own three, because each class declared in
the unit takes one anonymous number. Boundaries (targets.json): round 133's dep_<VA> targets, TX.dep_007681BC renamed
TXAIRegion.dep_007681BC. Eliminated dependencies: round 133's views TX of these bodies. Remaining: the unit's other
bodies (their rounds), the typed constant's cells and literals (their families). Behavior and source-edit tests:
pending.

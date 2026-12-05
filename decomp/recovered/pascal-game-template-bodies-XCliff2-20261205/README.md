# Real unit XCliff, revision v2: the block set library's NULL set helper (source revision, no byte credit)

`XCliff.pas` declares the unit's first three classes in their native order: TXCliffBlock (VMT 0x84E308, size 0x10C)
and TXCliffBlockSet (0x84E5DC, 0x440) as in revision v1
([game-template-bodies-XCliff-20261204](../pascal-game-template-bodies-XCliff-20261204/README.md); its Init stays
installed there), with the set's constructor and name setter declared, and TXCliffBlockSetLibrary (0x84E8D4, parent
TList, size 0x28) with its complete field layout (evidence in the unit header). It implements one accepted body of
round 89: GB00850984 as TXCliffBlockSetLibrary.CreateNULLCliffBlockSet (0x850984, 45 B; the name is descriptive: the
helper creates the library's NULL block set, gives it the library and the name 'NULL'). Lab check (DCC32 7.0, layer
flags): 16 instructions, 0 differences.

Anonymous TypeInfo: as in v1, TXCliffBlock `.1`, TXCliffBlockSet `.2`, the set's arrays `.3` (inner, 0x84E528), `.4`
(outer static, 0x84E548), `.5` (inner, 0x84E55C), `.6` (outer static, 0x84E57C), TXCliffBlockSetLibrary `.7`. The
helper's class reference links TXCliffBlockSet, so the compile emits its VMT, whose InitTable names `.4` and `.6`
(measured: both emitted with the native names, size 452, 113 elements); a compiled-typeinfo-tails batch with the
InitTable witness (Q-ANONJ-2, COORDINATOR) then owns both records.

Companion units: unchanged copies of revision v1's (OSWScene, OSWCollection, OSWPersistentClasses, OSWVectorTypes,
OSWMisc). Boundaries (targets.json): TXCliffBlockSet.Create 0x84FC68 and SetCliffBlockSetName 0x85066C; the class
reference TXCliffBlockSet by d7-data-refs-v1 class_ref (real name and shape); the literal 'NULL'. Eliminated
dependencies: round 89's view of this body. Remaining: the library's constructor, destructor, Assign, lookup and add
routines (their rounds), TXCliffProxy and TXWaterProxy. Behavior and source-edit tests: pending.

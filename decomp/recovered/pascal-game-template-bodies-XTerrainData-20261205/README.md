# Real unit XTerrainData: the material library compaction routine and TXTerrainData.Destroy (source revision, no byte credit)

`XTerrainData.pas` declares the native unit's interface in its native order: the typed constant TerrainSizeNames
(`array[0..12] of string = ('1024', ..., '32')`), TXTerrainSet (VMT 0x82D4CC, size 0x20), TXTerrainSetLibrary (VMT
0x82D684, parent TPersistentObjectList; type stub) and TXTerrainData (VMT 0x82DA18, size 0x68; round 315's layout).
It implements two accepted bodies: round 118's GB0082DB18.TX.sub_0082DB18 as the unit routine
XTerrainData.sub_0082DB18 (0x82DB18, 1160 B; called from 0x739326 of another unit, so declared in the interface; the
material library view is now its first parameter, the terrain set is the real TXTerrainSet) and round 315's
GB0082EA30_OUT2.TXTerrainData.Destroy (0x82EA30, 208 B). The routine's body is round 118's text with `Self` renamed
to the first parameter, including its three unused `absolute` aliases of the parameters (without them DCC32 keeps
the second parameter in a register instead of the frame: 11 differences). Lab check (DCC32 7.0, layer flags):
Destroy 60 instructions, sub_0082DB18 382 instructions, 0 differences.

Anonymous TypeInfo (DCC32 numbering, measured with a model of the unit under 7.0 and 7.1): the typed constant's
anonymous managed array type `.1` (no TypeInfo record: the unit finalization 0x832B9C passes the element TypeInfo
String and the count 13), TXTerrainSet `.2`, TXTerrainSetLibrary `.3`, TXTerrainData `.4`, its grids `.5/.6` (14,
`array of array of TTile`, element size 24), `.7/.8` (18, Single), `.9/.10` (1C, 12), `.11/.12` (20, 13),
`.13/.14` (30, TXCliffProxy), `.15/.16` (34, TXWaterProxy), the implementation section `.17`, the routine's local
`array of Integer` `.18` (0x82DA90). This is the native numbering; the compile emits all thirteen records with the
native names, element sizes and element types. Without the typed constant the oracle gives `.4 .. .15` and `.17`;
with the constant declared after the classes or in the implementation it gives `.4 .. .15` and `.18`; with it between
the classes the numbers match but its literals follow TXTerrainSetLibrary's RTTI, while natively they are the
unit's first bytes (before TXTerrainSet's VMT), as the oracle places them only for a constant declared before the
classes.

Evidence of the typed constant: literals 0x82D3E8..0x82D480 (thirteen AnsiString records '1024' .. '32', directly
after the previous unit's finalization and before TXTerrainSet's VMT), cells DATA 0x8FA728..0x8FA75C (pointers to
these literals), finalization 0x832B9C (FinalizeArray(@0x8FA728, TypeInfo(String), 13)); no other reference. The
Cossacks 3 editor has the same constant (literals 0x9A8C54.., cells 0xA2ED84, finalization site 0x9AE655). The
literals, cells and finalization stay owned by editor-typed-ansistrings-20261128 / their families; the identifier is
not evidenced (descriptive, owner decision Q-DATA9-1). The unit's unmanaged typed constant at DATA 0x8FA718
(SignedSteps revision) takes no number and is not repeated here.

Companion units: GB0082DB18 (round 118's views except TS and TX), GB0082EA30_OUT2 (round 315's OSWMisc / OSWScene /
XCliff class chain of the grid element classes TXCliffProxy and TXWaterProxy) and OSWPersistentClasses (the XCliff v2
revision's copy; parent of TXTerrainSetLibrary and type of TXTerrainSet's lists). Classes stay outside XTerrainData
because each class declared in the unit takes one anonymous number. Boundaries (targets.json): round 118's and round
315's dep_<VA> targets, renamed where the declaration moved into XTerrainData (TXTerrainSet.dep_0082E3DC tile block
count, TXTerrainSet.dep_0082E2F4 tile block by index, TXTerrainData.dep_00832758, dep_0082DAB4, and the three class
reference variables dep_004229D8 / dep_004A8D5C / dep_004E9064). Eliminated dependencies: rounds 118's and 315's
views of these bodies. Remaining: the unit's other bodies (their rounds), the InitTable entries of TXTerrainData
(class metadata families). Behavior and source-edit tests: pending.

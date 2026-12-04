# Real unit OSWPak for the pak clear routine (source revision, no byte credit)

`OSWPak.pas` declares the unit's types in their native order, each with its complete layout: the file table entry
TOSWPakFileTable (TypeInfo 0x89C024, size 0x20), the header record (no TypeInfo; invented name TOSWPakHeader), the pak
collection TOSWPakCollection (VMT 0x89C098, size 8), the pak file stream TOSWPakFileStream (VMT 0x89C128, size 0x38,
parent TStream) and the pak TOSWPak (VMT 0x89C1D8, size 0x40), and implements one accepted body: TOSWPak.Clear
(0x89C664). The row was installed by save-replay-13 as the C3 save-state view `TPak.Clear`
(pascal-save-state/C3PakFiles.pas); that source stays as it is (source revision v1 moves only the installed row).
`OSWPersistentClasses.pas` is META4's declaration, copied unchanged (owner decision V1): the collection's list at 4 is
a TPersistentObjectList (its constructor 0x89CD54 creates one through the class's VMT 0x89D228).

Names follow the C3 views (C3PakTypes TPakEntry/TPakHeader, C3PakFiles TPakCollection/TPakFileStream/TPak) with an F
prefix for class fields. The entry count accessor 0x89C6FC (installed by legacy-layer-3) stays the boundary
`dep_0089C6FC`.

Anonymous TypeInfo: one number per class declaration and per dynamic array (measured, `.local/wave10/ANONU/tools/
oracle.py`): TOSWPakCollection `.1`, TOSWPakFileStream `.2`, TOSWPak `.3`, its table `.4` (0x89C16C, unit OSWPak),
which the body clears (`FTable := nil`).

Eliminated dependency: the C3 view classes (TPak with its pad arrays) for this body. Remaining: the pak's other
routines stay in the C3 save-state layer and template rounds. Behavior and source-edit tests: pending (the C3 layer's
fixtures still exercise its own source of this routine).

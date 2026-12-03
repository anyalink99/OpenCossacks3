# Source revision: TXHeightField.Destroy and TXHeightFieldCacheInfo.Destroy in their real unit XHeightField

No byte credit. Two accepted rows move into one revision layer whose unit is the real XHeightField with its first
four classes TXHeightFieldCacheInfo, TXHeightFieldFaceGroup, TXHeightFieldSector and TXHeightField (see
[the unit README](../../recovered/pascal-game-template-bodies-XHeightField-20261203/README.md)):

| VA | Size | Round | Accepted symbol |
| --- | ---: | --- | --- |
| 0x812A54 | 139 | game-template-bodies-185-20261123 | `GB00812A54.TX.Destroy` |
| 0x81A978 | 194 | game-template-bodies-96-20261123 | `GB0081A978.TX.Destroy` |

Both rounds' profile is ordinary, so one layer holds both. The builder is round 185's (the later round; its TypeInfo
identities are d7_typeinfo_objects_v2, which compares the class TypeInfo of the sector array's element type) with the
names changed; verify.py is the XPattern revision's with COUNT/BYTES 2/333. Dry build (2026-12-03): both bodies proved
(2 functions, 333 B).

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x8123CC: the cache rows
`array of TCacheCellsLine`) and `.6`..`.11` (0x812574..0x81263C: TXHeightField's three two-level arrays, inner level
first) with the native names and unit, which a compiled-typeinfo-tails batch then owns through the bodies' patches
(`.2`, `.7`, `.9`, `.11`) and the element witness (`.6`, `.8`, `.10`). The rounds declare view classes under the GB
unit names.

Owner decisions used: V1 of 2026-12-02 (second round) through the declared OSWPersistentClasses (META4's declaration,
as in the XPattern revision); V2 of 2026-12-03 for the destructor override of the declared TOSWBaseSceneObject
(witness-8's OSWScene declaration), bound to the installed body 0x4C980C that `inherited Destroy` calls (round 185's
TP00812A54.Destroy boundary); B2 (2026-12-02) for fields whose classes live in units not declared here; V5
(2026-12-02) for the layout-only dword TXHeightFieldCacheInfo+0x3C and Boolean TXHeightField+0x182; the invented
names of records without TypeInfo (2026-12-01). V4 is not used.

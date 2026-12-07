# XFOWRender: TLOSData.GetRadius in its real unit (source revision, no byte credit)

`XFOWRender.pas` declares the unit's five classes in native VMT order (TLOSInfo, TLOSData, TFOWLerpInfo,
TFOWLerpData, TOSWFOWRender = anonymous ordinals `.1`-`.5`; the implementation is `.6`) and revises the accepted body
0x762024 (round 100, 158 B) as `TLOSData.GetRadius`: when the script function at +48 has code, it calls it with the
result address and the object, otherwise it returns the default radius at +4C. Its dynamic array local `Args` is
numbered `.8` as natively (0x762004), after the owner-decided `Gap: record end` local for the unexplained `.7`.

TLOSData's fields up to +4C are typed by the accesses of the unit's routines (see the unit header). Owner decision
2026-12-07 fillers (listed for the post-100% naturalness audit): `FUnknown18`, `FUnknown1C`, `FUnknown20`,
`FUnknown24` (0x18..0x27) and `FUnknown34` (0x34..0x37), Integer each: no access in the unit's code or in any outside
caller of TLOSData's methods. Owner decision (b): `Gap: record end` in GetRadius (the `.7` position; no build shows
the entity).

Companions: `XDMScript.pas` (the script call 0x7059F0 as the boundary `dep_007059F0`), `OSWScene.pas` (the
member-less type stub TOSWBaseSceneObject, as the legacy unit; owner decision Q-META6-1 A); `OSWPersistentClasses.pas`,
`dsBase.pas`, `dsCommon.pas` are byte copies of the XDMScriptTypes revision's units (TPersistentObjectList,
TDSFunction). Remaining: the other XFOWRender routines and the classes' other members. Behavior and source-edit tests:
pending.

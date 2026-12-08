# Class metadata from compiled class witnesses, sixty-third route (zero-store classes, scheme tower, anti-cover logic)

Versioned follow-up of ANON17's [class-metadata-witness-62-20261208](../class-metadata-witness-62-20261208/README.md).
It keeps the same witness compile, gates, rules (including route 62's scalar indexed element form), bindings, emitter
and replay. Chunk prefix `class_metadata_witness_63a/`, measurement variables `CW63_*`. The route adds declarations
only. It contains routes 61 and 62 and must be installed after them.

Scripts: ANON17 lab scripts (C:/Temp/w14-ANON17-lab) `w63/mkw63.py`, `w63/lib63.py`, `w63/mkdecl63a.py`,
`w63/mkdecl63b.py`, `w63/pins63.py`; sibling scan `w63/sibscan.py`.

## Rule use (COORDINATOR 2026-12-08, an extension of width typing (A); the filler kind is unchanged)

Some fields have no access attributed to their class other than the constructor's zero store. Each such field:
- is named FUnknown<OFFSET>, following the owner rule;
- is typed by the store width;
- carries the comment "only written (zero) by the constructor; role not evidenced";
- has the constructor store as its code item.

The generator asserts that the constructor store is the only access in the class's own routines. Unit-level accesses
at the same displacement were examined, and the name evidence says which other objects they belong to.

## Declarations

* **XSchemeObject.TXSchemeDonjon** ($18): FUnknown4 to FUnknown14. The unit-level accesses at those displacements
  belong to the TXSchemeObject constructor 0x5DFAB4 and the list routines.
* **XLocaleTable.TXLocaleTableList** ($14, detached TypeInfo unit): FItems, plus FUnknown8 (String, per the
  InitTable), FUnknownC and FUnknown10 (Byte).
  * The amendments XResource.FLocaleTableList and TXQueryMachine.FLocaleTableList move from B2 to TXLocaleTableList.
* **XCover.TXCoverMeshLibrary** ($14): FItems and FUnknown8.
  * FUnknownC and FUnknown10 are also cleared by the cover manager routine 0x5762E4. Their comment says so; the role
    is still not evidenced.
* **XLightPatterns.TXLensFlareData** ($10): these were not zero-store-only after all.
  * FLensFlare and FTextureLensFlare: the load routine 0x7E7A34 creates TOSWLensFlare and TOSWTextureLensFlare (B2:
    TOSWBaseSceneObject).
  * FName: compared by the lookup 0x7E89FC.
* **XMeshObjectsLibrary.TXMeshObjectsData** ($2C, new declaration unit):
  * Descriptive names: FItems, FMeshObjects (B2: TMeshObjectList), FName, FOwner (B2: TXMeshObjectsLibrary) and
    FRefCount (the add-reference routine 0x55B730 and the release routine 0x55B740).
  * FUnknown18 to FUnknown24 (TObject) are zeroed by the constructor and freed by the destructor. FUnknown28 is only
    zeroed.
* **XSchemeObject.TXSchemeTower** ($3C):
  * Named from the published properties of the sibling builds: CastleBlock and VariationItem (B2: TCollectionItem),
    Marked, ConnectedTowers.
  * FUnknown28 to FUnknown30 are dwords that the constructor copies from the vector constant 0x8FC834.
* **XStretchBrush.TXFormationLogicAntiCover** ($60):
  * xMin, xMax, yMin, yMax and Wave are named from the published properties of the sibling builds (Real Warfare /
    XIII Century editor.exe).
  * FStretchGroups is descriptive (B2: TXStretchGroupCollection).

## Selection

102 bytes in 21 classes, measured on C:/Temp/integ15/inv-pack-6 (main 6fd6f73a4, 5,618,162), where routes 61 and 62
are not installed. Routes 61 and 62 account for 74 of those bytes (14 classes).

The new rows of this route are 28 bytes in 7 classes, all InstanceSize: 0x55B4E0 (TXMeshObjectsData), 0x574570
(TXCoverMeshLibrary), 0x5DD954 (TXLocaleTableList), 0x5DF854 (TXSchemeTower), 0x5DF998 (TXSchemeDonjon), 0x791D94
(TXFormationLogicAntiCover), 0x7E62C4 (TXLensFlareData).

Results: discover found 995 witnessed classes, 860 of them accepted; --check passed; tests 202/202. After routes 61 and
62 are installed, rerun discover (which writes the selection) and then --check. The expected result is 28 bytes.

## Naturalness-audit list (new)

* The FUnknown<OFF> fields listed above.
* The descriptive names FLensFlare, FTextureLensFlare, FName, FMeshObjects, FOwner, FRefCount and FStretchGroups.
* The B2 types listed above.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).

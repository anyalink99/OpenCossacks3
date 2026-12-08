# Class metadata witness, route 81 (FREE20, wave 14)

Versioned copy of route 80 (`class-metadata-witness-80-20261208`, FREE20) with new declarations only; every gate,
rule and test of route 80 is unchanged (chunk prefix `class_metadata_witness_81a/`, measurement variables `CW81_*`).

## Declarations

- **Batch a:** `XRenderPool.TXShaderPoolItem` ($10).
  - The unit comes from the segment mates (`sibling build segment unit`, Q-META12-3). The VMT lies in IDR segment
    `_Unit144` together with `TXRenderPoolCollection` and `TXRenderShaderLODPoolCollection`. Their sibling-build
    TypeInfo names XRenderPool.
  - +$04 `FRenderPool: TXRenderPoolCollection`: the constructor creates it, the destructor frees it.
  - +$08 `FUnknown8: Integer`: only the constructor's -1 store.
  - +$0C/+$0D `FUnknownC`/`FUnknownD: Byte`: only the constructor's zero stores.
  - +$0E..+$0F: fillers (owner rule 2026-12-07).
- **Batch b:** the declared unit `XAIRegion` (RTTI unit name).
  - `TXAIRegion` ($74, TCollectionItem):
    - every published field accessor, as F + property;
    - two `TPersistentObjectList` fields and one `TIntegerList` field that the constructor creates, the destructor
      frees and Assign copies (descriptive names);
    - +$64/+$68 `FUnknown64`/`FUnknown68: Integer`: zeroed by the constructor and by unit routine 0x7672F0, copied by
      Assign; role not evidenced.
  - `TXAIRegionManager` ($4C, TOSWUpdateAbleComponent): published fields only.
  - `TXAIRegionScanMode`: values and unit taken from the native TypeInfo.
  - All accessors (`dep_<VA>`) are installed bodies.

## W67-2 type stubs (AUDIT)

These are member-less `class(RealParent)` declarations in the class's evidenced native unit, used only as
published PropType names. They have no declarations.json entry, are not compared and get no credit. Coordinator
2026-12-09: W67-2, an extension of owner Q-META6-1 A.

| Stub | Unit (evidence) | Parent | Full declaration |
|---|---|---|---|
| `TXSpacePartition` | XSpacePartition (RTTI unit name) | TOSWBaseSceneObject, as in the accepted layer XSpacePartition-20261204 | CLS21's route |
| `TXPlayers` | XPlayer (RTTI unit name) | TOSWCadenceAbleComponent | — |
| `TXPlayer` | XPlayer (IDR method prefix) | TObject | — |
| `TXStateMachine` | XStateMachine (detached TypeInfo unit) | TObject | — |
| `TXAIRegions` | XAIRegion (RTTI unit name) | TCollection | — |

AUDIT: replace each stub with a full declaration once one exists; unify after 100%.

The stubs give no selection and no credit, but discover still observes them like every compiled class of the group.
Their InstanceSize rows fail; TXSpacePartition and TXStateMachine also fail init.presence. That makes each stub class
"bad" in this route only.
- No declared class of the group descends from a stub, so no other row is lost: the selection keeps all 52 B of route
  80.
- A later route that declares one of these classes fully must replace the stub (not keep both). Otherwise the
  observations differ across groups.

## Deferred

- `TOSWInstancePoolCollection` has no unit evidence, so it is deferred (FREE20/NEXT.md).
  - IDR segment `_Unit165` holds only it and `TOSWInstancePoolItem`, both without RTTI.
  - There is no PACKAGEINFO name and no TypeInfo in the sibling builds.

## Selection

Discover on inv-pack-8, stacked on route 80 and its two revisions on the same branch, gives 64 B:
- route 80's 52 B, of which 40 B are route 70's and installed since;
- **12 B new**: the InstanceSize of TXShaderPoolItem (0x545A70), TXAIRegion (0x7664C4) and TXAIRegionManager
  (0x766AB0). Claim a32be41a.

Full EXE checkpoint, source-edit and runtime stages are pending, as for every class witness route.

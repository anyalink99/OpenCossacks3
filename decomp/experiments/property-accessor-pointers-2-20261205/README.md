# Published-property accessor pointers, batch 2 (self-located class TypeInfo)

Versioned copy of [property-accessor-pointers-20261130](../property-accessor-pointers-20261130/README.md): the same
rule, emitter (`dd <installed Pascal symbol>`), producer/replay of installed-inherited-slots-20261126 and physical
adapter, with the chunk prefix `property_accessors_30b/`, the symbol prefix `C3Prop30b_` and one more way to reach a
class TypeInfo (COORDINATOR extension Q-DATA14-3, `.local/wave13/DATA14/QUESTIONS.md`).

The first batch reached class TypeInfo records through the VMT TypeInfo slot or, for a class whose slot is zero,
through a relocated `PropType` reference of an already reached record. A class whose slot is zero and that no
published property references (for example a `TCollectionItem` descendant) stayed unreached, so its accessor cells
stayed native. Batch 2 also reaches such a class through **its own TypeInfo**: the unique relocated dword holding the
catalogued VMT that sits at TypeInfo + 2 + len(ClassName) (`ClassType`, TypInfo.pas layout) of a `tkClass` record
whose `Name` is the catalogued class name. The class must meet the detached route's conditions (VMT TypeInfo slot
zero, no catalogued `rtti`, no catalogued properties), and `records()` checks the TypeInfo exactly as for the other
routes (kind, name, relocated ClassType, ParentInfo with parent name and VMT, the property records walked in order).
Every cell must still hold a HIGHLOW record and the ledger address of exactly one installed Pascal symbol.

## Selection (guarded inventory C:/Temp/integ12/inv-pack-E, `accessors.py --discover`): 6 cells, 24 B

| Cell | Class.property.role | Installed symbol |
| --- | --- | --- |
| 0x75DD35 | TXPickedObjects.SpacePartition.GetProc | ObjectSelection98.TObjectSelection98.Spatial |
| 0x86D9C9 | TXAnimationCycleItem.AnimationName.SetProc | AnimationCatalog88.TCycleView.SetName |
| 0x86D9F1 | TXAnimationCycleItem.NumberCycle.SetProc | AnimationCatalog88.TCycleView.SetWeight |
| 0x86DA40 | TXAnimationCycleItem.Action.SetProc | AnimationCatalog88.TCycleView.SetKind |
| 0x86DAE4 | TXAnimationCycleItem.TrackPointPreset.GetProc | GB0086E1CC.TV0086E1CC.sub_0086E1CC |
| 0x86DB13 | TXAnimationCycleItem.TrackPointPresetName.SetProc | AnimationCatalog88.TCycleView.SetAnimationName |

All six were reached by the new self-located route (`self_located: 6`); no other class gained cells.
`python accessors.py` (check mode) re-derives the selection; `python verify.py [--install]` inverts the 24 bytes and
reassembles the two affected chunks with NASM. Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

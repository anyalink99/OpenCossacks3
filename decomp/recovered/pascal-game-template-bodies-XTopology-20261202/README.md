# Real unit XTopology for one template body (source revision, no byte credit)

`XTopology.pas` declares the unit's types in their native order: TXTopTrackPoints (TypeInfo 0x7D9D00), the neighbour
record TXNeighbour (TypeInfo 0x7D9D30, size 0x1C, track at 0x18), the zone class TXTopZone (VMT 0x7D9DE8, size 0x64,
parent TObject, class TypeInfo 0x7D9E1C) and the topology class TXTopology (VMT 0x7D9F8C, size 0x54, parent
TObject), each with its complete field layout, and implements one accepted body: TXTopology.Destroy (0x7DAEF0). The
zone constructor and destructor it relies on (0x7D9FC4, 0x7DA104; the destructor is not virtual: TXTopZone's VMT
keeps TObject.Destroy) stay native and are declared as `dep_<VA>` boundaries, as in every template round.

Field names follow the accepted C3 views of these classes (pascal-topology-storage `TZone`/`TTopology`) with an `F`
prefix; fields that no view names keep `F<offset>`. The records without TypeInfo (TXTopTrackPoint, TXTopHop,
TXTopologyCell) have invented names (owner decision 2026-12-01); their names do not reach the image. The objects at
0x14 (XWorld.TXWorld), 0x38/0x3C (the OSW fork's TPersistentObjectList) and 0x40 (TIntegerList) belong to classes that
no installed source declares; they are typed as their nearest declarable ancestors TObject and TPersistent (owner
decision B2, 2026-12-02; TXWorld's parent is TObject, the three lists descend from TPersistentObject <- TPersistent).

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order, and every class declaration takes
one number before its fields (measured with DCC32 7.0, `.local/wave10/ANONU/tools/oracle.py`; static arrays and
class-of types take none). Hence TXTopZone is `.1`, its neighbour and hop arrays `.2`/`.3`, TXTopology `.4`, the zone
and path maps `.5`/`.6` and `.7`/`.8`, the zone array `.9` and the cell map `.01`/`.11`: the native records
0x7D9D54..0x7D9F1C, all with unit XTopology.

Eliminated dependency: the borrowed view `GB007DAEF0_Q2.TXTopology` (with its record and class stand-ins) for this
body. Remaining: TXTopology.Create and AddZone stay in round 231 with their views; TXTopZone's methods and the other
TXTopology methods are C3 save/topology views; the unit's later declarations are not declared here. Behavior and
source-edit tests: pending.

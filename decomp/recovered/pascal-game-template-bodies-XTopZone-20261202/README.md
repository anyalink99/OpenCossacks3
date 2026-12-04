# Real unit XTopology for the zone destructor (source revision, no byte credit)

`XTopology.pas` repeats the XTopology revision's declarations (game-template-bodies-XTopology-20261202: TXTopTrackPoints,
TXNeighbour, TXTopZone, TXTopology with their complete field layouts, unchanged) and implements one accepted body:
the zone destructor 0x7DA104 as TXTopZone.Destroy. The row was installed by save-replay-20-storage as the C3 storage
view `TZone.Destroy` (pascal-topology-storage/C3TopologyStorage.pas); that source stays as it is (source revision v1
moves only the installed row).

The destructor is not virtual: TXTopZone's VMT keeps TObject.Destroy and TXTopology.Destroy (0x7DAEF0) calls 0x7DA104
directly, so it is declared `destructor Destroy;` without `override` (DCC32 warns that it hides TObject.Destroy; the
C3 view's `override` produces the same body bytes but not the class's VMT). The XTopology revision declares it as the
boundary `dep_007DA104`; here no boundary is needed (TXTopology's methods are not declared in this layer).

Anonymous TypeInfo: TXTopZone is `.1`, its neighbour and hop arrays `.2`/`.3` (0x7D9D54, 0x7D9D78, unit XTopology),
which the destructor finalizes with SetLength(.., 0), as the XTopology revision explains.

Eliminated dependency: the C3 view `TZone` (field names without the real class) for this body. Remaining: the zone
constructor 0x7D9FC4 and the other TZone/TTopology methods stay in the C3 storage layers; TXTopology.Destroy is in
the XTopology revision. Behavior and source-edit tests: pending (the C3 layer's CPU fixtures still exercise its own
source of this routine).

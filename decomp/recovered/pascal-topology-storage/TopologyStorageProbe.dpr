library TopologyStorageProbe;
uses C3TopologyStorage;
type TZoneClass=class of TZone;PTrackPoints=^TTrackPoints;TTopologyClass=class of TTopology;
var Z:TZoneClass;T:TTopologyClass;
procedure Force;begin Z:=TZone;T:=TTopology;Z.Create(nil);TZone(nil).Save(nil);TZone(nil).Load(nil);TZone(nil).NeighbourIndex(0);TZone(nil).NeighbourReady(0);TZone(nil).MergeBounds(PInteger(nil)^,PInteger(nil)^,PInteger(nil)^,PInteger(nil)^);TTopology(nil).Resize(0,0);TTopology(nil).GetZone(0,0);TTopology(nil).GetPath(0,0);TTopology(nil).Context;TTopology(nil).SetOwner(0);TTopology(nil).SetOtherValue(0);TTopology(nil).SetMaskCount(0);TTopology(nil).SetHopRadius(0);TTopology(nil).Inside(0,0);TTopology(nil).Blocked(0,0);TTopology(nil).ComputeWeights;end;
exports Force;
begin end.

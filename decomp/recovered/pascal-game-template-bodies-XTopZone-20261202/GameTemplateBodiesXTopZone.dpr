library GameTemplateBodiesXTopZone;
uses
  XTopology;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XTopology.TXTopZone.Destroy;
end.

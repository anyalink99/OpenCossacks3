library GameTemplateBodiesXTopology;
uses
  XTopology;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XTopology.TXTopology.Destroy;
end.

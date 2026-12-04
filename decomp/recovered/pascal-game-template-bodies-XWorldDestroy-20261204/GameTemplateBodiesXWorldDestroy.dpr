library GameTemplateBodiesXWorldDestroy;
uses
  XWorld;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XWorld.TXWorld.Destroy;
end.

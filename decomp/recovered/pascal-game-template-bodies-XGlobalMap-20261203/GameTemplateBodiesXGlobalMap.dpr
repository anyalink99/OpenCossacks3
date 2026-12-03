library GameTemplateBodiesXGlobalMap;
uses
  XGlobalMap;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XGlobalMap.TXGlobalMapGenerator.Create;
end.

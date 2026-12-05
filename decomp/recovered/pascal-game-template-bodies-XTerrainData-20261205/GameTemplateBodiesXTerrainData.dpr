library GameTemplateBodiesXTerrainData;
uses
  XTerrainData;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XTerrainData.sub_0082DB18;
  Keep[1] := @XTerrainData.TXTerrainData.Destroy;
end.

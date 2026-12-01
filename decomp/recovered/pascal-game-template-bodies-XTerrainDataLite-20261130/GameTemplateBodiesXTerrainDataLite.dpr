library GameTemplateBodiesXTerrainDataLite;
uses
  XTerrainDataLite;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XTerrainDataLite.TXTerrainDataLite.Destroy;
  Keep[1] := @XTerrainDataLite.TXTerrainDataLite.sub_0059BA44;
end.

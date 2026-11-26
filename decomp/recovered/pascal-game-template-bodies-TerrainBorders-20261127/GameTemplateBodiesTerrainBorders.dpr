library GameTemplateBodiesTerrainBorders;
uses
  TerrainBorderRender;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @TerrainBorderRender.TX.RenderVisibleBorders;
end.

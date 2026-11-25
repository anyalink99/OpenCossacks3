library GameTemplateBodiesTerrainBorders;
uses TerrainBorderTiles;
var Keep: array[0..21] of Pointer;
begin
  Keep[0] := @TerrainBorderTiles.TBorder.Sample0;
  Keep[1] := @TerrainBorderTiles.TBorder.Sample1;
  Keep[2] := @TerrainBorderTiles.TBorder.Sample2;
  Keep[3] := @TerrainBorderTiles.TBorder.Sample3;
  Keep[4] := @TerrainBorderTiles.TBorder.Sample4;
  Keep[5] := @TerrainBorderTiles.TBorder.Sample5;
  Keep[6] := @TerrainBorderTiles.TBorder.Sample6;
  Keep[7] := @TerrainBorderTiles.TBorder.Sample7;
  Keep[8] := @TerrainBorderTiles.TBorder.Changed0;
  Keep[9] := @TerrainBorderTiles.TBorder.Changed1;
  Keep[10] := @TerrainBorderTiles.TBorder.Changed2;
  Keep[11] := @TerrainBorderTiles.TBorder.Changed3;
  Keep[12] := @TerrainBorderTiles.TBorder.Changed4;
  Keep[13] := @TerrainBorderTiles.TBorder.Changed5;
  Keep[14] := @TerrainBorderTiles.TBorder.Changed6;
  Keep[15] := @TerrainBorderTiles.TBorder.Changed7;
  Keep[16] := @TerrainBorderTiles.TBorder.CreateFramebuffers;
  Keep[17] := @TerrainBorderTiles.TBorder.Initialize;
  Keep[18] := @TerrainBorderTiles.PrepareMaterial;
  Keep[19] := Pointer(TerrainBorderTiles.TC0059B670);
  Keep[20] := Pointer(TerrainBorderTiles.TC00541B78);
  Keep[21] := Pointer(TerrainBorderTiles.TC004BF7C0);
end.

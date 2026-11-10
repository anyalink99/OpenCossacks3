library AssetProbe83;
uses AssetLibraries83,TerrainPatterns83,TerrainDistribution83,AssetLocomotion83,CliffBlocks83,CliffPatterns83,CliffLibraries83;
var Tiles:TTerrainTilesView;KeepTypes:array[0..0]of Pointer;
procedure Keep;begin
KeepPatterns83;KeepDistribution83;KeepLocomotion83;KeepCliffs83;KeepCliffPatterns83;KeepCliffLibraries83;Tiles.SetMaterialIndex(0);Tiles.Select(0);Tiles.Tile(0);Tiles.SetTile(0,nil);Tiles.SetMaterial(0,nil);Tiles.CurrentTile;Tiles.ValidateSelection;Tiles.FindTile('');Tiles.Add(nil,nil);
end;
exports Keep;
begin KeepTypes[0]:=Pointer(TCliffBlockView);end.

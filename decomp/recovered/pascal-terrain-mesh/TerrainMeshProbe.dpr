library TerrainMeshProbe;
uses C3TerrainMesh;
procedure Touch(D:TTerrainData;R:TTerrainRender;C:TCell;G:THeightGrid;T:TTerrainArchive);stdcall;
begin TProxy.Create(nil);TWater.Create(nil);PatternIndex('ABCA');FlatPattern4('AAAA');D.MaterialAt(0,0);T.Base.Item(0);T.RebuildCliffs(0,0);SpecialPattern('A');T.UpdateCell(0,0);CellPattern(C.Levels);R.RebuildMesh;D.HeightAt(0,0);D.CliffAt(0,0);D.WaterAt(0,0);D.SetCliff(0,0,nil);D.SetWater(0,0,nil);C.Normalize;C.MinLevel;C.MaxLevel;C.Height;C.Flat;C.CountFlag(1);InRange(0,0,1);G.HeightAt(0,0);G.SetHeight(0,0,1);end;
exports Touch;
begin end.

library TerrainProbe92;
uses TerrainQueries92,BrushQueries92,TerrainCoordinates92,HeightCells92,HeightSlope92;
const Entries:array[0..23]of Pointer=(
@TerrainQueries92.TTerrainQueries92.SetWidth,
@TerrainQueries92.TTerrainQueries92.SetHeight,
@TerrainQueries92.TTerrainQueries92.SampleHeight,
@TerrainQueries92.TTerrainQueries92.SampleOccupied,
@BrushQueries92.TBrushQueries92.RaiseTerrain,
@BrushQueries92.TBrushQueries92.LowerTerrain,
@BrushQueries92.TBrushQueries92.PlateauTerrain,
@BrushQueries92.TBrushQueries92.SmoothTerrain,
@BrushQueries92.TBrushQueries92.NoiseTerrain,
@TerrainCoordinates92.TTerrainCoordinates92.AngleX,
@TerrainCoordinates92.TTerrainCoordinates92.AngleZ,
@TerrainCoordinates92.TTerrainCoordinates92.HeightWithOffset,
@TerrainCoordinates92.THeightCoordinates92.CenterX,
@TerrainCoordinates92.THeightCoordinates92.CenterY,
@TerrainCoordinates92.THeightCoordinates92.ColumnAt,
@TerrainCoordinates92.THeightCoordinates92.RowAt,
@HeightCells92.THeightCells92.TextureHandle,
@HeightCells92.THeightCells92.RaiseTerrain,
@HeightCells92.THeightCells92.LowerTerrain,
@HeightSlope92.THeightSlope92.SampleVertex,
@HeightCells92.THeightCells92.SmoothTerrain,
@HeightCells92.THeightCells92.AddHeight,
@HeightSlope92.THeightSlope92.AdjacentMark,
@HeightSlope92.THeightSlope92.SlopeZ
);
function Keep(Index:Integer):Pointer;begin Result:=Entries[Index];end;
exports Keep;
begin end.

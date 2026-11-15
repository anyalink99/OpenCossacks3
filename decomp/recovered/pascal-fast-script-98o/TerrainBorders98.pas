unit TerrainBorders98;
interface
uses TerrainNeighbors98;
type
 TFillTile98=class(THeightTile98)procedure FillNative(Value:Byte);end;
 TTerrainBorders98=class(TTerrainNeighbors98)
 public Step:Single;Pad120:array[0..$3B]of Byte;Enabled:Boolean;
procedure Slot0;virtual;
procedure Slot1;virtual;
procedure Slot2;virtual;
procedure Slot3;virtual;
procedure Slot4;virtual;
procedure Slot5;virtual;
procedure Slot6;virtual;
procedure Slot7;virtual;
procedure Slot8;virtual;
procedure Slot9;virtual;
procedure Slot10;virtual;
procedure Slot11;virtual;
procedure Slot12;virtual;
procedure Slot13;virtual;
procedure SetVisibleNative(Value:Boolean);virtual;
procedure ResizeNeighborsNative;
procedure RebuildMeshNative;
procedure SetEnabled(Value:Boolean);
procedure SetStep(Value:Single);
procedure SetBorder(Value,NewStep:Single);
procedure FillNeighbors(Value:Byte);
procedure RebuildNeighbors;
end;
function MaxDimensionNative(A,B:Integer):Integer;
implementation
function MaxDimensionNative(A,B:Integer):Integer;begin Result:=0;end;
procedure TFillTile98.FillNative(Value:Byte);begin end;
procedure TTerrainBorders98.Slot0;begin end;
procedure TTerrainBorders98.Slot1;begin end;
procedure TTerrainBorders98.Slot2;begin end;
procedure TTerrainBorders98.Slot3;begin end;
procedure TTerrainBorders98.Slot4;begin end;
procedure TTerrainBorders98.Slot5;begin end;
procedure TTerrainBorders98.Slot6;begin end;
procedure TTerrainBorders98.Slot7;begin end;
procedure TTerrainBorders98.Slot8;begin end;
procedure TTerrainBorders98.Slot9;begin end;
procedure TTerrainBorders98.Slot10;begin end;
procedure TTerrainBorders98.Slot11;begin end;
procedure TTerrainBorders98.Slot12;begin end;
procedure TTerrainBorders98.Slot13;begin end;
procedure TTerrainBorders98.SetVisibleNative(Value:Boolean);begin end;
procedure TTerrainBorders98.ResizeNeighborsNative;begin end;
procedure TTerrainBorders98.RebuildMeshNative;begin end;
procedure TTerrainBorders98.SetEnabled(Value:Boolean);
begin if Value<>Enabled then begin
if not Enabled then begin
if MaxDimensionNative(Terrain.Width,Terrain.Height)<>Border then
SetBorder(MaxDimensionNative(Terrain.Width,Terrain.Height),Step);
SetVisibleNative(True);
end else begin SetBorder(Step*2,Step);SetVisibleNative(False);end;
Enabled:=Value;
end;end;
procedure TTerrainBorders98.SetStep(Value:Single);
begin if Step<>Value then begin Step:=Value;RebuildMeshNative;end;end;
procedure TTerrainBorders98.SetBorder(Value,NewStep:Single);
begin Border:=Value;Step:=NewStep;ResizeNeighborsNative;RebuildMeshNative;end;
procedure TTerrainBorders98.FillNeighbors(Value:Byte);
begin if Terrain<>nil then begin
TFillTile98(Tiles[0]).FillNative(Value);
TFillTile98(Tiles[2]).FillNative(Value);
TFillTile98(Tiles[7]).FillNative(Value);
TFillTile98(Tiles[5]).FillNative(Value);
TFillTile98(Tiles[1]).FillNative(Value);
TFillTile98(Tiles[6]).FillNative(Value);
TFillTile98(Tiles[3]).FillNative(Value);
TFillTile98(Tiles[4]).FillNative(Value);
end;end;
procedure TTerrainBorders98.RebuildNeighbors;
begin RebuildMeshNative;ResizeNeighborsNative;end;
end.

unit TerrainNeighbors98;
interface
type
 THeightTile98=class
  procedure RaiseHeightNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
  procedure LowerHeightNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
  procedure PlateauNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Reproduce:Boolean);
  procedure SmoothNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte);
  procedure RandomHeightNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
 end;
 TTerrainDimensions98=class private Pad004:array[0..$CF]of Byte;public Width,Height:Integer;end;
 TTerrainNeighbors98=class
 private Pad004:array[0..$A3]of Byte;
 public Tiles:array[0..7]of THeightTile98;Pad0C8:array[0..$4B]of Byte;
 Terrain:TTerrainDimensions98;Border:Single;
  procedure RaiseHeight(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
  procedure LowerHeight(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
  procedure Plateau(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Reproduce:Boolean);
  procedure Smooth(X,Y:Integer;RoundShape:Boolean;Radius:Byte);
  procedure RandomHeight(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
 end;
function BorderRoundNative(Value:Single):Integer;
implementation
function BorderRoundNative(Value:Single):Integer;begin Result:=0;end;
procedure THeightTile98.RaiseHeightNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);begin end;
procedure THeightTile98.LowerHeightNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);begin end;
procedure THeightTile98.PlateauNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Reproduce:Boolean);begin end;
procedure THeightTile98.SmoothNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte);begin end;
procedure THeightTile98.RandomHeightNative(Row,Col:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);begin end;
procedure TTerrainNeighbors98.RaiseHeight(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
begin if Terrain<>nil then begin
Tiles[0].RaiseHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[1].RaiseHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Delta);
Tiles[2].RaiseHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[3].RaiseHeightNative(-Y,X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[4].RaiseHeightNative(-Y,X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[5].RaiseHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[6].RaiseHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Delta);
Tiles[7].RaiseHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
end;end;
procedure TTerrainNeighbors98.LowerHeight(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
begin if Terrain<>nil then begin
Tiles[0].LowerHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[1].LowerHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Delta);
Tiles[2].LowerHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[3].LowerHeightNative(-Y,X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[4].LowerHeightNative(-Y,X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[5].LowerHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[6].LowerHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Delta);
Tiles[7].LowerHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
end;end;
procedure TTerrainNeighbors98.Plateau(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Reproduce:Boolean);
begin if Terrain<>nil then begin
Tiles[0].PlateauNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Reproduce);
Tiles[1].PlateauNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Reproduce);
Tiles[2].PlateauNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Reproduce);
Tiles[3].PlateauNative(-Y,X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Reproduce);
Tiles[4].PlateauNative(-Y,X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Reproduce);
Tiles[5].PlateauNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Reproduce);
Tiles[6].PlateauNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Reproduce);
Tiles[7].PlateauNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Reproduce);
end;end;
procedure TTerrainNeighbors98.Smooth(X,Y:Integer;RoundShape:Boolean;Radius:Byte);
begin if Terrain<>nil then begin
Tiles[0].SmoothNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius);
Tiles[1].SmoothNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius);
Tiles[2].SmoothNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius);
Tiles[3].SmoothNative(-Y,X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius);
Tiles[4].SmoothNative(-Y,X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius);
Tiles[5].SmoothNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius);
Tiles[6].SmoothNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius);
Tiles[7].SmoothNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius);
end;end;
procedure TTerrainNeighbors98.RandomHeight(X,Y:Integer;RoundShape:Boolean;Radius:Byte;Delta:Single);
begin if Terrain<>nil then begin
Tiles[0].RandomHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[1].RandomHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Delta);
Tiles[2].RandomHeightNative(-Y+((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[3].RandomHeightNative(-Y,X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[4].RandomHeightNative(-Y,X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[5].RandomHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X+((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
Tiles[6].RandomHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X,RoundShape,Radius,Delta);
Tiles[7].RandomHeightNative(-Y-((BorderRoundNative(Border)+Terrain.Height)div 2),X-((BorderRoundNative(Border)+Terrain.Width)div 2),RoundShape,Radius,Delta);
end;end;
end.

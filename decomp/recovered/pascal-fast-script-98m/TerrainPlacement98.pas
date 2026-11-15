unit TerrainPlacement98;
interface
uses TerrainNeighbors98;
type
 TResizeTile98=class(THeightTile98)procedure ResizeNative(Rows,Cols:Integer);end;
 TTerrainSizing98=class(TTerrainNeighbors98)procedure ResizeNeighbors;end;
 TTransformValue98=class
 procedure Slot0;virtual;procedure Slot1;virtual;procedure AssignNative(Value:TTransformValue98);virtual;
 end;
 TSceneTransform98=class private Pad004:array[0..$3F]of Byte;public Value44,Value48,Value4C:TTransformValue98;end;
 TSceneOwner98=class private Pad004:array[0..$E3]of Byte;public Terrain:TSceneTransform98;Pad0EC:array[0..$4B]of Byte;Other:TSceneTransform98;end;
 TTerrainPlacement98=class
 private Pad004:array[0..$FB]of Byte;
 public Scene:TSceneOwner98;Reserved104:Integer;Lower,Upper,Other,Terrain:TSceneTransform98;
 function UpperSource:TSceneTransform98;
 function LowerSource:TSceneTransform98;
 procedure SetScene(Value:TSceneOwner98);
 end;
function SizeRoundNative(Value:Single):Integer;
implementation
procedure TResizeTile98.ResizeNative(Rows,Cols:Integer);begin end;
function SizeRoundNative(Value:Single):Integer;begin Result:=0;end;
procedure TTransformValue98.Slot0;begin end;
procedure TTransformValue98.Slot1;begin end;
procedure TTransformValue98.AssignNative(Value:TTransformValue98);begin end;
function TTerrainPlacement98.UpperSource:TSceneTransform98;begin Result:=nil;end;
function TTerrainPlacement98.LowerSource:TSceneTransform98;begin Result:=nil;end;
procedure TTerrainSizing98.ResizeNeighbors;
begin if Terrain<>nil then begin
TResizeTile98(Tiles[0]).ResizeNative(SizeRoundNative(Border),SizeRoundNative(Border));
TResizeTile98(Tiles[2]).ResizeNative(SizeRoundNative(Border),SizeRoundNative(Border));
TResizeTile98(Tiles[7]).ResizeNative(SizeRoundNative(Border),SizeRoundNative(Border));
TResizeTile98(Tiles[5]).ResizeNative(SizeRoundNative(Border),SizeRoundNative(Border));
TResizeTile98(Tiles[1]).ResizeNative(SizeRoundNative(Border),Terrain.Width);
TResizeTile98(Tiles[6]).ResizeNative(SizeRoundNative(Border),Terrain.Width);
TResizeTile98(Tiles[3]).ResizeNative(Terrain.Height,SizeRoundNative(Border));
TResizeTile98(Tiles[4]).ResizeNative(Terrain.Height,SizeRoundNative(Border));
end;end;
procedure TTerrainPlacement98.SetScene(Value:TSceneOwner98);
begin Scene:=Value;
Upper.Value48.AssignNative(UpperSource.Value48);
Upper.Value4C.AssignNative(UpperSource.Value4C);
Upper.Value44.AssignNative(UpperSource.Value44);
Lower.Value48.AssignNative(LowerSource.Value48);
Lower.Value4C.AssignNative(LowerSource.Value4C);
Lower.Value44.AssignNative(LowerSource.Value44);
Other.Value48.AssignNative(Scene.Other.Value48);
Other.Value4C.AssignNative(Scene.Other.Value4C);
Other.Value44.AssignNative(Scene.Other.Value44);
Terrain.Value48.AssignNative(Scene.Terrain.Value48);
Terrain.Value4C.AssignNative(Scene.Terrain.Value4C);
Terrain.Value44.AssignNative(Scene.Terrain.Value44);
end;
end.

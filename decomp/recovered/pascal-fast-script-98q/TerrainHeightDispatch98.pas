unit TerrainHeightDispatch98;
interface
uses TerrainNeighbors98,ScriptMapNative81;
type
 TDispatchTile98=class(THeightTile98)
 public Rows,Cols:Integer;
 procedure SetHeightNative(Row,Col:Integer;Value:Single);
 end;
 TPatternWorld98=class
 private Pad004:array[0..$C3]of Byte;
 public Heights:TMapHeightValuesView;Pad0CC:array[0..$1B]of Byte;Neighbors:TTerrainNeighbors98;
 end;
 TPatternOwner98=class
 private Pad004:array[0..$B]of Byte;
 public World:TPatternWorld98;
 end;
 TTerrainHeightDispatch98=class
 public Owner:TPatternOwner98;
 procedure SetHeight(X,Y:Integer;Value:Single);
 end;
function BorderSizeNative(Value:Single):Integer;
implementation
function BorderSizeNative(Value:Single):Integer;begin Result:=0;end;
procedure TDispatchTile98.SetHeightNative(Row,Col:Integer;Value:Single);begin end;
procedure TTerrainHeightDispatch98.SetHeight(X,Y:Integer;Value:Single);
var HalfX,HalfY,BorderSize:Integer;
begin HalfX:=Owner.World.Heights.Height div 2;HalfY:=Owner.World.Heights.Width div 2;BorderSize:=BorderSizeNative(Owner.World.Neighbors.Border);
if X< -HalfX then begin
if Y< -HalfY then TDispatchTile98(Owner.World.Neighbors.Tiles[0]).SetHeightNative(X+BorderSize+HalfX,Y+BorderSize+HalfY,Value)
else if Y<=HalfY then TDispatchTile98(Owner.World.Neighbors.Tiles[1]).SetHeightNative(X+BorderSize+HalfX,Y+HalfY,Value)
else TDispatchTile98(Owner.World.Neighbors.Tiles[2]).SetHeightNative(X+BorderSize+HalfX,Y-HalfY,Value)
;
end else if X<=HalfX then begin
if Y< -HalfY then TDispatchTile98(Owner.World.Neighbors.Tiles[3]).SetHeightNative(X+HalfX,Y+BorderSize+HalfY,Value)
else if Y<=HalfY then Owner.World.Heights.SetValue(Y+HalfY,HalfX-X,Value)
else TDispatchTile98(Owner.World.Neighbors.Tiles[4]).SetHeightNative(X+HalfX,Y-HalfY,Value)
;
end else begin
if Y< -HalfY then TDispatchTile98(Owner.World.Neighbors.Tiles[5]).SetHeightNative(X-HalfX,Y+BorderSize+HalfY,Value)
else if Y<=HalfY then TDispatchTile98(Owner.World.Neighbors.Tiles[6]).SetHeightNative(X-HalfX,Y+HalfY,Value)
else TDispatchTile98(Owner.World.Neighbors.Tiles[7]).SetHeightNative(X-HalfX,Y-HalfY,Value)
;
end;end;
end.

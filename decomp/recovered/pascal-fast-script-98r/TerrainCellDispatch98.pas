unit TerrainCellDispatch98;
interface
uses TerrainHeightDispatch98,ScriptMapNative81;
type
 TDispatchCells98=class(TDispatchTile98)
 function CellNative(Row,Col:Integer):TMapTerrainCell;
 end;
 TTerrainCellDispatch98=class(TTerrainHeightDispatch98)
 function Cell(X,Y:Integer):TMapTerrainCell;
 end;
implementation
function TDispatchCells98.CellNative(Row,Col:Integer):TMapTerrainCell;begin end;
function TTerrainCellDispatch98.Cell(X,Y:Integer):TMapTerrainCell;
var HalfX,HalfY,BorderSize:Integer;Temp:Byte;
begin
HalfX:=Owner.World.Heights.Height div 2;HalfY:=Owner.World.Heights.Width div 2;
BorderSize:=TDispatchTile98(Owner.World.Neighbors.Tiles[3]).Rows;
if X< -HalfX then begin
if Y< -HalfY then Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[0]).CellNative(-X-HalfX-1,Y+BorderSize+HalfY)
else if Y<HalfY then Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[1]).CellNative(-X-HalfX-1,Y+HalfY)
else Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[2]).CellNative(-X-HalfX-1,Y-HalfY)
;
end else if X<HalfX then begin
if Y< -HalfY then Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[3]).CellNative(-X+HalfX-1,Y+BorderSize+HalfY)
else if Y<HalfY then Result:=Owner.World.Heights.Cell(Y+HalfY,X+HalfX)
else Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[4]).CellNative(-X+HalfX-1,Y-HalfY)
;
end else begin
if Y< -HalfY then Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[5]).CellNative(-X+BorderSize+HalfX-1,Y+BorderSize+HalfY)
else if Y<HalfY then Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[6]).CellNative(-X+BorderSize+HalfX-1,Y+HalfY)
else Result:=TDispatchCells98(Owner.World.Neighbors.Tiles[7]).CellNative(-X+BorderSize+HalfX-1,Y-HalfY)
;
end;
if (X< -HalfX) or (X>=HalfX) or (Y< -HalfY) or (Y>=HalfY) then begin
Temp:=Result.Tiles[0,0];Result.Tiles[0,0]:=Result.Tiles[1,0];Result.Tiles[1,0]:=Result.Tiles[1,1];Result.Tiles[1,1]:=Result.Tiles[0,1];Result.Tiles[0,1]:=Temp;
end;end;
end.

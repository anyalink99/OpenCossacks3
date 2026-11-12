unit TerrainCoordinates92;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TCoordinateCells92=class(TObject)
  Width,Height:Integer;
  function AngleX(X,Y,Step:Integer):Single;
  function AngleZ(X,Y,Step:Integer):Single;
 end;
 TTerrainCoordinates92=class(TObject)
  Gap004:array[0..$C3]of Byte;Cells:TCoordinateCells92;
  Gap0CC:array[0..7]of Byte;Width,Height:Integer;
  function AngleX(X,Y,Step:Single):Single;
  function AngleZ(X,Y,Step:Single):Single;
  function HeightAt(X,Z:Single):Single;
  function HeightWithOffset(X,Y,Z,Offset:Single):Single;
 end;
 THeightCoordinates92=class(TObject)
  Gap004:array[0..$9B]of Byte;Cells:TCoordinateCells92;
  Gap0A4:array[0..$8F]of Byte;Columns,Rows,Step:Integer;
  function CenterX(Index:Integer):Single;
  function CenterY(Index:Integer):Single;
  function ColumnAt(X:Single):Integer;
  function RowAt(Y:Single):Integer;
 end;
function TerrainFloor92(Value:Single):Integer;
function TerrainRound92(Value:Single):Integer;
function TerrainGridIndex92(Value:Single):Integer;
implementation
function TCoordinateCells92.AngleX(X,Y,Step:Integer):Single;begin raise Exception.Create('Native cell slope X');end;
function TCoordinateCells92.AngleZ(X,Y,Step:Integer):Single;begin raise Exception.Create('Native cell slope Z');end;
function TTerrainCoordinates92.HeightAt(X,Z:Single):Single;begin raise Exception.Create('Native height sampling');end;
function TerrainFloor92(Value:Single):Integer;begin raise Exception.Create('Native floor');end;
function TerrainRound92(Value:Single):Integer;begin raise Exception.Create('Native round');end;
function TerrainGridIndex92(Value:Single):Integer;begin raise Exception.Create('Native rounded grid index');end;
function TTerrainCoordinates92.AngleX(X,Y,Step:Single):Single;
begin Result:=Cells.AngleX(TerrainFloor92(X)+Width div 2,TerrainFloor92(-Y)+Height div 2,TerrainRound92(Step));end;
function TTerrainCoordinates92.AngleZ(X,Y,Step:Single):Single;
begin Result:=Cells.AngleZ(TerrainFloor92(X)+Width div 2,TerrainFloor92(-Y)+Height div 2,TerrainRound92(Step));end;
function TTerrainCoordinates92.HeightWithOffset(X,Y,Z,Offset:Single):Single;
begin Result:=HeightAt(X,-Z)+Offset;end;
function THeightCoordinates92.CenterX(Index:Integer):Single;
begin Result:=Index*Step-Cells.Width*0.5+Step*0.5;end;
function THeightCoordinates92.CenterY(Index:Integer):Single;
begin Result:=Index*Step-Cells.Height*0.5+Step*0.5;end;
function THeightCoordinates92.ColumnAt(X:Single):Integer;
begin Result:=TerrainGridIndex92(Cells.Width div 2+X)div Step;if Result>=Columns then Result:=Columns-1 else if Result<0 then Result:=0;end;
function THeightCoordinates92.RowAt(Y:Single):Integer;
begin Result:=TerrainGridIndex92(Cells.Height div 2+Y)div Step;if Result>=Rows then Result:=Rows-1 else if Result<0 then Result:=0;end;
end.

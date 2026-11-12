unit TerrainQueries92;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TTerrainTile92=packed record
  Heights:array[0..1,0..1]of ShortInt;
  Occupied:array[0..1,0..1]of Boolean;
  Reserved:array[0..4]of Byte;
 end;
 PTerrainTile92=^TTerrainTile92;
 TTerrainCells92=class(TObject)
  function Cell(X,Y:Cardinal):TTerrainTile92;
 end;
 TTerrainQueries92=class(TObject)
  Reserved004:array[0..$C3]of Byte;
  Cells:TTerrainCells92;
  Reserved0CC:array[0..7]of Byte;
  Width,Height:Integer;
  procedure Resize(X,Y:Integer);
  procedure SetWidth(Value:Integer);
  procedure SetHeight(Value:Integer);
  function SampleHeight(X,Y:Cardinal):ShortInt;
  function SampleOccupied(X,Y:Cardinal):Boolean;
 end;
function InBounds92(Value,Lower,Upper:Integer):Boolean;
implementation
function TTerrainCells92.Cell(X,Y:Cardinal):TTerrainTile92;
begin raise Exception.Create('Retained native terrain cell result');end;
procedure TTerrainQueries92.Resize(X,Y:Integer);
begin raise Exception.Create('Retained native terrain allocation');end;
function InBounds92(Value,Lower,Upper:Integer):Boolean;
begin raise Exception.Create('Retained native inclusive integer bounds');end;
procedure TTerrainQueries92.SetWidth(Value:Integer);
begin Resize(Value,Height);end;
procedure TTerrainQueries92.SetHeight(Value:Integer);
begin Resize(Width,Value);end;
function TTerrainQueries92.SampleHeight(X,Y:Cardinal):ShortInt;
begin
 if InBounds92(X,0,Width*2-1)and InBounds92(Y,0,Height*2-1)then
  Result:=Cells.Cell(X shr 1,Y shr 1).Heights[X and 1,Y and 1]
 else Result:=0;
end;
function TTerrainQueries92.SampleOccupied(X,Y:Cardinal):Boolean;
begin
 if InBounds92(X,0,Width*2-1)and InBounds92(Y,0,Width*2-1)then
  Result:=Cells.Cell(X shr 1,Y shr 1).Occupied[X and 1,Y and 1]
 else Result:=False;
end;
end.

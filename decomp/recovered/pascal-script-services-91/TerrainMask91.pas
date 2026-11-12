unit TerrainMask91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TTerrainTile91=packed record
  Heights:array[0..1,0..1]of ShortInt;
  Occupied:array[0..1,0..1]of Boolean;
  Reserved:array[0..4]of Byte;
 end;
 TTerrainCells91=class(TObject)
  Width,Height:Integer;
  function Cell(X,Y:Integer):TTerrainTile91;
 end;
 TTerrainMaskRows91=array of array of ShortInt;
 TTerrainMask91=class(TObject)
  Gap004:array[0..$9B]of Byte;Grid:TTerrainCells91;
  Gap0A4:array[0..$9F]of Byte;Cache:TTerrainMaskRows91;
  function Occupied(X,Y:Integer):Boolean;
 end;
implementation
function TTerrainCells91.Cell(X,Y:Integer):TTerrainTile91;
begin raise Exception.Create('Retained native terrain cell boundary');end;
function TTerrainMask91.Occupied(X,Y:Integer):Boolean;
var H:ShortInt;I,J,NX,NY:Integer;
begin
 if(X<0)or(Y<0)or(Grid.Width*2<=X)or(Grid.Height*2<=Y)or(Cache=nil)then begin Result:=False;Exit;end;
 H:=Cache[X][Y];
 if H>-1 then begin Result:=Boolean(H);Exit;end;
 with Grid do begin
  H:=Cell(X shr 1,Y shr 1).Heights[X and 1,Y and 1];
  for I:=-1 to 1 do
   for J:=-1 to 1 do
    if(I<>0)or(J<>0)then begin
     NX:=I*2+X;NY:=J*2+Y;
     if(Cell(NX shr 1,NY shr 1).Heights[NX and 1,NY and 1]=H+1)and
       Cell(NX shr 1,NY shr 1).Occupied[NX and 1,NY and 1]then begin
      Result:=Cell(X shr 1,Y shr 1).Occupied[X and 1,Y and 1];
      Cache[X][Y]:=ShortInt(Result);Exit;
     end;
    end;
 end;
 Result:=False;Cache[X][Y]:=ShortInt(Result);
end;
end.

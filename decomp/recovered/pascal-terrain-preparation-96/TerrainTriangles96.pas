unit TerrainTriangles96;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TVector3=record X,Y,Z:Single;end;
 TBorderGrid96=class(TObject)
  Rows,Columns:Integer;
  function Sample(Row,Col:Integer):Single;
 end;
 TBorderTiles96=class(TObject)
  Gap004:array[0..$A3]of Byte;
  TopLeft,Top,TopRight,Left,Right,BottomLeft,Bottom,BottomRight:TBorderGrid96;
 end;
 TVector2=record X,Y:Single;end;
 TVector4=record X,Y,Z,W:Single;end;
 THeightQuery96=procedure(X,Y:Single;var Z:Single;var Color:TVector4;var UV:TVector2)of object;
 TPattern96=packed record Heights:array[0..1,0..1]of ShortInt;Marks:array[0..1,0..1]of Byte;Reserved:array[0..4]of Byte;end;
 TTerrainCells96=class(TObject)
  function Sample(X,Y:Integer):Single;
  function Pattern(X,Y:Integer):TPattern96;
 end;
 THeightQueryView96=class(TObject)
  Gap004:array[0..$B3]of Byte;OnHeight:THeightQuery96;
  function IsMasked(X,Y:Integer):Boolean;
 end;
 TTerrainTriangles96=class(TObject)
  Gap004:array[0..$C3]of Byte;Cells:TTerrainCells96;Field:THeightQueryView96;Gap0D0:array[0..3]of Byte;Width,Height:Integer;
  Gap0DC:array[0..11]of Byte;Borders:TBorderTiles96;
  procedure BoundaryTriangle(const P:TVector3;var A,B,C:TVector3);
  procedure NormalAt(var N:TVector3;X,Y:Single);
  function PatternHeightAt(X,Y:Single):Single;
 end;
function TerrainFloor96(Value:Single):Integer;
procedure SetVector96(var V:TVector3;X,Y,Z:Single);
function Subtract96(const A,B:TVector3):TVector3;
procedure Cross96(const A,B:TVector3;var N:TVector3);
procedure Negate96(var N:TVector3);
function SetRoundMode96(Mode:Byte):Byte;
function TerrainRound96(Value:Single):Integer;
function MinimumPattern96(const P:TPattern96):ShortInt;
implementation
function Subtract96(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained native local vector result');end;
procedure Cross96(const A,B:TVector3;var N:TVector3);begin raise Exception.Create('Retained native vector cross destination');end;
procedure Negate96(var N:TVector3);begin raise Exception.Create('Retained native normal negation');end;
function SetRoundMode96(Mode:Byte):Byte;begin raise Exception.Create('Retained native FPU rounding mode');end;
function TerrainRound96(Value:Single):Integer;begin raise Exception.Create('Retained native rounding');end;
function MinimumPattern96(const P:TPattern96):ShortInt;begin raise Exception.Create('Retained native pattern extremum');end;
function TTerrainCells96.Pattern(X,Y:Integer):TPattern96;begin raise Exception.Create('Retained native13-byte pattern result');end;
function TBorderGrid96.Sample(Row,Col:Integer):Single;begin raise Exception.Create('Retained native border grid sample');end;
function TerrainFloor96(Value:Single):Integer;begin raise Exception.Create('Retained native floor');end;
procedure SetVector96(var V:TVector3;X,Y,Z:Single);begin raise Exception.Create('Retained native12-byte vector result');end;
procedure TTerrainTriangles96.BoundaryTriangle(const P:TVector3;var A,B,C:TVector3);
var X,Z:Single;Col,Row,IX,IZ:Integer;Tile:TBorderGrid96;
begin
 X:=P.X;Z:=P.Z;IX:=TerrainFloor96(X);IZ:=TerrainFloor96(Z);
 if X < -Width*0.5 then begin
  if Z < -Height*0.5 then begin Tile:=Borders.TopLeft;Col:=TerrainFloor96(X)+Width div 2+Tile.Columns;Row:=TerrainFloor96(Z)+Height div 2+Tile.Rows;end
  else if Z > Height*0.5 then begin Tile:=Borders.BottomLeft;Col:=TerrainFloor96(X)+Width div 2+Tile.Columns;Row:=TerrainFloor96(Z)-Height div 2;end
  else begin Tile:=Borders.Left;Col:=TerrainFloor96(X)+Width div 2+Tile.Columns;Row:=TerrainFloor96(Z)+Height div 2;end
 end else if X > Width*0.5 then begin
  if Z < -Height*0.5 then begin Tile:=Borders.TopRight;Col:=TerrainFloor96(X)-Width div 2;Row:=TerrainFloor96(Z)+Height div 2+Tile.Rows;end
  else if Z > Height*0.5 then begin Tile:=Borders.BottomRight;Col:=TerrainFloor96(X)-Width div 2;Row:=TerrainFloor96(Z)-Height div 2;end
  else begin Tile:=Borders.Right;Col:=TerrainFloor96(X)-Width div 2;Row:=TerrainFloor96(Z)+Height div 2;end
 end else if Z < -Height*0.5 then begin Tile:=Borders.Top;Col:=TerrainFloor96(X)+Width div 2;Row:=TerrainFloor96(Z)+Height div 2+Tile.Rows;end
 else if Z > Height*0.5 then begin Tile:=Borders.Bottom;Col:=TerrainFloor96(X)+Width div 2;Row:=TerrainFloor96(Z)-Height div 2;end;

 if Tile<>nil then begin
  if Col=-1 then Col:=0;
  if Row=-1 then Row:=0;
  SetVector96(B,-IX-1,Tile.Sample(Row+1,Col),IZ+1);
  SetVector96(C,-IX,Tile.Sample(Row,Col+1),IZ);
  if (Height+Z-IZ+1)-(Width+X-IX)<1 then
   SetVector96(A,-IX-1,Tile.Sample(Row,Col),IZ)
  else begin
   A:=B;B:=C;C:=A;
   SetVector96(A,-IX,Tile.Sample(Row+1,Col+1),IZ+1);
  end;
 end;
end;
function TTerrainCells96.Sample(X,Y:Integer):Single;begin raise Exception.Create('Retained native full terrain sample');end;
function THeightQueryView96.IsMasked(X,Y:Integer):Boolean;begin raise Exception.Create('Retained native height occupancy predicate');end;
procedure TTerrainTriangles96.NormalAt(var N:TVector3;X,Y:Single);
var IX,IY,Col,Row:Integer;A,B,C:TVector3;
begin
 with Self do begin
 Y:=-Y;IX:=TerrainFloor96(X);IY:=TerrainFloor96(Y);
 Col:=Width div 2+IX;Row:=Height div 2+TerrainFloor96(-Y);
 if IY=Y then Dec(Row);
 SetVector96(A,IX+1,Cells.Sample(Col+1,Row),IY+1);
 SetVector96(B,IX,Cells.Sample(Col,Row+1),IY);
 if X-IX+1-(Y-IY)>1 then begin SetVector96(C,IX+1,Cells.Sample(Col+1,Row+1),IY);end
 else begin SetVector96(C,IX,Cells.Sample(Col,Row),IY+1);end;
 Cross96(Subtract96(C,A),Subtract96(C,B),N);
 if N.Y<0 then Negate96(N);
 end;
end;
function TTerrainTriangles96.PatternHeightAt(X,Y:Single):Single;
var I,J:Integer;
begin
 SetRoundMode96(0);
 I:=TerrainRound96(X)+Width div 2;J:=TerrainRound96(Y)+Height div 2;
 if Field.IsMasked(I*2,J*2)then Result:=MinimumPattern96(Cells.Pattern(I,Height-J))+Cells.Sample(I,J)+0.5
 else Result:=Cells.Pattern(I,Height-J).Heights[0,0]+Cells.Sample(I,J);
end;
end.

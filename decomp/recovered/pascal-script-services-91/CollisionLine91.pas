unit CollisionLine91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TLinePoint91=packed record X,Z:Single;end;
 TLineGrid91=class(TObject)
  Width,Height:Integer;Gap00C:array[0..15]of Byte;CellSize:Integer;
  function WorldToCell(const V:TVector3):TGridPoint;
  function CellToWorld(const V:TGridPoint):TVector3;
  function Detailed(Z,X:Integer):Boolean;
 end;
 TCollisionLine91=class(TObject)
  Grid:TLineGrid91;
  function Walkable(X,Z:Integer):Boolean;
  function CheckLine(const First,Last:TVector3;var Hit:TVector3):Byte;
 end;
function LineSubtract91(const A,B:TVector3):TVector3;
function LineLength91(const V:TVector3):Single;
procedure LineNormalize91(var V:TVector3;Factor:Single);
procedure LineScale91(const V:TVector3;var OutV:TVector3;Factor:Single);
function LineSign91(Value:Single):Single;
procedure LineScalePoint91(var V:TLinePoint91;Factor:Single);
function LineRound91(Value:Single):Integer;
function LineIntersect91(Ax,Az,Bx,Bz,Cx,Cz,Dx,Dz:Single;var X,Z:Single):Boolean;
function LineDistance291(const A,B:TVector3):Single;
function LineAdd91(const A,B:TVector3):TVector3;
implementation
function TLineGrid91.WorldToCell(const V:TVector3):TGridPoint;begin raise Exception.Create('Native grid pair result');end;
function TLineGrid91.CellToWorld(const V:TGridPoint):TVector3;begin raise Exception.Create('Native grid vector result');end;
function TLineGrid91.Detailed(Z,X:Integer):Boolean;begin raise Exception.Create('Native grid subdivision flag');end;
function TCollisionLine91.Walkable(X,Z:Integer):Boolean;begin raise Exception.Create('Native walkability');end;
function LineSubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native subtract');end;
function LineLength91(const V:TVector3):Single;begin raise Exception.Create('Native length');end;
procedure LineNormalize91(var V:TVector3;Factor:Single);begin raise Exception.Create('Native vector scale in place');end;
procedure LineScale91(const V:TVector3;var OutV:TVector3;Factor:Single);begin raise Exception.Create('Native scaled vector result');end;
function LineSign91(Value:Single):Single;begin raise Exception.Create('Native sign');end;
procedure LineScalePoint91(var V:TLinePoint91;Factor:Single);begin raise Exception.Create('Native planar scale');end;
function LineRound91(Value:Single):Integer;begin raise Exception.Create('Native round');end;
function LineIntersect91(Ax,Az,Bx,Bz,Cx,Cz,Dx,Dz:Single;var X,Z:Single):Boolean;begin raise Exception.Create('Native infinite line intersection');end;
function LineDistance291(const A,B:TVector3):Single;begin raise Exception.Create('Native squared distance');end;
function LineAdd91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native add');end;
function TCollisionLine91.CheckLine(const First,Last:TVector3;var Hit:TVector3):Byte;
var Cell,CenterCell:TGridPoint;Distance:Single;
 A,B,C,OffsetA,OffsetB,OffsetC,CornerA,CornerB,CornerC:TLinePoint91;
 Twice:Single;Distance2:Single;HasFirst:Boolean;CellSize:Integer;
 SignX,SignZ:Single;Width,Height:Integer;G:TLineGrid91;
 Direction,Previous,Current,Center,Step:TVector3;
begin
 Width:=Grid.Width;Height:=Grid.Height;
 Direction:=LineSubtract91(Last,First);Distance:=LineLength91(Direction);
 if Distance<0.000001 then begin
  Hit:=First;Cell:=Grid.WorldToCell(Hit);
  if (Cell.Z>=Height)or(Cell.Z<0)or(Cell.X>=Width)or(Cell.X<0)then begin Result:=1;Exit;end;
  if not Walkable(Cell.X,Cell.Z)then Result:=2 else Result:=0;
  Exit;
 end;
 LineNormalize91(Direction,1/Distance);
 Current:=First;Previous:=First;LineScale91(Direction,Step,0.05);
 SignX:=LineSign91(Direction.X);SignZ:=LineSign91(Direction.Z);
 OffsetA.X:=-SignX*0.25;OffsetA.Z:=0.25*SignZ;
 OffsetB.X:=0.25*SignX;OffsetB.Z:=0.25*SignZ;
 OffsetC.X:=0.25*SignX;OffsetC.Z:=-SignZ*0.25;
 CellSize:=Grid.CellSize;CornerA:=OffsetA;CornerB:=OffsetB;CornerC:=OffsetC;
 LineScalePoint91(CornerA,CellSize);LineScalePoint91(CornerB,CellSize);LineScalePoint91(CornerC,CellSize);
 Distance2:=Distance*Distance;
 repeat
  Hit:=Current;
  Twice:=2*Current.X;
  if Abs(LineRound91(Twice)-Twice)<0.000001 then
   if Direction.X<0 then Hit.X:=Hit.X-0.05 else Hit.X:=Hit.X+0.05;
  Twice:=2*Current.Z;
  if Abs(LineRound91(Twice)-Twice)<0.000001 then
   if Direction.Z<0 then Hit.Z:=Hit.Z-0.05 else Hit.Z:=Hit.Z+0.05;
  Cell:=Grid.WorldToCell(Hit);
  if (Cell.Z>=Height)or(Cell.Z<0)or(Cell.X>=Width)or(Cell.X<0)then begin Result:=1;Hit:=Previous;Exit;end;
  if not Walkable(Cell.X,Cell.Z)then begin Result:=2;Hit:=Previous;Exit;end;
  G:=Grid;
  if not G.Detailed(Cell.Z,Cell.X)then begin
   CenterCell.X:=Cell.X div CellSize*CellSize+CellSize div 2;
   CenterCell.Z:=Cell.Z div CellSize*CellSize+CellSize div 2;
   Center:=G.CellToWorld(CenterCell);Center.X:=Center.X-0.25;Center.Z:=Center.Z-0.25;
   A.X:=Center.X+CornerA.X;A.Z:=Center.Z+CornerA.Z;
   B.X:=Center.X+CornerB.X;B.Z:=Center.Z+CornerB.Z;
   C.X:=Center.X+CornerC.X;C.Z:=Center.Z+CornerC.Z;
  end else begin
   Center:=G.CellToWorld(Cell);
   A.X:=Center.X+OffsetA.X;A.Z:=Center.Z+OffsetA.Z;
   B.X:=Center.X+OffsetB.X;B.Z:=Center.Z+OffsetB.Z;
   C.X:=Center.X+OffsetC.X;C.Z:=Center.Z+OffsetC.Z;
  end;
  HasFirst:=LineIntersect91(A.X,A.Z,B.X,B.Z,First.X,First.Z,Last.X,Last.Z,Previous.X,Previous.Z);
  if LineIntersect91(B.X,B.Z,C.X,C.Z,First.X,First.Z,Last.X,Last.Z,Hit.X,Hit.Z)then begin
   if (not HasFirst)or(LineDistance291(Hit,First)<LineDistance291(Previous,First))then Previous:=Hit;
  end else if not HasFirst then begin Hit:=Current;Result:=0;Exit;end;
  if LineDistance291(Previous,First)>=Distance2 then begin Hit:=Last;Break;end;
  Current:=LineAdd91(Previous,Step);
 until False;
 Result:=0;Hit.Y:=0;
end;
end.

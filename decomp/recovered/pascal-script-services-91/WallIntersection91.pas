unit WallIntersection91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TWallTemplate91=class(TObject)Gap004:array[0..47]of Byte;Width:Single;end;
 TWallSegment91=class(TObject)Gap004:array[0..11]of Byte;Template:TWallTemplate91;First,Last:TVector3;end;
 TWallList91=class(TObject)Reserved:Integer;Items:Pointer;Count:Integer;function Item(Index:Integer):TWallSegment91;end;
 TWallIntersection91=class(TObject)
  Gap004:array[0..119]of Byte;Walls:TWallList91;
  function SegmentIntersect(First,Last:TVector3;var Hit:TVector3):Boolean;
 end;
function WallSubtract91(const A,B:TVector3):TVector3;
function WallAdd91(const A,B:TVector3):TVector3;
function WallScale91(const A:TVector3;Scale:Single):TVector3;
procedure WallNormalize91(var A:TVector3);
function WallDistance91(const A,B:TVector3):Single;
function WallPoint91(X,Y,Z:Single):TVector3;
function WallSegments91(X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single;var HitX,HitZ:Single):Boolean;
implementation
function TWallList91.Item(Index:Integer):TWallSegment91;begin raise Exception.Create('Native wall list boundary');end;
function WallSubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector subtraction boundary');end;
function WallAdd91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector addition boundary');end;
function WallScale91(const A:TVector3;Scale:Single):TVector3;begin raise Exception.Create('Native vector scale boundary');end;
procedure WallNormalize91(var A:TVector3);begin raise Exception.Create('Native vector normalize boundary');end;
function WallDistance91(const A,B:TVector3):Single;begin raise Exception.Create('Native planar distance boundary');end;
function WallPoint91(X,Y,Z:Single):TVector3;begin raise Exception.Create('Native vector construction boundary');end;
function WallSegments91(X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single;var HitX,HitZ:Single):Boolean;begin raise Exception.Create('Native planar intersection boundary');end;
function TWallIntersection91.SegmentIntersect(First,Last:TVector3;var Hit:TVector3):Boolean;
var Width,HitX,HitZ,OtherX,OtherZ,Nearest:Single;FirstBlocked,LastBlocked:Boolean;I,J:Integer;A,B,Direction,C,D:TVector3;
begin
 Result:=False;Nearest:=3.4E38;Hit:=NativeUniformDefault3;
 for I:=0 to Walls.Count-1 do begin
  A:=Walls.Item(I).First;B:=Walls.Item(I).Last;
  Direction:=WallSubtract91(B,A);WallNormalize91(Direction);
  Width:=Walls.Item(I).Template.Width;Width:=2*Width;
  A:=WallSubtract91(A,WallScale91(Direction,Width));B:=WallAdd91(B,WallScale91(Direction,Width));
  if WallSegments91(First.X,First.Z,Last.X,Last.Z,A.X,A.Z,B.X,B.Z,HitX,HitZ)then begin
   FirstBlocked:=False;LastBlocked:=False;
   for J:=0 to Walls.Count-1 do
    if I<>J then begin
     C:=Walls.Item(J).First;D:=Walls.Item(J).Last;
     Direction:=WallSubtract91(D,C);WallNormalize91(Direction);
     Width:=Walls.Item(J).Template.Width;Width:=2*Width;
     C:=WallSubtract91(C,WallScale91(Direction,Width));D:=WallAdd91(D,WallScale91(Direction,Width));
     if WallSegments91(A.X,A.Z,HitX,HitZ,C.X,C.Z,D.X,D.Z,OtherX,OtherZ)then FirstBlocked:=True;
     if WallSegments91(B.X,B.Z,HitX,HitZ,C.X,C.Z,D.X,D.Z,OtherX,OtherZ)then LastBlocked:=True;
     if FirstBlocked and LastBlocked then Break;
    end;
   if FirstBlocked and LastBlocked then
    if WallDistance91(First,WallPoint91(HitX,0,HitZ))<Nearest then begin
     Nearest:=WallDistance91(First,WallPoint91(HitX,0,HitZ));
     Hit:=WallPoint91(HitX,0,HitZ);
    end;
   Result:=True;
  end;
 end;
end;
end.

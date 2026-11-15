unit GroupGeometry102;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;
 TFormation=class Gap004:array[0..55]of Byte;Left,Right,Top,Bottom:Integer;end;
 TGroup=class
  Gap004:array[0..15]of Byte;Formation:TFormation;Gap018:array[0..47]of Byte;
  Position,Direction:TVector3;Reserved060:Integer;DirectPosition,DirectDirection:TVector3;
  Gap07C:array[0..11]of Byte;ScaleX,ScaleZ:Single;
  function FrontRight:TVector3;
  function FrontLeft:TVector3;
  function BackRight:TVector3;
  function BackLeft:TVector3;
 end;
function Normalize(const V:TVector3):TVector3;
function RotateY(const V:TVector3;Angle:Single):TVector3;
function Scale(const V:TVector3;Factor:Single):TVector3;
function Add(const A,B:TVector3):TVector3;
function Subtract(const A,B:TVector3):TVector3;
implementation
function Normalize(const V:TVector3):TVector3;begin Result[0]:=0;end;
function RotateY(const V:TVector3;Angle:Single):TVector3;begin Result[0]:=0;end;
function Scale(const V:TVector3;Factor:Single):TVector3;begin Result[0]:=0;end;
function Add(const A,B:TVector3):TVector3;begin Result[0]:=0;end;
function Subtract(const A,B:TVector3):TVector3;begin Result[0]:=0;end;
function TGroup.FrontRight:TVector3;
var HalfWidth,HalfHeight:Single;Forward,Side:TVector3;L,R,T,B:Integer;
begin
 Forward:=Normalize(DirectDirection);Side:=Normalize(RotateY(Forward,Pi/2));
 L:=Formation.Left;R:=Formation.Right;B:=Formation.Bottom;T:=Formation.Top;
 HalfWidth:=(L+R)/2;HalfHeight:=(B+T)/2;
 Result:=Add(Add(DirectPosition,Scale(Forward,HalfHeight*ScaleZ)),Scale(Side,HalfWidth*ScaleX));
end;
function TGroup.FrontLeft:TVector3;
var HalfWidth,HalfHeight:Single;Forward,Side:TVector3;L,R,T,B:Integer;
begin
 Forward:=Normalize(DirectDirection);Side:=Normalize(RotateY(Forward,-Pi/2));
 L:=Formation.Left;R:=Formation.Right;B:=Formation.Bottom;T:=Formation.Top;
 HalfWidth:=(L+R)/2;HalfHeight:=(B+T)/2;
 Result:=Add(Add(DirectPosition,Scale(Forward,HalfHeight*ScaleZ)),Scale(Side,HalfWidth*ScaleX));
end;
function TGroup.BackRight:TVector3;
var HalfWidth,HalfHeight:Single;Forward,Side:TVector3;L,R,T,B:Integer;
begin
 Forward:=Normalize(DirectDirection);Side:=Normalize(RotateY(Forward,Pi/2));
 L:=Formation.Left;R:=Formation.Right;B:=Formation.Bottom;T:=Formation.Top;
 HalfWidth:=(L+R)/2;HalfHeight:=(B+T)/2;
 Result:=Add(Subtract(DirectPosition,Scale(Forward,HalfHeight*ScaleZ)),Scale(Side,HalfWidth*ScaleX));
end;
function TGroup.BackLeft:TVector3;
var HalfWidth,HalfHeight:Single;Forward,Side:TVector3;L,R,T,B:Integer;
begin
 Forward:=Normalize(DirectDirection);Side:=Normalize(RotateY(Forward,-Pi/2));
 L:=Formation.Left;R:=Formation.Right;B:=Formation.Bottom;T:=Formation.Top;
 HalfWidth:=(L+R)/2;HalfHeight:=(B+T)/2;
 Result:=Add(Subtract(DirectPosition,Scale(Forward,HalfHeight*ScaleZ)),Scale(Side,HalfWidth*ScaleX));
end;
end.

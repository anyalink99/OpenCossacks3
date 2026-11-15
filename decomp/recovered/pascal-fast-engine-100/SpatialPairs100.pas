unit SpatialPairs100;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;PVector3=^TVector3;
 TVector4=array[0..3]of Single;TMatrix4=array[0..3]of TVector4;PMatrix4=^TMatrix4;
 TBox=record Min,Max:TVector3 end;
 TSphere=record Position:TVector3;Radius:Single end;
 TRect=record Left,Top,Right,Bottom:Single end;
 TIntersection=(icOutside,icPartial,icInside);
 TPartition=class Gap004:array[0..328]of Byte;AxisX,AxisY:Byte;end;
 TOwner=class
  function Position:PVector3;
  function AbsolutePosition:TVector4;
  function DistanceSquared(const Position:TVector4):Single;
  function Matrix:PMatrix4;
 end;
 TChild=class
  Partition:TPartition;Reserved008:Integer;Owner:TOwner;
  Gap010:array[0..23]of Byte;Enabled:Boolean;Gap029:array[0..6]of Byte;
  Mode,DataKind,Space,Reserved033:Byte;Box:TBox;
  function Radius:Single;
  function WorldBox:TBox;
  function Sphere:TSphere;
  function Rectangle:TRect;
  function AxisPositionX:Single;
  function AxisPositionY:Single;
  procedure ClearContacts;
  procedure UpdateContacts;
  procedure SetBox(const Value:TBox);
 end;
function SphereBoxOverlap(A,B:TChild):Boolean;
function RectanglesOverlap(A,B:TChild;Margin:Single):Boolean;
function CirclesOverlap(A,B:TChild;Margin:Single):Boolean;
function CircleRectangleOverlap(A,B:TChild;Margin:Single):Boolean;
function BoxesOverlap(A,B:TChild;Margin:Single):Boolean;
function NativeSphereBox(const Sphere:TSphere;const Box:TBox):TIntersection;
function NativeRectangles(const A,B:TRect):Boolean;
function NativeCircles(X1,Y1,R1,X2,Y2,R2:Single):Boolean;
function NativeCircleRectangle(const Rect:TRect;X,Y,Radius:Single):Boolean;
function NativeBoxes(const A,B:TBox):Boolean;
function NativeVectorEqual(const A,B:TVector3):Boolean;
implementation
function TOwner.Position:PVector3;begin Result:=nil;end;
function TOwner.AbsolutePosition:TVector4;begin FillChar(Result,SizeOf(Result),0);end;
function TOwner.DistanceSquared(const Position:TVector4):Single;begin Result:=0;end;
function TOwner.Matrix:PMatrix4;begin Result:=nil;end;
function TChild.Radius:Single;begin Result:=0;end;
function TChild.WorldBox:TBox;begin FillChar(Result,SizeOf(Result),0);end;
function TChild.Sphere:TSphere;begin FillChar(Result,SizeOf(Result),0);end;
function TChild.Rectangle:TRect;begin FillChar(Result,SizeOf(Result),0);end;
procedure TChild.ClearContacts;begin end;
procedure TChild.UpdateContacts;begin end;
function NativeSphereBox(const Sphere:TSphere;const Box:TBox):TIntersection;begin Result:=icOutside;end;
function NativeRectangles(const A,B:TRect):Boolean;begin Result:=False;end;
function NativeCircles(X1,Y1,R1,X2,Y2,R2:Single):Boolean;begin Result:=False;end;
function NativeCircleRectangle(const Rect:TRect;X,Y,Radius:Single):Boolean;begin Result:=False;end;
function NativeBoxes(const A,B:TBox):Boolean;begin Result:=False;end;
function NativeVectorEqual(const A,B:TVector3):Boolean;begin Result:=False;end;
function SphereBoxOverlap(A,B:TChild):Boolean;
begin Result:=NativeSphereBox(A.Sphere,B.WorldBox)<>icOutside;end;
function RectanglesOverlap(A,B:TChild;Margin:Single):Boolean;
begin Result:=NativeRectangles(A.Rectangle,B.Rectangle);end;
function BoxesOverlap(A,B:TChild;Margin:Single):Boolean;
begin Result:=NativeBoxes(A.WorldBox,B.WorldBox);end;
function CirclesOverlap(A,B:TChild;Margin:Single):Boolean;
var AMatrix,BMatrix:PMatrix4;AxisX,AxisY:Byte;
begin
 AMatrix:=A.Owner.Matrix;BMatrix:=B.Owner.Matrix;
 AxisX:=A.Partition.AxisX;AxisY:=A.Partition.AxisY;
 Result:=NativeCircles(AMatrix^[3][AxisX],AMatrix^[3][AxisY],A.Radius+Margin,BMatrix^[3][AxisX],BMatrix^[3][AxisY],B.Radius);
end;
function CircleRectangleOverlap(A,B:TChild;Margin:Single):Boolean;
begin Result:=NativeCircleRectangle(B.Rectangle,A.AxisPositionX,A.AxisPositionY,A.Radius+Margin);end;
function TChild.AxisPositionX:Single;
begin Result:=Owner.Position^[Partition.AxisX];end;
function TChild.AxisPositionY:Single;
begin Result:=Owner.Position^[Partition.AxisY];end;
procedure TChild.SetBox(const Value:TBox);
begin
 if NativeVectorEqual(Value.Min,Box.Min)and NativeVectorEqual(Value.Max,Box.Max)then Exit;
 ClearContacts;Box:=Value;
 if Enabled and(DataKind=1)and(Mode=0)then UpdateContacts;
end;
end.

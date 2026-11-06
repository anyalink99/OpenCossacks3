unit GroupGeometry;
{$C-}{$R-}{$Q-}{$B-}
interface
type TVector3=packed record X,Y,Z:Single end;
 PFormation=^TFormation;TFormation=packed record Reserved:array[0..$3B]of Byte;Left,Right,Front,Back:Integer end;
 PGroup=^TGroup;TGroup=packed record R0:array[0..$13]of Byte;Formation:PFormation;R1:array[0..$2F]of Byte;Position,Direction:TVector3;R2:array[0..$F]of Byte;FallbackDirection:TVector3;R3:array[0..$B]of Byte;WidthScale,DepthScale:Single;R4:array[0..$B7]of Byte;DirectionCount:Integer end;
function Normalize(const V:TVector3):TVector3;
function RotateY(const V:TVector3;Angle:Single):TVector3;
function Scale(const V:TVector3;Factor:Single):TVector3;
function Add(const A,B:TVector3):TVector3;
function Subtract(const A,B:TVector3):TVector3;
function Lerp(const A,B:TVector3;Factor:Single):TVector3;
function TopLeft(Group:PGroup):TVector3;
function TopRight(Group:PGroup):TVector3;
function BottomLeft(Group:PGroup):TVector3;
function BottomRight(Group:PGroup):TVector3;
function FirstRowCenter(Group:PGroup):TVector3;
function LastRowCenter(Group:PGroup):TVector3;
implementation
uses SysUtils;
function Normalize(const V:TVector3):TVector3;begin raise Exception.Create('Uninstalled native vector boundary');end;
function RotateY(const V:TVector3;Angle:Single):TVector3;begin raise Exception.Create('Uninstalled native vector boundary');end;
function Scale(const V:TVector3;Factor:Single):TVector3;begin raise Exception.Create('Uninstalled native vector boundary');end;
function Add(const A,B:TVector3):TVector3;begin raise Exception.Create('Uninstalled native vector boundary');end;
function Subtract(const A,B:TVector3):TVector3;begin raise Exception.Create('Uninstalled native vector boundary');end;
function Lerp(const A,B:TVector3;Factor:Single):TVector3;begin raise Exception.Create('Uninstalled native vector boundary');end;
function TopLeft(Group:PGroup):TVector3;
var Width,Depth:Single;Direction,Side:TVector3;L,R,F,B:Integer;
begin
 if Group^.DirectionCount>0 then Direction:=Normalize(Group^.Direction)
 else Direction:=Normalize(Group^.FallbackDirection);
 Side:=Normalize(RotateY(Direction,1.5707963267948966));
 with Group^.Formation^ do begin L:=Left;R:=Right;B:=Back;F:=Front;end;
 Width:=(L+R)/2;Depth:=(B+F)/2;
 Result:=Add(Add(Group^.Position,Scale(Direction,Depth*Group^.DepthScale)),Scale(Side,Width*Group^.WidthScale));
end;
function TopRight(Group:PGroup):TVector3;
var Width,Depth:Single;Direction,Side:TVector3;L,R,F,B:Integer;
begin
 if Group^.DirectionCount>0 then Direction:=Normalize(Group^.Direction)
 else Direction:=Normalize(Group^.FallbackDirection);
 Side:=Normalize(RotateY(Direction,-1.5707963267948966));
 with Group^.Formation^ do begin L:=Left;R:=Right;B:=Back;F:=Front;end;
 Width:=(L+R)/2;Depth:=(B+F)/2;
 Result:=Add(Add(Group^.Position,Scale(Direction,Depth*Group^.DepthScale)),Scale(Side,Width*Group^.WidthScale));
end;
function BottomLeft(Group:PGroup):TVector3;
var Width,Depth:Single;Direction,Side:TVector3;L,R,F,B:Integer;
begin
 if Group^.DirectionCount>0 then Direction:=Normalize(Group^.Direction)
 else Direction:=Normalize(Group^.FallbackDirection);
 Side:=Normalize(RotateY(Direction,1.5707963267948966));
 with Group^.Formation^ do begin L:=Left;R:=Right;B:=Back;F:=Front;end;
 Width:=(L+R)/2;Depth:=(B+F)/2;
 Result:=Add(Subtract(Group^.Position,Scale(Direction,Depth*Group^.DepthScale)),Scale(Side,Width*Group^.WidthScale));
end;
function BottomRight(Group:PGroup):TVector3;
var Width,Depth:Single;Direction,Side:TVector3;L,R,F,B:Integer;
begin
 if Group^.DirectionCount>0 then Direction:=Normalize(Group^.Direction)
 else Direction:=Normalize(Group^.FallbackDirection);
 Side:=Normalize(RotateY(Direction,-1.5707963267948966));
 with Group^.Formation^ do begin L:=Left;R:=Right;B:=Back;F:=Front;end;
 Width:=(L+R)/2;Depth:=(B+F)/2;
 Result:=Add(Subtract(Group^.Position,Scale(Direction,Depth*Group^.DepthScale)),Scale(Side,Width*Group^.WidthScale));
end;
function FirstRowCenter(Group:PGroup):TVector3;
var HalfWidth,HalfDepth:Single;Point1,Point2,LeftSide,RightSide,Direction:TVector3;B,F:Integer;
begin
 with Group^.Formation^ do begin B:=Back;F:=Front end;
 HalfWidth:=0;HalfDepth:=(B+F)/2;
 Direction:=Normalize(Group^.Direction);
 LeftSide:=Normalize(RotateY(Direction,1.5707963267948966));
 RightSide:=Normalize(RotateY(Direction,-1.5707963267948966));
 Point1:=Add(Add(Group^.Position,Scale(Direction,HalfDepth*Group^.DepthScale)),Scale(LeftSide,HalfWidth*Group^.WidthScale));
 Point2:=Add(Add(Group^.Position,Scale(Direction,HalfDepth*Group^.DepthScale)),Scale(RightSide,HalfWidth*Group^.WidthScale));
 Result:=Lerp(Point1,Point2,0.5);
end;
function LastRowCenter(Group:PGroup):TVector3;
var HalfWidth,HalfDepth:Single;Point1,Point2,LeftSide,RightSide,Direction:TVector3;B,F:Integer;
begin
 with Group^.Formation^ do begin B:=Back;F:=Front end;
 HalfWidth:=0;HalfDepth:=(B+F)/2;
 Direction:=Normalize(Group^.Direction);
 LeftSide:=Normalize(RotateY(Direction,1.5707963267948966));
 RightSide:=Normalize(RotateY(Direction,-1.5707963267948966));
 Point1:=Add(Subtract(Group^.Position,Scale(Direction,HalfDepth*Group^.DepthScale)),Scale(RightSide,HalfWidth*Group^.WidthScale));
 Point2:=Add(Subtract(Group^.Position,Scale(Direction,HalfDepth*Group^.DepthScale)),Scale(LeftSide,HalfWidth*Group^.WidthScale));
 Result:=Lerp(Point1,Point2,0.5);
end;
end.

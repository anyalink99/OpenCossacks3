unit CoverageAxis;
interface
type
 TVector3=packed record X,Y,Z:Single;end;
 PVector3=^TVector3;
 TVector4=packed record X,Y,Z,W:Single;end;
 TMatrix4=array[0..3]of TVector4;
function AxisRotation(const Axis:TVector3;Angle:Single):TMatrix4;
procedure RotateAxis4(var A:TVector4;const Axis:TVector3;Angle:Single);
procedure RotateAxis3(var A:TVector3;const Axis:TVector3;Angle:Single);
procedure RotateAxis4View(var A:TVector4;const Axis:TVector4;Angle:Single);
procedure NativeSinCos(Angle:Single;var S,C:Single);
function NativeNormalize(const A:TVector3):TVector3;
function NativeTransform4(const A:TVector4;const M:TMatrix4):TVector4;
function NativeTransform3(const A:TVector3;const M:TMatrix4):TVector3;
implementation
procedure NativeSinCos(Angle:Single;var S,C:Single);begin end;
function NativeNormalize(const A:TVector3):TVector3;begin end;
function NativeTransform4(const A:TVector4;const M:TMatrix4):TVector4;begin end;
function NativeTransform3(const A:TVector3;const M:TMatrix4):TVector3;begin end;
function AxisRotation(const Axis:TVector3;Angle:Single):TMatrix4;
var C,S,OneMinusC:Single;N:TVector3;
begin
 NativeSinCos(Angle,S,C);OneMinusC:=1-C;N:=NativeNormalize(Axis);
 Result[0].X:=OneMinusC*N.X*N.X+C;
 Result[0].Y:=OneMinusC*N.X*N.Y-N.Z*S;
 Result[0].Z:=OneMinusC*N.Z*N.X+N.Y*S;
 Result[0].W:=0;
 Result[1].X:=OneMinusC*N.X*N.Y+N.Z*S;
 Result[1].Y:=OneMinusC*N.Y*N.Y+C;
 Result[1].Z:=OneMinusC*N.Y*N.Z-N.X*S;
 Result[1].W:=0;
 Result[2].X:=OneMinusC*N.Z*N.X-N.Y*S;
 Result[2].Y:=OneMinusC*N.Y*N.Z+N.X*S;
 Result[2].Z:=OneMinusC*N.Z*N.Z+C;
 Result[2].W:=0;
 Result[3].X:=0;Result[3].Y:=0;Result[3].Z:=0;Result[3].W:=1;
end;
procedure RotateAxis4(var A:TVector4;const Axis:TVector3;Angle:Single);
var M:TMatrix4;V:TVector4;
begin M:=AxisRotation(Axis,Angle);V:=NativeTransform4(A,M);Move(V,A,SizeOf(A));end;
procedure RotateAxis3(var A:TVector3;const Axis:TVector3;Angle:Single);
var M:TMatrix4;V:TVector3;
begin M:=AxisRotation(Axis,Angle);V:=NativeTransform3(A,M);A:=V;end;
procedure RotateAxis4View(var A:TVector4;const Axis:TVector4;Angle:Single);
var M:TMatrix4;V:TVector4;
begin M:=AxisRotation(PVector3(@Axis)^,Angle);V:=NativeTransform4(A,M);Move(V,A,SizeOf(A));end;
end.

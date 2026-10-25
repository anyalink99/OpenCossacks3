unit CoverageMath;

interface

type
  TVector3=packed record X,Y,Z:Single;end;
  TVector4=packed record X,Y,Z,W:Single;end;
  TMatrix4=array[0..3]of TVector4;

{ Value-only Delphi register ABI. Inputs and outputs are borrowed; no allocation
  or managed fields. Matrix indexing preserves the native 16-byte column stride.
  Distinct-result vector operations require non-overlapping input/output storage. }
function Hypot2(X,Y:Single):Extended;
function Length3(const A:TVector3):Extended;
function Lerp3(const A,B:TVector3;T:Single):TVector3;
function LerpMatrix(const A,B:TMatrix4;T:Single):TMatrix4;
function EqualMatrix(const A,B:TMatrix4):Boolean;
procedure RotateYInPlace(var A:TVector3;Angle:Single);
function RotateX3(const A:TVector3;Angle:Single):TVector3;
function RotateY3(const A:TVector3;Angle:Single):TVector3;
function RotateY4View(const A:TVector4;Angle:Single):TVector4;
function RotateZ3(const A:TVector3;Angle:Single):TVector3;
procedure AddScaledDirection(var A:TVector3;const B:TVector3;const M:TMatrix4;Scale:Single);
procedure AddScaledPoint(var A:TVector3;const B:TVector3;const M:TMatrix4;Scale:Single);
function Cosine3(const A,B:TVector3):Extended;
function Cross3(const A,B:TVector3):TVector3;
function Cross4View(const A,B:TVector4):TVector3;
function Weighted3(const A,B:TVector3;FA,FB:Single):TVector3;
procedure NativeSinCos(Angle:Single;var S,C:Single);

implementation

{ Compiler-only ABI boundary. The build binds this to native 004A6634 and
  never installs this body. Its independent implementation is outside this layer. }
procedure NativeSinCos(Angle:Single;var S,C:Single);begin end;

function Hypot2(X,Y:Single):Extended;
begin Result:=Sqrt(X*X+Y*Y);end;
function Length3(const A:TVector3):Extended;
begin Result:=Sqrt(A.X*A.X+A.Y*A.Y+A.Z*A.Z);end;
function Lerp3(const A,B:TVector3;T:Single):TVector3;
begin
 Result.X:=(B.X-A.X)*T+A.X;
 Result.Y:=(B.Y-A.Y)*T+A.Y;
 Result.Z:=(B.Z-A.Z)*T+A.Z;
end;
function LerpMatrix(const A,B:TMatrix4;T:Single):TMatrix4;
begin
 Result[0].X:=(B[0].X-A[0].X)*T+A[0].X;
 Result[1].X:=(B[1].X-A[1].X)*T+A[1].X;
 Result[2].X:=(B[2].X-A[2].X)*T+A[2].X;
 Result[3].X:=(B[3].X-A[3].X)*T+A[3].X;
 Result[0].Y:=(B[0].Y-A[0].Y)*T+A[0].Y;
 Result[1].Y:=(B[1].Y-A[1].Y)*T+A[1].Y;
 Result[2].Y:=(B[2].Y-A[2].Y)*T+A[2].Y;
 Result[3].Y:=(B[3].Y-A[3].Y)*T+A[3].Y;
 Result[0].Z:=(B[0].Z-A[0].Z)*T+A[0].Z;
 Result[1].Z:=(B[1].Z-A[1].Z)*T+A[1].Z;
 Result[2].Z:=(B[2].Z-A[2].Z)*T+A[2].Z;
 Result[3].Z:=(B[3].Z-A[3].Z)*T+A[3].Z;
 Result[0].W:=(B[0].W-A[0].W)*T+A[0].W;
 Result[1].W:=(B[1].W-A[1].W)*T+A[1].W;
 Result[2].W:=(B[2].W-A[2].W)*T+A[2].W;
 Result[3].W:=(B[3].W-A[3].W)*T+A[3].W;
end;
function EqualMatrix(const A,B:TMatrix4):Boolean;
begin
 Result:=(A[0].X=B[0].X)and(A[1].X=B[1].X)and(A[2].X=B[2].X)and(A[3].X=B[3].X)
     and(A[0].Y=B[0].Y)and(A[1].Y=B[1].Y)and(A[2].Y=B[2].Y)and(A[3].Y=B[3].Y)
     and(A[0].Z=B[0].Z)and(A[1].Z=B[1].Z)and(A[2].Z=B[2].Z)and(A[3].Z=B[3].Z)
     and(A[0].W=B[0].W)and(A[1].W=B[1].W)and(A[2].W=B[2].W)and(A[3].W=B[3].W);
end;
procedure RotateYInPlace(var A:TVector3;Angle:Single);
var C,S,X:Single;
begin
 NativeSinCos(Angle,S,C);X:=A.X;
 A.X:=C*X+S*A.Z;
 A.Z:=C*A.Z-S*X;
end;
function RotateX3(const A:TVector3;Angle:Single):TVector3;
var C,S:Single;
begin
 NativeSinCos(Angle,S,C);Result.X:=A.X;
 Result.Y:=C*A.Y+S*A.Z;
 Result.Z:=C*A.Z-S*A.Y;
end;
function RotateY3(const A:TVector3;Angle:Single):TVector3;
var C,S:Single;
begin
 NativeSinCos(Angle,S,C);Result.Y:=A.Y;
 Result.X:=C*A.X+S*A.Z;
 Result.Z:=C*A.Z-S*A.X;
end;
function RotateY4View(const A:TVector4;Angle:Single):TVector4;
var C,S:Single;
begin
 NativeSinCos(Angle,S,C);Result.Y:=A.Y;
 Result.X:=C*A.X+S*A.Z;
 Result.Z:=C*A.Z-S*A.X;
end;
function RotateZ3(const A:TVector3;Angle:Single):TVector3;
var C,S:Single;
begin
 NativeSinCos(Angle,S,C);
 Result.X:=C*A.X+S*A.Y;
 Result.Y:=C*A.Y-S*A.X;
 Result.Z:=A.Z;
end;
procedure AddScaledDirection(var A:TVector3;const B:TVector3;const M:TMatrix4;Scale:Single);
begin
 A.X:=A.X+(B.X*M[0].X+B.Y*M[1].X+B.Z*M[2].X)*Scale;
 A.Y:=A.Y+(B.X*M[0].Y+B.Y*M[1].Y+B.Z*M[2].Y)*Scale;
 A.Z:=A.Z+(B.X*M[0].Z+B.Y*M[1].Z+B.Z*M[2].Z)*Scale;
end;
procedure AddScaledPoint(var A:TVector3;const B:TVector3;const M:TMatrix4;Scale:Single);
begin
 A.X:=A.X+(B.X*M[0].X+B.Y*M[1].X+B.Z*M[2].X+M[3].X)*Scale;
 A.Y:=A.Y+(B.X*M[0].Y+B.Y*M[1].Y+B.Z*M[2].Y+M[3].Y)*Scale;
 A.Z:=A.Z+(B.X*M[0].Z+B.Y*M[1].Z+B.Z*M[2].Z+M[3].Z)*Scale;
end;
function Cosine3(const A,B:TVector3):Extended;
begin
 Result:=(A.X*B.X+A.Y*B.Y+A.Z*B.Z)/
  Sqrt((A.X*A.X+A.Y*A.Y+A.Z*A.Z)*(B.X*B.X+B.Y*B.Y+B.Z*B.Z));
end;
function Cross3(const A,B:TVector3):TVector3;
begin
 Result.X:=A.Y*B.Z-A.Z*B.Y;
 Result.Y:=A.Z*B.X-A.X*B.Z;
 Result.Z:=A.X*B.Y-A.Y*B.X;
end;
function Cross4View(const A,B:TVector4):TVector3;
begin
 Result.X:=A.Y*B.Z-A.Z*B.Y;
 Result.Y:=A.Z*B.X-A.X*B.Z;
 Result.Z:=A.X*B.Y-A.Y*B.X;
end;
function Weighted3(const A,B:TVector3;FA,FB:Single):TVector3;
begin
 Result.X:=FA*A.X+FB*B.X;
 Result.Y:=FA*A.Y+FB*B.Y;
 Result.Z:=FA*A.Z+FB*B.Z;
end;
end.

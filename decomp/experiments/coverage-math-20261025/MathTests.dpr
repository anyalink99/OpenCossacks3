program Pilot;
{$APPTYPE CONSOLE}
uses SysUtils,CoverageMath;
type TScalars=array[0..15]of Single;PScalars=^TScalars;
var A,B,R,C:TVector3;A4,B4:TVector4;M,N,P:TMatrix4;
    Guard:record Value:TVector3;Canary:Integer;end;
    I,J,Checks:Integer;Angle:Single;
procedure Check(Value:Boolean;const Text:string);
begin Inc(Checks);if not Value then raise Exception.Create(Text);end;
procedure Near(A,B:Single;const Text:string);
begin Check(Abs(A-B)<0.0001,Text);end;
function Vector(X,Y,Z:Single):TVector3;
begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
procedure Same(const A,B:TVector3;const Text:string);
begin Near(A.X,B.X,Text+' x');Near(A.Y,B.Y,Text+' y');Near(A.Z,B.Z,Text+' z');end;
function Norm(const A:TVector3):Single;
begin Result:=A.X*A.X+A.Y*A.Y+A.Z*A.Z;end;
begin
 try
  Check(SizeOf(TVector3)=12,'vector3 layout');Check(SizeOf(TMatrix4)=64,'matrix layout');
  for I:=0 to 15 do begin PScalars(@M)^[I]:=I-8;PScalars(@N)^[I]:=20-I;end;
  P:=LerpMatrix(M,N,0);Check(EqualMatrix(P,M),'matrix lerp first endpoint');
  P:=LerpMatrix(M,N,1);Check(EqualMatrix(P,N),'matrix lerp second endpoint');
  P:=LerpMatrix(M,N,0.25);
  for I:=0 to 15 do Near(PScalars(@P)^[I],(I-8)*0.75+(20-I)*0.25,'matrix component stride');
  for I:=0 to 15 do begin
   N:=M;PScalars(@N)^[I]:=PScalars(@N)^[I]+1;
   Check(not EqualMatrix(M,N),'each matrix component participates');
  end;
  FillChar(M,SizeOf(M),0);M[0].X:=1;M[1].Y:=1;M[2].Z:=1;M[3].W:=1;
  M[3].X:=10;M[3].Y:=20;M[3].Z:=30;
  A:=Vector(1,2,3);B:=Vector(4,5,6);C:=A;
  AddScaledDirection(C,B,M,2);Same(C,Vector(9,12,15),'direction ignores translation');
  C:=A;AddScaledPoint(C,B,M,2);Same(C,Vector(29,52,75),'point includes translation');
  R:=Lerp3(A,B,0);Same(R,A,'vector lerp first endpoint');
  R:=Lerp3(A,B,1);Same(R,B,'vector lerp second endpoint');
  R:=Lerp3(A,B,2);Same(R,Vector(7,8,9),'vector lerp extrapolates');
  R:=Weighted3(A,B,-1,2);Same(R,Vector(7,8,9),'signed weighted combination');
  for I:=-12 to 12 do begin
   Angle:=I*Pi/12;A:=Vector(2,3,4);
   R:=RotateY3(A,Angle);Near(Norm(R),Norm(A),'Y rotation preserves norm');Near(R.Y,A.Y,'Y axis unchanged');
   C:=RotateY3(R,-Angle);Same(C,A,'Y rotation inverse');
   C:=A;RotateYInPlace(C,Angle);Same(C,R,'in-place matches distinct result');
   A4.X:=A.X;A4.Y:=A.Y;A4.Z:=A.Z;A4.W:=123;
   Guard.Canary:=$12345678;RotateY4View(A4,Guard.Value,Angle);
   Same(Guard.Value,R,'four component input view');Check(Guard.Canary=$12345678,'view writes exactly twelve bytes');
   C:=RotateX3(A,Angle);Near(Norm(C),Norm(A),'X rotation preserves norm');Near(C.X,A.X,'X axis unchanged');
   C:=RotateZ3(A,Angle);Near(Norm(C),Norm(A),'Z rotation preserves norm');Near(C.Z,A.Z,'Z axis unchanged');
   B:=Vector(I,1,2);R:=Cross3(A,B);
   Near(R.X*A.X+R.Y*A.Y+R.Z*A.Z,0,'cross orthogonal to first');
   Near(R.X*B.X+R.Y*B.Y+R.Z*B.Z,0,'cross orthogonal to second');
   B4.X:=B.X;B4.Y:=B.Y;B4.Z:=B.Z;B4.W:=-789;
   C:=Cross4View(A4,B4);Same(C,R,'cross ignores fourth component');
   C:=Cross3(B,A);Same(C,Vector(-R.X,-R.Y,-R.Z),'cross antisymmetry');
  end;
  A:=Vector(2,3,4);R:=RotateX3(A,Pi/2);Same(R,Vector(2,4,-3),'X quarter turn');
  R:=RotateY3(A,Pi/2);Same(R,Vector(4,3,-2),'Y quarter turn');
  R:=RotateZ3(A,Pi/2);Same(R,Vector(3,-2,4),'Z quarter turn');
  Writeln('{"status":"passed","checks":',Checks,'}');
 except on E:Exception do begin Writeln(E.Message);Halt(1);end;end;
end.

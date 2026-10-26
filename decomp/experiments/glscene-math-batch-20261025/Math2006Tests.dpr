program Math2006Tests;
{$APPTYPE CONSOLE}
uses SysUtils,Math,VectorTypes,VectorGeometry;
var Checks,N,I,J,K,X,Y:Integer;V,Normal,R:TAffineVector;Axis:TVector;M:TMatrix;Angle,E:Extended;
function F32(Value:Extended):Single;begin Result:=Value;end;
procedure Check(OK:Boolean;const Name:string);
begin Inc(Checks);if not OK then begin Writeln('FAIL ',Name,' case ',N);Halt(1);end;end;
procedure Near(Value,Expected:Extended;const Name:string);
begin Check(Abs(Value-Expected)<0.0002*(1+Abs(Expected)),Name);end;
begin
 Checks:=0;N:=0;
 for N:=0 to 99 do begin
  V[0]:=N-50;V[1]:=N*0.25;V[2]:=-N*0.5;Normal[0]:=0;Normal[1]:=1;Normal[2]:=0;
  R:=VectorGeometry.VectorReflect(V,Normal);Near(R[0],V[0],'reflect x');Near(R[1],-V[1],'reflect y');Near(R[2],V[2],'reflect z');
  Near(Sqr(R[0])+Sqr(R[1])+Sqr(R[2]),Sqr(V[0])+Sqr(V[1])+Sqr(V[2]),'reflection preserves norm');
  Axis[0]:=0;Axis[1]:=2;Axis[2]:=0;Axis[3]:=N;Angle:=(N-50)/30;M:=VectorGeometry.CreateRotationMatrix(Axis,Angle);
  for I:=0 to 2 do for J:=0 to 2 do begin E:=0;for K:=0 to 2 do E:=E+M[I,K]*M[J,K];if I=J then Near(E,1,'rotation norm')else Near(E,0,'rotation orthogonality');end;
  for I:=0 to 2 do begin Near(M[3,I],0,'no translation');Near(M[I,3],0,'homogeneous column');end;Near(M[3,3],1,'homogeneous unit');
 end;
 for X:=-8 to 8 do for Y:=-8 to 8 do if(X<>0)or(Y<>0)then begin
  E:=VectorGeometry.FastArcTan2(F32(Y),F32(X));Angle:=Math.ArcTan2(Y,X);Check(Abs(E-Angle)<0.08,'fast atan accuracy');
 end;
 Writeln('{"status":"passed","checks":',Checks,',"runtime_tested":false}');
end.

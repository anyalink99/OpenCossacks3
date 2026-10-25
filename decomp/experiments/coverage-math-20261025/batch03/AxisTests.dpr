program Pilot;
{$APPTYPE CONSOLE}
uses SysUtils,CoverageAxis;
type TScalars=array[0..15]of Single;PScalars=^TScalars;
var Axis,Scaled,A,B:TVector3;M,N:TMatrix4;Angle:Single;I,J,K,Checks:Integer;Dot:Single;
procedure Check(Value:Boolean;const Text:string);
begin Inc(Checks);if not Value then raise Exception.Create(Text);end;
procedure Near(A,B:Single;const Text:string);
begin Check(Abs(A-B)<0.0001,Text);end;
function Norm(const A:TVector3):Single;
begin Result:=A.X*A.X+A.Y*A.Y+A.Z*A.Z;end;
begin
 try
  Check(SizeOf(TMatrix4)=64,'matrix layout');
  for K:=1 to 3 do begin
   Axis.X:=K;Axis.Y:=2-K;Axis.Z:=1;Scaled.X:=Axis.X*3;Scaled.Y:=Axis.Y*3;Scaled.Z:=Axis.Z*3;
   M:=AxisRotation(Axis,0);
   for I:=0 to 15 do if I mod 5=0 then Near(PScalars(@M)^[I],1,'zero angle diagonal') else Near(PScalars(@M)^[I],0,'zero angle offdiagonal');
   for I:=-12 to 12 do begin
    Angle:=I*Pi/12;M:=AxisRotation(Axis,Angle);N:=AxisRotation(Scaled,Angle);
    for J:=0 to 15 do Near(PScalars(@M)^[J],PScalars(@N)^[J],'axis magnitude invariant');
    Near(M[0].W,0,'homogeneous first');Near(M[1].W,0,'homogeneous second');Near(M[2].W,0,'homogeneous third');
    Near(M[3].X,0,'translation x');Near(M[3].Y,0,'translation y');Near(M[3].Z,0,'translation z');Near(M[3].W,1,'homogeneous identity');
    for J:=0 to 2 do begin
     Dot:=M[J].X*M[J].X+M[J].Y*M[J].Y+M[J].Z*M[J].Z;Near(Dot,1,'unit matrix column');
    end;
    Dot:=M[0].X*M[1].X+M[0].Y*M[1].Y+M[0].Z*M[1].Z;Near(Dot,0,'orthogonal first second');
    Dot:=M[0].X*M[2].X+M[0].Y*M[2].Y+M[0].Z*M[2].Z;Near(Dot,0,'orthogonal first third');
    Dot:=M[1].X*M[2].X+M[1].Y*M[2].Y+M[1].Z*M[2].Z;Near(Dot,0,'orthogonal second third');
    A.X:=2;A.Y:=3;A.Z:=4;B:=A;RotateAxis3(B,Axis,Angle);Near(Norm(B),Norm(A),'rotation norm');
    RotateAxis3(B,Axis,-Angle);Near(B.X,A.X,'inverse x');Near(B.Y,A.Y,'inverse y');Near(B.Z,A.Z,'inverse z');
   end;
  end;
  Axis.X:=0;Axis.Y:=2;Axis.Z:=0;A.X:=2;A.Y:=3;A.Z:=4;
  RotateAxis3(A,Axis,Pi/2);Near(A.X,-4,'Y axis quarter x');Near(A.Y,3,'Y axis quarter y');Near(A.Z,2,'Y axis quarter z');
  Writeln('{"status":"passed","checks":',Checks,'}');
 except on E:Exception do begin Writeln(E.Message);Halt(1);end;end;
end.

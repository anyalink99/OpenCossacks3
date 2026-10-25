program Pilot;
{$APPTYPE CONSOLE}
uses SysUtils,CoverageGeometry;
type TScalars=array[0..15]of Single;PScalars=^TScalars;
var M:TMatrix4;D:TDoubleMatrix4;A,B:TVector3;V,W:TVector4;
    Xs,Ys,RXs,RYs:array[0..3]of Single;
    I,J,Checks:Integer;X,Y:Single;Expected:Boolean;
procedure Check(Value:Boolean;const Text:string);
begin Inc(Checks);if not Value then raise Exception.Create(Text);end;
procedure Near(A,B:Single;const Text:string);
begin Check(Abs(A-B)<0.0001,Text);end;
begin
 try
  Check(SizeOf(TDoubleMatrix4)=128,'double matrix layout');
  for I:=0 to 15 do PScalars(@M)^[I]:=(I-8)*0.25;
  MatrixToDouble(D,M);
  for I:=0 to 15 do Check(D[I]=PScalars(@M)^[I],'all sixteen matrix conversions');
  FillChar(M,SizeOf(M),0);M[0].X:=2;M[0].Y:=3;M[1].Y:=4;M[1].Z:=5;M[2].Z:=6;M[2].X:=7;
  M[3].X:=10;M[3].Y:=20;M[3].Z:=30;A.X:=1;A.Y:=2;A.Z:=3;
  TransformDirection(B,A,M);Near(B.X,23,'direction x');Near(B.Y,11,'direction y');Near(B.Z,28,'direction z');
  TransformPoint(B,A,M);Near(B.X,33,'point x');Near(B.Y,31,'point y');Near(B.Z,58,'point z');
  V.X:=-1;V.Y:=5;V.Z:=2;V.W:=-8;W.X:=3;W.Y:=4;W.Z:=2;W.W:=-2;
  MaxVector4(V,W);Near(V.X,3,'max x');Near(V.Y,5,'max y');Near(V.Z,2,'max z');Near(V.W,-2,'max w');
  for I:=-20 to 20 do begin
   X:=I*0.25;Expected:=(X>=-2)and(X<=3);
   Check(Between(X,-2,3)=Expected,'ordered bounds');Check(Between(X,3,-2)=Expected,'reversed bounds');
   Check(Between(X,1,1)=(X=1),'equal bounds');
  end;
  Xs[0]:=0;Xs[1]:=10;Xs[2]:=10;Xs[3]:=0;
  Ys[0]:=0;Ys[1]:=0;Ys[2]:=10;Ys[3]:=10;
  for I:=0 to 3 do begin RXs[I]:=Xs[3-I];RYs[I]:=Ys[3-I];end;
  for I:=-2 to 12 do for J:=-2 to 12 do begin
   X:=I+0.25;Y:=J+0.25;Expected:=(X>0)and(X<10)and(Y>0)and(Y<10);
   Check(PointInPolygon(Xs,Ys,X,Y)=Expected,'polygon grid');
   Check(PointInPolygon(RXs,RYs,X,Y)=Expected,'reversed polygon winding');
  end;
  Check(not PointInPolygon([],[],0,0),'empty arrays');
  Check(not PointInPolygon([0,1],[0],0,0),'mismatched open array bounds');
  Check(not PointInPolygon([1,1,1],[2,2,2],1,2),'degenerate polygon without division');
  Check(PointInPolygon(Xs,Ys,0,5),'left boundary follows native crossing rule');
  Check(not PointInPolygon(Xs,Ys,10,5),'right boundary follows native crossing rule');
  Check(PointInPolygon(Xs,Ys,5,0),'lower boundary follows native crossing rule');
  Check(not PointInPolygon(Xs,Ys,5,10),'upper boundary follows native crossing rule');
  Writeln('{"status":"passed","checks":',Checks,'}');
 except on E:Exception do begin Writeln(E.Message);Halt(1);end;end;
end.

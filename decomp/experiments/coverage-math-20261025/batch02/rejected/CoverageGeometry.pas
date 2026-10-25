unit CoverageGeometry;
interface
type
 TVector3=packed record X,Y,Z:Single;end;
 TVector4=packed record X,Y,Z,W:Single;end;
 TMatrix4=array[0..3]of TVector4;
 TDoubleMatrix4=array[0..15]of Double;
procedure MatrixToDouble(var Dest:TDoubleMatrix4;const A:TMatrix4);
procedure TransformDirection(var Dest:TVector3;const A:TVector3;const M:TMatrix4);
procedure TransformPoint(var Dest:TVector3;const A:TVector3;const M:TMatrix4);
function Lerp4(const A,B:TVector4;const T:Single):TVector4;
procedure MaxVector4(var Dest:TVector4;const A:TVector4);
function Between(Value,First,Last:Single):Boolean;
function PointInPolygon(const Xs,Ys:array of Single;X,Y:Single):Boolean;
implementation
procedure MatrixToDouble(var Dest:TDoubleMatrix4;const A:TMatrix4);
begin
 Dest[0]:=A[0].X;Dest[1]:=A[0].Y;Dest[2]:=A[0].Z;Dest[3]:=A[0].W;
 Dest[4]:=A[1].X;Dest[5]:=A[1].Y;Dest[6]:=A[1].Z;Dest[7]:=A[1].W;
 Dest[8]:=A[2].X;Dest[9]:=A[2].Y;Dest[10]:=A[2].Z;Dest[11]:=A[2].W;
 Dest[12]:=A[3].X;Dest[13]:=A[3].Y;Dest[14]:=A[3].Z;Dest[15]:=A[3].W;
end;
procedure TransformDirection(var Dest:TVector3;const A:TVector3;const M:TMatrix4);
begin
 Dest.X:=A.X*M[0].X+A.Y*M[1].X+A.Z*M[2].X;
 Dest.Y:=A.X*M[0].Y+A.Y*M[1].Y+A.Z*M[2].Y;
 Dest.Z:=A.X*M[0].Z+A.Y*M[1].Z+A.Z*M[2].Z;
end;
procedure TransformPoint(var Dest:TVector3;const A:TVector3;const M:TMatrix4);
begin
 Dest.X:=A.X*M[0].X+A.Y*M[1].X+A.Z*M[2].X+M[3].X;
 Dest.Y:=A.X*M[0].Y+A.Y*M[1].Y+A.Z*M[2].Y+M[3].Y;
 Dest.Z:=A.X*M[0].Z+A.Y*M[1].Z+A.Z*M[2].Z+M[3].Z;
end;
function Lerp4(const A,B:TVector4;const T:Single):TVector4;
begin
 Result.X:=(B.X-A.X)*T+A.X;Result.Y:=(B.Y-A.Y)*T+A.Y;
 Result.Z:=(B.Z-A.Z)*T+A.Z;Result.W:=(B.W-A.W)*T+A.W;
end;
procedure MaxVector4(var Dest:TVector4;const A:TVector4);
begin
 if A.X>Dest.X then Dest.X:=A.X;if A.Y>Dest.Y then Dest.Y:=A.Y;
 if A.Z>Dest.Z then Dest.Z:=A.Z;if A.W>Dest.W then Dest.W:=A.W;
end;
function Between(Value,First,Last:Single):Boolean;
begin
 if First<Last then Result:=(First<=Value)and(Value<=Last)
 else Result:=(Last<=Value)and(Value<=First);
end;
function PointInPolygon(const Xs,Ys:array of Single;X,Y:Single):Boolean;
var I,J:Integer;
begin
 Result:=False;
 if High(Xs)=High(Ys) then begin
  J:=High(Xs);
  for I:=0 to High(Xs) do begin
   if ((Ys[I]<=Y)and(Y<Ys[J]))or((Ys[J]<=Y)and(Y<Ys[I])) then
    if X<(Xs[J]-Xs[I])*(Y-Ys[I])/(Ys[J]-Ys[I])+Xs[I] then Result:=not Result;
   J:=I;
  end;
 end;
end;
end.

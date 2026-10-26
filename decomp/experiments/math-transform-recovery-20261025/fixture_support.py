"""Owned CPU fixture implementations; none are installed as native helpers."""
HELPERS={
'NativeMatrixDeterminant':'''function NativeMatrixDeterminant(const M:TMatrix):Single;
var P:array[0..3]of Integer;A,B,C,D,I,J,Inv:Integer;V,Total:Extended;
begin Total:=0;
 for A:=0 to 3 do for B:=0 to 3 do if B<>A then
 for C:=0 to 3 do if(C<>A)and(C<>B)then for D:=0 to 3 do if(D<>A)and(D<>B)and(D<>C)then begin
  P[0]:=A;P[1]:=B;P[2]:=C;P[3]:=D;Inv:=0;
  for I:=0 to 2 do for J:=I+1 to 3 do if P[I]>P[J]then Inc(Inv);
  V:=1;for I:=0 to 3 do V:=V*M[I,P[I]];
  if Odd(Inv)then Total:=Total-V else Total:=Total+V;
 end;Result:=Total;end;''',
'NativeInvertMatrix':'''procedure NativeInvertMatrix(var M:TMatrix);
var A:array[0..3,0..7]of Extended;I,J,K,P:Integer;F,T:Extended;
begin
 for I:=0 to 3 do for J:=0 to 7 do if J<4 then A[I,J]:=M[J,I]else if J-4=I then A[I,J]:=1 else A[I,J]:=0;
 for I:=0 to 3 do begin P:=I;for K:=I+1 to 3 do if Abs(A[K,I])>Abs(A[P,I])then P:=K;
  if A[P,I]=0 then Exit;
  for J:=0 to 7 do begin T:=A[I,J];A[I,J]:=A[P,J];A[P,J]:=T;end;
  F:=A[I,I];for J:=0 to 7 do A[I,J]:=A[I,J]/F;
  for K:=0 to 3 do if K<>I then begin F:=A[K,I];for J:=0 to 7 do A[K,J]:=A[K,J]-F*A[I,J];end;
 end;
 for I:=0 to 3 do for J:=0 to 3 do M[J,I]:=A[I,J+4];
end;''',
'NativeTransposeMatrix':'''procedure NativeTransposeMatrix(var M:TMatrix);
var I,J:Integer;T:Single;begin for I:=0 to 2 do for J:=I+1 to 3 do begin T:=M[I,J];M[I,J]:=M[J,I];M[J,I]:=T;end;end;''',
'NativeVectorTransform':'''function NativeVectorTransform(const V:TVector;const M:TMatrix):TVector;
var I,J:Integer;S:Extended;begin for I:=0 to 3 do begin S:=0;for J:=0 to 3 do S:=S+V[J]*M[J,I];Result[I]:=S;end;end;''',
'NativeSetVector':'''procedure NativeSetVector(var V:TAffineVector;const Src:TVector);begin V[0]:=Src[0];V[1]:=Src[1];V[2]:=Src[2];end;''',
'NativeVectorNorm':'''function NativeVectorNorm(const V:TAffineVector):Single;begin Result:=V[0]*V[0]+V[1]*V[1]+V[2]*V[2];end;''',
'NativeRSqrt':'''function NativeRSqrt(V:Single):Single;begin Result:=1/Sqrt(V);end;''',
'NativeVectorScale':'''function NativeVectorScale(const V:TAffineVector;Factor:Single):TAffineVector;var I:Integer;begin for I:=0 to 2 do Result[I]:=V[I]*Factor;end;''',
'NativeVectorDotProduct':'''function NativeVectorDotProduct(const A,B:TAffineVector):Single;begin Result:=A[0]*B[0]+A[1]*B[1]+A[2]*B[2];end;''',
'NativeCombineVector':'''procedure NativeCombineVector(var V:TAffineVector;const Other:TAffineVector;var Factor:Single);var I:Integer;begin for I:=0 to 2 do V[I]:=V[I]+Other[I]*Factor;end;''',
'NativeVectorCrossProduct':'''function NativeVectorCrossProduct(const A,B:TAffineVector):TAffineVector;begin Result[0]:=A[1]*B[2]-A[2]*B[1];Result[1]:=A[2]*B[0]-A[0]*B[2];Result[2]:=A[0]*B[1]-A[1]*B[0];end;''',
'NativeNegateVector':'''procedure NativeNegateVector(var V:TAffineVector);var I:Integer;begin for I:=0 to 2 do V[I]:=-V[I];end;''',
'NativeArcSin':'''function NativeArcSin(const X:Extended):Extended;begin Result:=Math.ArcSin(X);end;''',
'NativeArcTan2':'''function NativeArcTan2(const Y,X:Single):Single;begin Result:=Math.ArcTan2(Y,X);end;''',
'NativeArcCos':'''function NativeArcCos(const X:Extended):Extended;begin Result:=Math.ArcCos(X);end;''',
'NativeNormalizeQuaternion':'''procedure NativeNormalizeQuaternion(var Q:TQuaternion);var L:Extended;I:Integer;begin L:=Sqrt(Sqr(Q.ImagPart[0])+Sqr(Q.ImagPart[1])+Sqr(Q.ImagPart[2])+Sqr(Q.RealPart));for I:=0 to 2 do Q.ImagPart[I]:=Q.ImagPart[I]/L;Q.RealPart:=Q.RealPart/L;end;''',
'NativeNormalizePlane':'''procedure NativeNormalizePlane(var P:THmgPlane);var L:Extended;I:Integer;begin L:=Sqrt(Sqr(P[0])+Sqr(P[1])+Sqr(P[2]));for I:=0 to 3 do P[I]:=P[I]/L;end;''',
}

def source_for_fixture(text,provenance):
 text=text.replace('\ninterface\n','\ninterface\nuses Math;\n',1)
 for name,row in provenance['external'].items():
  placeholder=row['prototype']+'begin end;'
  if text.count(placeholder)!=1:raise ValueError('Fixture boundary changed: '+name)
  text=text.replace(placeholder,HELPERS[name],1)
 return text

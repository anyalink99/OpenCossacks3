program TransformTests;
{$APPTYPE CONSOLE}
uses SysUtils,Math,TransformMath;
type TGuardedTran=record Before:Cardinal;Value:TTransformations;After:Cardinal;end;
 TGuardedFrustum=record Before:Cardinal;Value:TFrustum;After:Cardinal;end;
var Checks:Integer;M,Saved:TMatrix;T:TGuardedTran;F:TGuardedFrustum;
 Q0,Q1,Q,R:TQuaternion;I,J,K,N:Integer;A,U,SX,SY,SZ,TX,TY,TZ:Single;
procedure Check(OK:Boolean;const Name:string);
begin Inc(Checks);if not OK then begin Writeln('FAIL: ',Name,' case=',N);Halt(1);end;end;
procedure Near(Value,Expected:Extended;const Name:string);
begin Check(Abs(Value-Expected)<0.0001*(1+Abs(Expected)),Name);end;
procedure Identity;
var I,J:Integer;begin for I:=0 to 3 do for J:=0 to 3 do if I=J then M[I,J]:=1 else M[I,J]:=0;end;
procedure Plane(const P:THmgPlane;X,Y,Z,D:Extended);
begin Near(P[0],X,'plane x');Near(P[1],Y,'plane y');Near(P[2],Z,'plane z');Near(P[3],D,'plane distance');end;
begin
 Checks:=0;N:=0;
 Check(SizeOf(TAffineVector)=12,'vector3 width');Check(SizeOf(TVector)=16,'vector4 width');
 Check(SizeOf(TMatrix)=64,'matrix width');Check(SizeOf(TTransformations)=64,'decomposition width');
 Check(SizeOf(TQuaternion)=16,'quaternion width');Check(SizeOf(TFrustum)=96,'frustum width');
 for N:=0 to 99 do begin
  Identity;SX:=0.5+(N mod 7)*0.25;SY:=0.75+(N mod 5)*0.5;SZ:=1+(N mod 3)*0.75;
  TX:=N-50;TY:=N*0.25;TZ:=-N*0.5;
  M[0,0]:=SX;M[1,1]:=SY;M[2,2]:=SZ;M[3,0]:=TX;M[3,1]:=TY;M[3,2]:=TZ;Saved:=M;
  T.Before:=$12345678;T.After:=$89abcdef;
  Check(MatrixDecompose(M,T.Value),'affine decomposition accepted');
  Check(CompareMem(@M,@Saved,64),'decomposition input unchanged');
  Check((T.Before=$12345678)and(T.After=$89abcdef),'decomposition output canaries');
  { Historical VectorScale return is discarded; preserve squared norms. }
  Near(T.Value[ttScaleX],SX*SX,'historical x scale');Near(T.Value[ttScaleY],SY*SY,'historical y scale');Near(T.Value[ttScaleZ],SZ*SZ,'historical z scale');
  Near(T.Value[ttTranslateX],TX,'translate x');Near(T.Value[ttTranslateY],TY,'translate y');Near(T.Value[ttTranslateZ],TZ,'translate z');
  for I:=Ord(ttShearXY)to Ord(ttRotateZ)do Near(T.Value[TTransType(I)],0,'diagonal shear/rotation');
  for I:=Ord(ttPerspectiveX)to Ord(ttPerspectiveW)do Near(T.Value[TTransType(I)],0,'affine perspective');
  for I:=0 to 15 do T.Value[TTransType(I)]:=100+I;
  M[3,3]:=0;Check(not MatrixDecompose(M,T.Value),'zero homogeneous component rejected');
  for I:=0 to 15 do Near(T.Value[TTransType(I)],100+I,'early refusal preserves output');
  Identity;M[0,0]:=0;Check(not MatrixDecompose(M,T.Value),'singular affine rejected');
  for I:=0 to 15 do Near(T.Value[TTransType(I)],100+I,'singular refusal preserves output');
  Identity;M[0,0]:=SX;M[1,1]:=SY;M[2,2]:=SZ;M[3,0]:=TX;M[3,1]:=TY;M[3,2]:=TZ;Saved:=M;
  F.Before:=$12345678;F.After:=$89abcdef;F.Value:=ExtractFrustumFromModelViewProjection(M);
  Check(CompareMem(@M,@Saved,64),'frustum input unchanged');Check((F.Before=$12345678)and(F.After=$89abcdef),'frustum output canaries');
  Plane(F.Value.pLeft,1,0,0,(1+TX)/SX);Plane(F.Value.pRight,-1,0,0,(1-TX)/SX);
  Plane(F.Value.pTop,0,-1,0,(1-TY)/SY);Plane(F.Value.pBottom,0,1,0,(1+TY)/SY);
  Plane(F.Value.pNear,0,0,1,(1+TZ)/SZ);Plane(F.Value.pFar,0,0,-1,(1-TZ)/SZ);
 end;
 FillChar(Q0,SizeOf(Q0),0);Q0.RealPart:=1;
 for N:=0 to 40 do begin
  A:=(N-20)*Pi/50;Q1:=Q0;Q1.ImagPart[2]:=Sin(A);Q1.RealPart:=Cos(A);
  for K:=-2 to 12 do begin
   U:=K/10;Q:=QuaternionSlerp(Q0,Q1,U);
   Near(Q.ImagPart[0],0,'slerp x');Near(Q.ImagPart[1],0,'slerp y');
   Near(Q.ImagPart[2],Sin(A*U),'slerp angle');Near(Q.RealPart,Cos(A*U),'slerp scalar');
   Near(Sqr(Q.ImagPart[2])+Sqr(Q.RealPart),1,'slerp unit norm');
  end;
  Q:=QuaternionSlerp(Q1,Q1,0.37);for I:=0 to 2 do Near(Q.ImagPart[I],Q1.ImagPart[I],'equal quaternion');Near(Q.RealPart,Q1.RealPart,'equal scalar');
  R:=Q1;for I:=0 to 2 do R.ImagPart[I]:=-R.ImagPart[I];R.RealPart:=-R.RealPart;
  Q:=QuaternionSlerp(Q1,R,0.61);for I:=0 to 2 do Near(Q.ImagPart[I],Q1.ImagPart[I],'antipodal shortest path');Near(Q.RealPart,Q1.RealPart,'antipodal scalar');
 end;
 Writeln('{"status":"passed","checks":',Checks,',"runtime_tested":false}');
end.

program VectorChecks;
{$APPTYPE CONSOLE}{$C-}{$R-}
uses SysUtils,Classes,C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',C3VectorValues,C3VectorLists;
const EditedSerie=False;
type TIntValues=array of Integer;
var Checks:Integer=0;
procedure Check(OK:Boolean);
begin Inc(Checks);if not OK then begin Writeln('failed ',Checks);Halt(1);end;end;
procedure Integers;
var L,S:TRecoveredIntegerList;A:TIntValues;I,J,K,N,V,Step,Old:Integer;
 procedure Compare;
 var X:Integer;
 begin Check(L.Count=Length(A));for X:=0 to Length(A)-1 do Check(L.FList[X]=A[X]);end;
begin
 L:=TRecoveredIntegerList.Create;S:=TRecoveredIntegerList.Create;
 try
  Check(L.InstanceSize=40);Check(Integer(@L.FCount)-Integer(L)=8);
  Check(Integer(@L.FBufferItem)-Integer(L)=20);Check(Integer(@L.FOptions)-Integer(L)=24);
  Check(Integer(@L.FBaseList)-Integer(L)=28);Check(Integer(@L.FItemSize)-Integer(L)=32);
  Check(Integer(@L.FList)-Integer(L)=36);Check(L.FItemSize=4);
  Check(L.IndexOf(42)=-1);Check(L.Pop=0);L.Reverse;Compare;
  for I:=0 to 179 do begin
   case I mod 7 of
    0:begin V:=(I*17)mod 41-20;N:=Length(A);Check(L.Add(V)=N);SetLength(A,N+1);A[N]:=V;end;
    1:begin N:=Length(A);Step:=I mod 5-2;L.AddSerie(I,Step,3);SetLength(A,N+3);
       for J:=0 to 2 do if EditedSerie then A[N+J]:=I-J*Step else A[N+J]:=I+J*Step;end;
    2:begin L.Reverse;for J:=0 to Length(A)div 2-1 do begin K:=Length(A)-1-J;V:=A[J];A[J]:=A[K];A[K]:=V;end;end;
    3:if Length(A)>0 then begin K:=Length(A)div 2;V:=A[K];L.Remove(V);J:=0;while A[J]<>V do Inc(J);
       for K:=J to Length(A)-2 do A[K]:=A[K+1];SetLength(A,Length(A)-1);end;
    4:begin N:=Length(A);L.Count:=N+2;SetLength(A,N+2);Check(A[N]=0);Check(L.FList[N]=0);end;
    5:if Length(A)>0 then begin N:=Length(A)-1;Check(L.Pop=A[N]);SetLength(A,N);end;
    6:if Length(A)>0 then begin J:=Length(A)div 3;L.Delete(J);for K:=J to Length(A)-2 do A[K]:=A[K+1];SetLength(A,Length(A)-1);end;
   end;
   Compare;
   for J:=0 to Length(A)-1 do begin K:=0;while A[K]<>A[J] do Inc(K);Check(L.IndexOf(A[J])=K);end;
  end;
  N:=L.Count;L.AddSerie(1,9,0);L.AddSerie(1,9,-3);Check(L.Count=N);
  L.Push(19);Check(L.Pop=19);Compare;
  L.Clear;SetLength(A,0);Check(L.Capacity=0);Check(L.Pop=0);
  L.Capacity:=8;for I:=0 to 7 do L.FList[I]:=100+I;
  L.SetSetCountResetsMemory(False);Check(not(bloSetCountResetsMemory in L.FOptions));
  L.Count:=4;for I:=0 to 3 do Check(L.FList[I]=100+I);
  L.SetSetCountResetsMemory(True);Check(bloSetCountResetsMemory in L.FOptions);
  L.Count:=8;for I:=4 to 7 do Check(L.FList[I]=0);
  S.Add(42);S.Add(43);S.FGrowthDelta:=7;L.Assign(S);
  Check(L.Count=2);Check(L.Capacity=2);Check(L.FGrowthDelta=7);
  L.AdjustCapacityToAtLeast(1);Check(L.Capacity=2);
  L.AdjustCapacityToAtLeast(20);Check(L.Capacity=20);
 finally L.Free;S.Free;end;
end;
procedure Vectors;
var A:TRecoveredAffineVectorList;H:TRecoveredVectorList;T:TRecoveredTexPointList;
 F:TRecoveredSingleList;V,W:TAffineVector;Q,R:TVector;P:TTexPoint;I,J:Integer;
begin
 A:=TRecoveredAffineVectorList.Create;H:=TRecoveredVectorList.Create;
 T:=TRecoveredTexPointList.Create;F:=TRecoveredSingleList.Create;
 try
  Check(A.FItemSize=12);Check(H.FItemSize=16);Check(T.FItemSize=8);Check(F.FItemSize=4);
  V:=A.Pop;for J:=0 to 2 do Check(V[J]=0);Q:=H.Pop;for J:=0 to 3 do Check(Q[J]=0);
  for I:=0 to 31 do begin
   for J:=0 to 2 do V[J]:=I*4+J+0.25;
   Check(A.Add(V)=I);W:=A.Get(I);for J:=0 to 2 do Check(W[J]=V[J]);
   for J:=0 to 3 do Q[J]:=I*5+J+0.5;
   Check(H.Add(Q)=I);R:=H.Get(I);for J:=0 to 3 do Check(R[J]=Q[J]);
   Check(F.Add(I+0.75)=I);Check(F.Get(I)=I+0.75);
  end;
  V[0]:=-10;V[1]:=-20;V[2]:=-30;A.Insert(0,V);
  W:=A.Get(0);for J:=0 to 2 do Check(W[J]=V[J]);
  A.Put(16,V);W:=A.Get(16);for J:=0 to 2 do Check(W[J]=V[J]);
  A.Push(V);W:=A.Pop;for J:=0 to 2 do Check(W[J]=V[J]);
  for J:=0 to 3 do Q[J]:=-J-0.125;
  H.Put(13,Q);R:=H.Get(13);for J:=0 to 3 do Check(R[J]=Q[J]);
  H.Push(Q);R:=H.Pop;for J:=0 to 3 do Check(R[J]=Q[J]);
  A.Reverse;Check(A.Count=33);W:=A.Get(32);for J:=0 to 2 do Check(W[J]=V[J]);
  T.Count:=5;for I:=0 to 4 do begin T.FList[I].S:=I+0.25;T.FList[I].T:=-I-0.75;end;
  for I:=0 to 4 do begin P:=T.Get(I);Check(P.S=I+0.25);Check(P.T=-I-0.75);end;
  A.Clear;H.Clear;V:=A.Pop;Q:=H.Pop;
  for J:=0 to 2 do Check(V[J]=0);for J:=0 to 3 do Check(Q[J]=0);
 finally A.Free;H.Free;T.Free;F.Free;end;
end;
begin Integers;Vectors;Writeln('checks ',Checks);end.

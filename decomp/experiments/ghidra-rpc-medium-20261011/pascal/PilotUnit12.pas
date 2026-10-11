unit PilotUnit12;
interface
type
 PData = ^TData;
 TData = packed record case Integer of
  0: (I: array[0..4095] of Integer);
  1: (U: array[0..4095] of Cardinal);
  2: (B: array[0..16383] of Byte);
  3: (W: array[0..8191] of Word);
  4: (P: array[0..4095] of PData);
  5: (Q: array[0..2047] of Int64);
  6: (S: array[0..4095] of Single);
  7: (D: array[0..2047] of Double);
 end;
 TPoint = packed record X,Y: SmallInt; Cost: Integer; end; PPoint=^TPoint;
 PInt64Value=^Int64;
TVector4=array[0..3] of Single; PVector4=^TVector4;
procedure sub_0055CBD0(A,Rect,Transform:PData; Scale:Single);
procedure dep_004A2968(A:PData; var Input,Output:TVector4; Scale:Single);
procedure dep_004AFDFC(X,Y:Single); stdcall;
procedure dep_004AFD94(V:Pointer); stdcall;
procedure dep_004AFE9C(V:Pointer); stdcall;
implementation
procedure dep_004A2968(A:PData; var Input,Output:TVector4; Scale:Single);
begin  end;

procedure dep_004AFDFC(X,Y:Single); stdcall;
begin  end;

procedure dep_004AFD94(V:Pointer); stdcall;
begin  end;

procedure dep_004AFE9C(V:Pointer); stdcall;
begin  end;
procedure sub_0055CBD0(A,Rect,Transform:PData; Scale:Single);
var V:TVector4;
begin
if A^.P[2]^.B[$70]=2 then begin
dep_004A2968(Transform,PVector4(@A^.B[192])^,V,Scale);
dep_004AFDFC(Rect^.S[2],Rect^.S[3]);
dep_004AFD94(@A^.B[$100]);
dep_004AFE9C(@V);
dep_004A2968(Transform,PVector4(@A^.B[208])^,V,Scale);
dep_004AFDFC(Rect^.S[0],Rect^.S[3]);
dep_004AFD94(@A^.B[$100]);
dep_004AFE9C(@V);
dep_004A2968(Transform,PVector4(@A^.B[224])^,V,Scale);
dep_004AFDFC(Rect^.S[0],Rect^.S[1]);
dep_004AFD94(@A^.B[$100]);
dep_004AFE9C(@V);
dep_004A2968(Transform,PVector4(@A^.B[240])^,V,Scale);
dep_004AFDFC(Rect^.S[2],Rect^.S[1]);
dep_004AFD94(@A^.B[$100]);
dep_004AFE9C(@V);
end else begin
dep_004A2968(Transform,PVector4(@A^.B[192])^,V,Scale);
dep_004AFDFC(Rect^.S[2],Rect^.S[3]);
dep_004AFE9C(@V);
dep_004A2968(Transform,PVector4(@A^.B[208])^,V,Scale);
dep_004AFDFC(Rect^.S[0],Rect^.S[3]);
dep_004AFE9C(@V);
dep_004A2968(Transform,PVector4(@A^.B[224])^,V,Scale);
dep_004AFDFC(Rect^.S[0],Rect^.S[1]);
dep_004AFE9C(@V);
dep_004A2968(Transform,PVector4(@A^.B[240])^,V,Scale);
dep_004AFDFC(Rect^.S[2],Rect^.S[1]);
dep_004AFE9C(@V);
end;
end;
end.

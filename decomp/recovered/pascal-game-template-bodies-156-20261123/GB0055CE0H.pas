unit GB0055CE0H;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record V: TV3; W: Single; end;
TSet8 = set of (s0, s1, s2, s3, s4, s5, s6, s7);
TB4 = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TV4;
end;
TG = class(TObject)
  function dep_00890D28: TV3;
end;
TX = class(TObject)
  Pad: array[0..$A4-5] of Byte;
  FA4: TG;
  procedure dep_004CA428(out R: TV4);
end;
TR4 = class(TObject)
  Pad: array[0..$B8-5] of Byte;
  FB8: TV4;
end;
TQ = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TR4;
  function dep_004D0890: TX;
end;
TN = class(TObject)
  Pad: array[0..$8D-5] of Byte;
  F8D: TSet8;
  procedure dep_0088F3E8(Code: Integer; var V; P: Pointer);
end;
TPR = record
  F0: TQ;
  Pad: array[0..$64-5] of Byte;
  F64: TN;
end;
TP = ^TPR;
TM = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TB4;
  F1C: TB4;
  F20: TB4;
  F24: TB4;
  Pad2: array[0..$29-$28-1] of Byte;
  F29: Byte;
end;
TM1 = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TM;
end;
PV3 = ^TV3;
TA = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TM1;
  procedure dep_004F00C0(P: TP);
end;
TImp = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TA;
  Pad1: array[0..$C0-$18-1] of Byte;
  FC0: TV4;
  FD0: TV4;
  FE0: TV4;
  Pad2: array[0..$100-$F0-1] of Byte;
  F100: TV3;
  procedure sub_0055CE08(P: TP);
end;
var dep_008FCE14: Pointer;
procedure dep_004A56E4(var A, B, C: TV4; var D: TV3);
function dep_004A3224(const V: TV4): Single;
procedure dep_004A3418(var V: TV4);
function dep_004A29E8(const A, B: TV4): Single;
procedure dep_004A328C(var V: TV3);
procedure dep_004A359C(var V: TV3);
procedure dep_004A2D38(const A, B: TV3; T: Single; out R: TV3);
procedure dep_004A2DB0(const A: TV4; B: Pointer; out R: TV4; T: Single);
function dep_004A6A5C(T: Single; const A, B, C: TV4): Pointer; stdcall;
procedure dep_004AFCA4(const V: TV4); stdcall;
implementation
function TG.dep_00890D28: TV3; begin end;
procedure TX.dep_004CA428(out R: TV4); begin end;
function TQ.dep_004D0890: TX; begin Result := nil; end;
procedure TN.dep_0088F3E8(Code: Integer; var V; P: Pointer); begin end;
procedure TA.dep_004F00C0(P: TP); begin end;
procedure dep_004A56E4(var A, B, C: TV4; var D: TV3); begin end;
function dep_004A3224(const V: TV4): Single; begin Result := 0; end;
procedure dep_004A3418(var V: TV4); begin end;
function dep_004A29E8(const A, B: TV4): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TV3); begin end;
procedure dep_004A359C(var V: TV3); begin end;
procedure dep_004A2D38(const A, B: TV3; T: Single; out R: TV3); begin end;
procedure dep_004A2DB0(const A: TV4; B: Pointer; out R: TV4; T: Single); begin end;
function dep_004A6A5C(T: Single; const A, B, C: TV4): Pointer; stdcall; begin Result := nil; end;
procedure dep_004AFCA4(const V: TV4); stdcall; begin end;
procedure TImp.sub_0055CE08(P: TP);
var
  L0, L4, L8, LC: Single;
  V10: TV3;
  S1C, R2C, R3C, R4C, R5C, R6C: TV4;
  X: TX;
  M: TM;
  N: TN;
begin
  if F14 = nil then
    dep_004A56E4(FC0, FD0, FE0, F100)
  else
  begin
    if (P^.F0 <> nil) and (P^.F0.F4C <> nil) then
      X := P^.F0.dep_004D0890
    else
      X := nil;
    if X <> nil then
    begin
      X.dep_004CA428(S1C);
      R2C := P^.F0.F4C.FB8;
      F100 := PV3(@R2C)^;
      S1C.V.Y := 0;
      L4 := dep_004A3224(S1C);
      R2C.W := 0;
      dep_004A3418(R2C);
      L0 := dep_004A29E8(R2C, S1C);
      L8 := (L0 + L4) / (L4 * 2);
      L8 := L8 * 0.5;
      V10 := X.FA4.dep_00890D28;
      dep_004A328C(V10);
      dep_004A359C(F100);
      dep_004A328C(F100);
      dep_004A2D38(F100, V10, L8, F100);
      dep_004A328C(F100);
      M := F14.F18.F18;
      R3C := M.F24.F18;
      dep_004A2DB0(M.F18.F18, Pointer(Integer(dep_008FCE14) * 1), R4C, L8);
      dep_004A2DB0(M.F1C.F18, Pointer(Integer(dep_008FCE14) * 1), R5C, L8);
      R6C := M.F20.F18;
      LC := M.F29;
      N := P^.F64;
      if s0 in N.F8D then
        TN(Integer(N) * 1).dep_0088F3E8($404, R3C.W, dep_004A6A5C(LC, R6C, R5C, R4C))
      else
        dep_004AFCA4(R5C);
    end
    else
    begin
      dep_004A56E4(FC0, FD0, FE0, F100);
      F14.dep_004F00C0(P);
    end;
  end;
end;
end.

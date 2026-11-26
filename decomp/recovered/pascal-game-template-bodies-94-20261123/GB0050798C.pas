unit GB0050798C;
//va=50798C
//size=519
//sym=TX.sub_0050798C
//keep=@TX.sub_0050798C
interface
type
TVec = record X, Y, Z: Single; end;
TVecs = array[0..65535] of TVec;
PVecs = ^TVecs;
PInteger = ^Integer;
TInts = array[0..65535] of Integer;
PInts = ^TInts;
TA = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: PVecs;
end;
TI = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PInts;
end;
TM = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  F10: TA;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: TA;
  Pad2: array[0..$50-$38-1] of Byte;
  F50: Integer;
  F54: Integer;
  Pad3: array[0..3] of Byte;
  F5C: Boolean;
  function dep_004F93D8: TA;
  function dep_004F93F0: TA;
end;
TO8 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TM;
end;
TX = class(TObject)
  F4: Integer;
  F8: TO8;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: TI;
  F20: Byte;
  Pad1: array[0..2] of Byte;
  F24: TI;
  F28: TI;
  procedure sub_0050798C;
end;
TP1 = procedure(P: Pointer); stdcall;
TP2 = procedure(T: Integer; P: Pointer); stdcall;
var dep_008FC144: PInteger; dep_008FC304: PInteger;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TM.dep_004F93D8: TA; begin Result := nil; end;
function TM.dep_004F93F0: TA; begin Result := nil; end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_0050798C;
var V0, V1, V2, V3, V4: PVecs; I14: PInts; T18, T1C: Integer;
  M: TM; L: TI; Idx, N1: PInts; I, C: Integer;
begin
  Self := Self;
  M := F8.F1C;
  V0 := M.FC.F24;
  V1 := M.F10.F24;
  V2 := M.F34.F24;
  if M.F5C then
  begin
    V3 := M.dep_004F93D8.F24;
    V4 := M.dep_004F93F0.F24;
    T18 := M.F50 + $84C0;
    T1C := M.F54 + $84C0;
  end
  else
  begin
    V3 := nil;
    V4 := nil;
  end;
  case F20 of
    0, 2: dep_004AFC6C(4);
    1: dep_004AFC6C(5);
    3: dep_004AFC6C(6);
  end;
  L := F1C;
  Idx := L.F24;
  if F24.F8 > 0 then N1 := F24.F24 else N1 := Idx;
  if F28.F8 > 0 then I14 := F28.F24 else I14 := Idx;
  if V2 <> nil then
  begin
    if V3 <> nil then
    begin
      for I := 0 to L.F8 - 1 do
      begin
        dep_004AFD94(@V1[N1[I]]);
        TP1(dep_008FC144^ + 0)(@V2[I14[I]]);
        dep_004AFE9C(@V0[Idx[I]]);
        TP2(dep_008FC304^ + 0)(T18, @V3[Idx[I]]);
        TP2(dep_008FC304^ + 0)(T1C, @V4[Idx[I]]);
      end;
    end
    else
      for I := 0 to L.F8 - 1 do
      begin
        dep_004AFD94(@V1[N1[I]]);
        TP1(dep_008FC144^ + 0)(@V2[I14[I]]);
        dep_004AFE9C(@V0[Idx[I]]);
      end;
  end
  else
    for I := 0 to L.F8 - 1 do
    begin
      dep_004AFD94(@V1[N1[I]]);
      dep_004AFE9C(@V0[Idx[I]]);
    end;
  dep_004AFCD4;
end;
end.

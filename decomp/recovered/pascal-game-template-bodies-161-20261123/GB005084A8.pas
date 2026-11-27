unit GB005084A8;
interface
{$G+}
uses GC005084A8;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
PV3Arr = ^TV3Arr;
TV3Arr = array[0..0] of TVec3;
PV4Arr = ^TV4Arr;
TV4Arr = array[0..0] of TVec4;
PIntArr = ^TIntArr;
TIntArr = array[0..0] of Integer;
TArr = class(TObject) F4: Integer; F8: Integer; FC: array[0..5] of Integer; F24: Pointer; end;
TMesh = class(TObject) F4: array[0..1] of Integer; FC: TArr; F10: TArr; Pad: array[0..9] of Integer; F3C: TArr;
  F40: array[0..3] of Integer; F50, F54: Integer; Pad2: array[0..0] of Integer; F5C: Boolean;
  function dep_004F93D8: TArr;
  function dep_004F93F0: TArr;
end;
TM8 = class(TObject) Pad: array[0..5] of Integer; F1C: TMesh; end;
TR = class(TObject) F4: Integer; F8: TM8; Pad: array[0..3] of Integer; F1C: TArr; F20: Byte; F24: TArr;
  procedure sub_005084A8;
end;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TMesh.dep_004F93D8: TArr; begin Result := nil; end;
function TMesh.dep_004F93F0: TArr; begin Result := nil; end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TR.sub_005084A8;
var
  V0, Vtx, Nrm: PV3Arr;
  Tex: PV4Arr;
  T1, T2: PV3Arr;
  U1, U2: Integer;
  Idx: PIntArr;
  B: Boolean;
  M: TMesh;
  A, C: TArr;
  I, J: Integer;
begin
  V0 := F24.F24;
  Idx := F1C.F24;
  M := F8.F1C;
  A := M.FC;
  Vtx := A.F24;
  C := M.F3C;
  Tex := C.F24;
  B := A.F8 = C.F8;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  Self := Self;
  Self := Self;
  if M.FC.F8 = M.F10.F8 then Nrm := M.F10.F24 else Nrm := nil;
  if M.F5C then begin
    T1 := M.dep_004F93D8.F24;
    T2 := M.dep_004F93F0.F24;
    U1 := M.F50 + $84C0;
    U2 := M.F54 + $84C0;
  end else begin
    T1 := nil;
    T2 := nil;
  end;
  case F20 of
    0, 2: dep_004AFC6C(4);
    1: dep_004AFC6C(5);
    3: dep_004AFC6C(6);
  end;
  if B then begin
    if Nrm <> nil then begin
      if T1 <> nil then begin
        for I := 0 to F1C.F8 - 1 do begin
          dep_00902E0C(@V0[I]);
          J := Idx[I];
          dep_004AFCA4(@Tex[J]);
          dep_004AFD94(@Nrm[J]);
          dep_004AFE9C(@Vtx[J]);
          dep_009021C4(U1, @T1[J]);
          dep_009021C4(U2, @T2[J]);
        end;
      end else begin
        for I := 0 to F1C.F8 - 1 do begin
          dep_00902E0C(@V0[I]);
          J := Idx[I];
          dep_004AFCA4(@Tex[J]);
          dep_004AFD94(@Nrm[J]);
          dep_004AFE9C(@Vtx[J]);
        end;
      end;
    end else begin
        for I := 0 to F1C.F8 - 1 do begin
          dep_00902E0C(@V0[I]);
          dep_004AFCA4(@Tex[Idx[I]]);
          dep_004AFE9C(@Vtx[Idx[I]]);
        end;
    end;
  end else begin
    if Nrm <> nil then begin
      if T1 <> nil then begin
        for I := 0 to F1C.F8 - 1 do begin
          dep_00902E0C(@V0[I]);
          J := Idx[I];
          dep_004AFD94(@Nrm[J]);
          dep_004AFE9C(@Vtx[J]);
          dep_009021C4(U1, @T1[J]);
          dep_009021C4(U2, @T2[J]);
        end;
      end else begin
        for I := 0 to F1C.F8 - 1 do begin
          dep_00902E0C(@V0[I]);
          J := Idx[I];
          dep_004AFD94(@Nrm[J]);
          dep_004AFE9C(@Vtx[J]);
        end;
      end;
    end else begin
        for I := 0 to F1C.F8 - 1 do begin
          dep_00902E0C(@V0[I]);
          dep_004AFE9C(@Vtx[Idx[I]]);
        end;
    end;
  end;
  dep_004AFCD4;
end;
end.

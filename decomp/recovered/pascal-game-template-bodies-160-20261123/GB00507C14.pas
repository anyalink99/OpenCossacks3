unit GB00507C14;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec3Arr = array[0..0] of TVec3;
PVec3Arr = ^TVec3Arr;
TIntArr = array[0..0] of Integer;
PIntArr = ^TIntArr;
TBList = class(TObject)
  F4, F8: Integer;
  Pad: array[0..$24-$C-1] of Byte;
  procedure v0; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v8(Src: TBList); virtual; abstract;
  procedure dep_004A95B4(N: Integer);
end;
TD004A9B84 = class(TBList)
  F24: PVec3Arr;
  constructor dep_004A9B84;
end;
TD004A9B84C = class of TD004A9B84;
TVList = TD004A9B84;
TIList = class(TBList)
  F24: PIntArr;
end;
TSub = class(TObject)
  F4, F8: Integer;
  FC, F10: TVList;
end;
TBones = class(TObject)
  F4, F8, FC: Integer;
  function dep_004FB73C(I: Integer): TSub;
end;
TObj = class(TObject)
  F4, F8: Integer;
  FC, F10: TVList;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: TVList;
  Pad2: array[0..$50-$38-1] of Byte;
  F50, F54, F58: Integer;
  F5C: Boolean;
  Pad3: array[0..$60-$5D-1] of Byte;
  F60: TBones;
  function dep_004F93D8: TVList;
  function dep_004F93F0: TVList;
end;
TC004F6368 = class(TObj) end;
TOwner = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: TObj;
end;
TX = class(TObject)
  F4: Integer;
  F8: TOwner;
  Pad1: array[0..$1C-$C-1] of Byte;
  F1C: TIList;
  F20: Integer;
  F24: TIList;
  F28: TIList;
  procedure sub_00507C14;
end;
var
  dep_004A89AC: TD004A9B84C;
implementation
procedure TBList.dep_004A95B4(N: Integer); begin end;
constructor TD004A9B84.dep_004A9B84; begin end;
function TBones.dep_004FB73C(I: Integer): TSub; begin Result := nil; end;
function TObj.dep_004F93D8: TVList; begin Result := nil; end;
function TObj.dep_004F93F0: TVList; begin Result := nil; end;
procedure TX.sub_00507C14;
var
  K: Integer;
  Pos, Nrm, Tex, E1, E2: PVec3Arr;
  HasN, HasT, HasE1, HasE2: Boolean;
  L1, L2, L3, L4, L5: TVList;
  NIdx, TIdx, VIdx: PIntArr;
  I: Integer;
  Obj: TObj;
  J: Integer;
begin
  Obj := F8.F1C;
  VIdx := F1C.F24;
  while False and (@VIdx = nil) do ;
  if F24.F8 > 0 then NIdx := F24.F24 else NIdx := VIdx;
  if F28.F8 > 0 then TIdx := F28.F24 else TIdx := VIdx;
  if Obj.F5C then begin
    if (Obj.F50 > -1) and (Obj.F50 < Obj.F34.F8) then begin
      E1 := Obj.dep_004F93D8.F24;
      HasE1 := Obj.dep_004F93D8.F8 = Obj.FC.F8;
    end else begin
      E1 := nil;
      HasE1 := False;
    end;
    if (Obj.F54 > -1) and (Obj.F54 < Obj.F34.F8) then begin
      E2 := Obj.dep_004F93F0.F24;
      HasE2 := Obj.dep_004F93F0.F8 = Obj.FC.F8;
    end else begin
      E2 := nil;
      HasE2 := False;
    end;
  end else begin
    E1 := nil;
    HasE1 := False;
    E2 := nil;
    HasE2 := False;
  end;
  Pos := Obj.FC.F24;
  Nrm := Obj.F10.F24;
  Tex := Obj.F34.F24;
  HasN := Nrm <> nil;
  HasT := Tex <> nil;
  L1 := dep_004A89AC.dep_004A9B84;
  L2 := dep_004A89AC.dep_004A9B84;
  L3 := dep_004A89AC.dep_004A9B84;
  L4 := dep_004A89AC.dep_004A9B84;
  L5 := dep_004A89AC.dep_004A9B84;
  L1.dep_004A95B4(F1C.F8);
  if HasN then L2.dep_004A95B4(F1C.F8);
  if HasT then L3.dep_004A95B4(F1C.F8);
  if HasE1 then L4.dep_004A95B4(F1C.F8);
  if HasE2 then L5.dep_004A95B4(F1C.F8);
  if Obj is TC004F6368 then begin
    for I := 0 to F1C.F8 - 1 do begin
      if Obj.FC.F8 > 0 then begin J := VIdx[I]; L1.F24[I] := Pos[J]; end;
      if HasN and (Obj.F10.F8 > 0) then begin J := NIdx[I]; L2.F24[I] := Nrm[J]; end;
      if HasT then begin J := TIdx[I]; L3.F24[I] := Tex[J]; end;
      if HasE1 then begin J := VIdx[I]; L4.F24[I] := E1[J]; end;
      if HasE2 then begin J := VIdx[I]; L5.F24[I] := E2[J]; end;
    end;
    Obj.FC.v8(L1);
    Obj.F10.v8(L2);
    Obj.F34.v8(L3);
    if HasE1 then Obj.dep_004F93D8.v8(L4);
    if HasE2 then Obj.dep_004F93F0.v8(L5);
    for K := 0 to Obj.F60.FC - 1 do
      with TC004F6368(Obj) do begin
        Pos := F60.dep_004FB73C(K).FC.F24;
        Nrm := F60.dep_004FB73C(K).F10.F24;
        for I := 0 to Self.F1C.F8 - 1 do begin
          J := VIdx[I];
          L1.F24[I] := Pos[J];
          J := NIdx[I];
          L2.F24[I] := Nrm[J];
        end;
        F60.dep_004FB73C(K).FC.v8(L1);
        F60.dep_004FB73C(K).F10.v8(L2);
      end;
    for I := 0 to F1C.F8 - 1 do VIdx[I] := I;
    F28.dep_004A95B4(0);
    F24.dep_004A95B4(0);
  end else begin
    for I := 0 to F1C.F8 - 1 do begin
      J := VIdx[I];
      L1.F24[I] := Pos[J];
      if HasE1 then L4.F24[I] := E1[J];
      if HasE2 then L5.F24[I] := E2[J];
      if HasN then begin J := NIdx[I]; L2.F24[I] := Nrm[J]; end;
      if HasT then begin J := TIdx[I]; L3.F24[I] := Tex[J]; end;
      VIdx[I] := I;
    end;
    F28.dep_004A95B4(0);
    F24.dep_004A95B4(0);
    Obj.FC.v8(L1);
    Obj.F10.v8(L2);
    Obj.F34.v8(L3);
    if HasE1 then Obj.dep_004F93D8.v8(L4);
    if HasE2 then Obj.dep_004F93F0.v8(L5);
  end;
  L1.Free;
  L2.Free;
  L3.Free;
  L4.Free;
  L5.Free;
end;
end.

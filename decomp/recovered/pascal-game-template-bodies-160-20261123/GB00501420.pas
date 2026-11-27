unit GB00501420;
{$G+}
interface
uses GC00501420;
type
TMatrix = array[0..15] of Single;
TMatArr = array[0..0] of TMatrix;
PMatArr = ^TMatArr;
TVec3Arr = array[0..0] of TVec3;
PVec3Arr = ^TVec3Arr;
TVec4Arr = array[0..0] of TVec4;
PVec4Arr = ^TVec4Arr;
TIntArr = array[0..0] of Integer;
PIntArr = ^TIntArr;
TWeight = record Bone: Integer; W: Single; end;
TWeightArr = array[0..0] of TWeight;
PWeightArr = ^TWeightArr;
TWPArr = array[0..0] of PWeightArr;
PWPArr = ^TWPArr;
TVList = class(TObject)
  F4, F8: Integer;
  Pad: array[0..$24-$C-1] of Byte;
  F24: PVec3Arr;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004A9E64(I: Integer; const V: TVec3);
end;
TIList = class(TObject)
  F4, F8: Integer;
  Pad: array[0..$24-$C-1] of Byte;
  F24: PIntArr;
end;
TMesh = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: TIList;
  F20: Integer;
  F24: TIList;
  F28: TIList;
end;
TF40 = class(TObject)
  function dep_00509074(I: Integer): TMesh;
end;
TBone = class(TObject)
  function dep_004F7CC8: PMatArr;
end;
TBones = class(TObject)
  F4, F8, FC: Integer;
  function dep_004F8404(I: Integer): TBone;
end;
TD004C05A4 = class(TObject)
  F4, F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TShader = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: Boolean;
  procedure v00; virtual; abstract;
  procedure v04; virtual; abstract;
  procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v1C; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v2C; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v3C; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v4C; virtual; abstract;
  procedure v50; virtual; abstract;
  procedure v54; virtual; abstract;
  procedure v58; virtual; abstract;
  procedure v5C; virtual; abstract;
  procedure v60; virtual; abstract;
  function v64(A: Integer): Integer; virtual; abstract;
end;
TF64 = class(TObject)
  Pad: array[0..$10C-5] of Byte;
  F10C: Integer;
  function dep_0088F1A0: TShader;
end;
TP = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: TF64;
  Pad3: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC, F10: TVList;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: TVList;
  Pad2: array[0..$40-$38-1] of Byte;
  F40: TF40;
  F44: Word;
  F46: Boolean;
  Pad3: array[0..$60-$47-1] of Byte;
  F60: TBones;
  F64: PWPArr;
  F68, F6C: Integer;
  F70: Integer;
  Pad4: array[0..$80-$74-1] of Byte;
  F80, F84: TVList;
  F88, F8C: Integer;
  F90, F94, F98: TVList;
  F9C, FA0: Integer;
  FA4: PMatArr;
  Pad5: array[0..$BC-$A8-1] of Byte;
  FBC: Boolean;
  FC0: TD004C05A4;
  FC4: Integer;
  FC8: TD004C05A4;
  FCC, FD0, FD4, FD8: Integer;
  FDC, FE0, FE4, FE8: PVec4Arr;
  FEC, FF0: Integer;
  FF4: Boolean;
  procedure sub_00501420(P1: Integer; P2: TP; P3: Boolean);
end;
var
  dep_004BF33C: TD004C05A4C;
  dep_008F5C80: Integer;
  dep_008F5C88: Integer;
implementation
procedure TVList.dep_004A95B4(N: Integer); begin end;
procedure TVList.dep_004A9E64(I: Integer; const V: TVec3); begin end;
function TF40.dep_00509074(I: Integer): TMesh; begin Result := nil; end;
function TBone.dep_004F7CC8: PMatArr; begin Result := nil; end;
function TBones.dep_004F8404(I: Integer): TBone; begin Result := nil; end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function TF64.dep_0088F1A0: TShader; begin Result := nil; end;
function dep_0040BC58(Size: Cardinal): Pointer; begin Result := nil; end;
procedure dep_004AFCCC(cap: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(cap: Cardinal); stdcall; begin end;
procedure dep_004AFEB4(size: Integer; atype: Cardinal; stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFE2C(size: Integer; atype: Cardinal; stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(atype: Cardinal; stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(mode: Cardinal; first, count: Integer); stdcall; begin end;
procedure dep_004AFB84(mode: Cardinal; count: Integer; atype: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFC7C(list: Cardinal); stdcall; begin end;
procedure dep_004AFD84(list: Cardinal; mode: Cardinal); stdcall; begin end;
procedure dep_004AFD94(V: PVec3); stdcall; begin end;
procedure dep_004AFE9C(V: PVec3); stdcall; begin end;
procedure TX.sub_00501420(P1: Integer; P2: TP; P3: Boolean);
var
  Mesh: TMesh;
  Pos, Nrm, Tex: PVec3Arr;
  NIdx, TIdx, VIdx: PIntArr;
  DV, DN, DT: PVec3Arr;
  Cnt: Single;
  MaxW: Integer;
  I, J: Integer;
  W4, B4: TVec4;
begin
  if not P3 then begin
    if (P2.F64.dep_0088F1A0 = nil) or not P2.F64.dep_0088F1A0.F30 then Exit;
    if P2.F64.F10C >= 0 then FD4 := P2.F64.F10C
    else if FD4 < 0 then FD4 := P2.F64.dep_0088F1A0.v64(FD8);
    if FD4 = -1 then Exit;
    if P2.F102 <> FF4 then FEC := -1;
    if FA4 = nil then FA4 := dep_0040BC58(F60.FC * 64);
    if FEC <> P1 then
      for I := F60.FC - 1 downto 0 do
        FA4[I] := F60.dep_004F8404(I).dep_004F7CC8[P1];
    dep_00902464(FD4, F60.FC, False, FA4);
  end else begin
    if FA4 = nil then FA4 := dep_0040BC58(F60.FC * 64);
    for I := F60.FC - 1 downto 0 do
      FA4[I] := F60.dep_004F8404(I).dep_004F7CC8[P1];
  end;
  if FBC then
    if not P2.F102 then begin
      if (FC0 = nil) or (FC0.F8 = 0) then begin
        if FC0 = nil then FC0 := dep_004BF33C.dep_004C05A4;
        FC0.dep_004C06C0;
        dep_004AFD84(FC0.F8, $1300);
      end else begin
        dep_004AFC7C(FC0.F8);
        FEC := P1;
        FF0 := -1;
        FF4 := P2.F102;
        Inc(dep_008F5C80);
        Inc(dep_008F5C88, F60.FC);
        Exit;
      end;
    end else begin
      if (FC8 = nil) or (FC8.F8 = 0) then begin
        if FC8 = nil then FC8 := dep_004BF33C.dep_004C05A4;
        FC8.dep_004C06C0;
        dep_004AFD84(FC8.F8, $1300);
      end else begin
        dep_004AFC7C(FC8.F8);
        FEC := P1;
        FF0 := -1;
        FF4 := P2.F102;
        Inc(dep_008F5C80);
        Inc(dep_008F5C88, F60.FC);
        Exit;
      end;
    end;
  MaxW := F70;
  if MaxW > 4 then MaxW := 4;
  Mesh := F40.dep_00509074(0);
  VIdx := Mesh.F1C.F24;
  if Mesh.F24.F8 > 0 then NIdx := Mesh.F24.F24 else NIdx := VIdx;
  if Mesh.F28.F8 > 0 then TIdx := Mesh.F28.F24 else TIdx := VIdx;
  if ((F90.F8 <> Mesh.F1C.F8) or FBC) and F46 then begin
    FEC := -1;
    if FBC then begin
      F90.dep_004A95B4(Mesh.F1C.F8 + 3);
      F94.dep_004A95B4(Mesh.F1C.F8 + 3);
      F98.dep_004A95B4(Mesh.F1C.F8 + 3);
      F90.dep_004A9E64(F90.F8 - 3, dep_008F4A98);
      F90.dep_004A9E64(F90.F8 - 2, dep_008F4A98);
      F90.dep_004A9E64(F90.F8 - 1, dep_008F4A98);
      F94.dep_004A9E64(F90.F8 - 3, dep_008F4A68);
      F94.dep_004A9E64(F90.F8 - 2, dep_008F4A68);
      F94.dep_004A9E64(F90.F8 - 1, dep_008F4A68);
      F98.dep_004A9E64(F90.F8 - 3, dep_008F4A98);
      F98.dep_004A9E64(F90.F8 - 2, dep_008F4A98);
      F98.dep_004A9E64(F90.F8 - 1, dep_008F4A98);
    end else begin
      F90.dep_004A95B4(Mesh.F1C.F8);
      F94.dep_004A95B4(Mesh.F1C.F8);
      F98.dep_004A95B4(Mesh.F1C.F8);
    end;
    Pos := FC.F24;
    Nrm := F10.F24;
    Tex := F34.F24;
    DV := F90.F24;
    DN := F94.F24;
    DT := F98.F24;
    for I := Mesh.F1C.F8 - 1 downto 0 do begin
      DT[I] := Tex[TIdx[I]];
      DN[I] := Nrm[NIdx[I]];
      DV[I] := Pos[VIdx[I]];
    end;
  end;
  if (FDC = nil) and F46 then begin
    if FDC = nil then FDC := dep_0040BC58(F90.F8 * 16);
    if FE4 = nil then FE4 := dep_0040BC58(F90.F8 * 16);
    if FBC then begin
      FDC[F90.F8 - 3] := dep_008F4B04;
      FE4[F90.F8 - 3] := dep_008F4B04;
      FDC[F90.F8 - 2] := dep_008F4B04;
      FE4[F90.F8 - 2] := dep_008F4B04;
      FDC[F90.F8 - 1] := dep_008F4B04;
      FE4[F90.F8 - 1] := dep_008F4B04;
    end;
    for I := Mesh.F1C.F8 - 1 downto 0 do begin
      Cnt := 0;
      W4 := dep_008F4B04;
      B4 := dep_008F4B04;
      for J := 0 to MaxW - 1 do
        with F64[VIdx[I]][J] do begin
          if W = 0 then Break;
          W4[J] := W;
          B4[J] := Bone;
          Cnt := Cnt + 1;
        end;
      FDC[I] := W4;
      FE4[I] := B4;
    end;
    if FE0 = nil then FE0 := dep_0040BC58(FC.F8 * 16);
    if FE8 = nil then FE8 := dep_0040BC58(FC.F8 * 16);
    for I := FC.F8 - 1 downto 0 do begin
      Cnt := 0;
      W4 := dep_008F4B04;
      B4 := dep_008F4B04;
      for J := 0 to MaxW - 1 do
        with F64[I][J] do begin
          if W = 0 then Break;
          W4[J] := W;
          B4[J] := Bone;
          Cnt := Cnt + 1;
        end;
      FE0[I] := W4;
      FE8[I] := B4;
    end;
  end;
  Pos := FC.F24;
  Nrm := F10.F24;
  Tex := F34.F24;
  DV := F90.F24;
  DN := F94.F24;
  DT := F98.F24;
  if F46 then begin
    if not P2.F102 then begin
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, DV);
      dep_004AFCCC($8075);
      dep_004AFD9C($1406, 0, DN);
      dep_00902174($84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(2, $1406, 12, DT);
      dep_00902174(FCC + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FDC);
      dep_00902174(FD0 + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE4);
      dep_00902174($84C0);
      if dep_00901B84 then dep_009029A0(0, F90.F8);
      dep_004AFB74(4, 0, F90.F8);
      if dep_00901B84 then dep_009029A4;
      dep_00902174(FD0 + $84C0);
      dep_004AFCC4($8078);
      dep_00902174(FCC + $84C0);
      dep_004AFCC4($8078);
      dep_00902174($84C0);
      dep_004AFCC4($8078);
      dep_004AFCC4($8075);
      dep_004AFCC4($8074);
    end else begin
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, Pos);
      dep_00902174(FCC + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE0);
      dep_00902174(FD0 + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE8);
      dep_00902174($84C0);
      if dep_00901B84 then dep_009029A0(0, F80.F8);
      dep_004AFB84(4, Mesh.F1C.F8, $1405, VIdx);
      if dep_00901B84 then dep_009029A4;
      dep_00902174(FD0 + $84C0);
      dep_004AFCC4($8078);
      dep_00902174(FCC + $84C0);
      dep_004AFCC4($8078);
      dep_00902174($84C0);
      dep_004AFCC4($8074);
    end;
  end else begin
    dep_004AFC6C(4);
    if not P2.F102 then
      for I := 0 to Mesh.F1C.F8 - 1 do begin
        dep_004AFD94(@Nrm[NIdx[I]]);
        dep_00902E0C(@Tex[TIdx[I]]);
        dep_004AFE9C(@Pos[VIdx[I]]);
        Cnt := 0;
        W4 := dep_008F4B04;
        B4 := dep_008F4B04;
        for J := 0 to MaxW - 1 do
          with F64[VIdx[I]][J] do begin
            if W = 0 then Break;
            W4[J] := W;
            B4[J] := Bone;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @W4);
        dep_009021E4(FD0 + $84C0, @B4);
      end
    else
      for I := 0 to Mesh.F1C.F8 - 1 do begin
        dep_004AFE9C(@Pos[VIdx[I]]);
        Cnt := 0;
        W4 := dep_008F4B04;
        B4 := dep_008F4B04;
        for J := 0 to MaxW - 1 do
          with F64[VIdx[I]][J] do begin
            if W = 0 then Break;
            W4[J] := W;
            B4[J] := Bone;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @W4);
        dep_009021E4(FD0 + $84C0, @B4);
      end;
    dep_004AFCD4;
  end;
  if FBC then dep_004AFCDC;
  FEC := P1;
  FF0 := -1;
  FF4 := P2.F102;
  Inc(dep_008F5C80);
  Inc(dep_008F5C88, F60.FC);
end;
end.

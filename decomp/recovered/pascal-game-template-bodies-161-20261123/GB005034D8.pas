unit GB005034D8;
interface
{$G+}
uses GC005034D8;
type
PV3Arr = ^TV3Arr;
TV3Arr = array[0..0] of TVec3;
PV4Arr = ^TV4Arr;
TV4Arr = array[0..0] of TVector;
PIntArr = ^TIntArr;
TIntArr = array[0..0] of Integer;
PMatArr = ^TMatArr;
TMatArr = array[0..0] of TMatrix;
TWeight = record Idx: Integer; W: Single; end;
PWArr = ^TWArr;
TWArr = array[0..0] of TWeight;
PPWArr = ^TPWArr;
TPWArr = array[0..0] of PWArr;
TArr = class(TObject) F4: Integer; F8: Integer; FC: array[0..5] of Integer; F24: Pointer;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004A9E64(I: Integer; const V: TVec3);
end;
TL14 = class(TObject) F4: array[0..5] of Integer; F1C: TArr; F20: Integer; F24, F28: TArr; end;
TF40 = class(TObject)
  function dep_00509074(I: Integer): TL14;
end;
TF60 = class(TObject) F4, F8, FC: Integer;
  procedure dep_004F83CC(var M: TMatrix; I, P1, P2: Integer; P3: Single);
end;
TMat = class(TObject) Pad: array[0..$30-5] of Byte; F30: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  function V25(I: Integer): Integer; virtual;
end;
TO64 = class(TObject) Pad: array[0..$10C-5] of Byte; F10C: Integer;
  function dep_0088F1A0: TMat;
end;
TOpt = class(TObject) Pad: array[0..$64-5] of Byte; F64: TO64; Pad2: array[0..$102-$68-1] of Byte; F102: Boolean; end;
TD004C05A4 = class(TObject) F4, F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TS = class(TObject) F4, F8: Integer; FC, F10: TArr; Pad: array[0..7] of Integer; F34: TArr; Pad2: array[0..1] of Integer;
  F40: TF40; F44: Word; F46: Boolean; Pad3: array[0..$60-$47-1] of Byte; F60: TF60; F64: PPWArr; Pad4: array[0..1] of Integer; F70: Integer;
  Pad5: array[0..2] of Integer; F80, F84, F88, F8C, F90, F94, F98, F9C, FA0: TArr; FA4: PMatArr;
  Pad6: array[0..4] of Integer; FBC: Boolean; FC0: TD004C05A4; FC4: Integer; FC8: TD004C05A4;
  FCC, FD0, FD4, FD8: Integer; FDC, FE0, FE4, FE8: PV4Arr; FEC, FF0: Integer; FF4: Boolean;
  procedure sub_005034D8(P1, P2: Integer; P3: Single; Opt: TOpt);
end;
function dep_0040BC58(Size: Cardinal): Pointer;
procedure dep_004AFCCC(A: Integer); stdcall;
procedure dep_004AFCC4(A: Integer); stdcall;
procedure dep_004AFEB4(A, B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFD9C(B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFE2C(A, B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFB74(A, B, C: Integer); stdcall;
procedure dep_004AFB84(A, B, C: Integer; P: Pointer); stdcall;
procedure dep_004AFC6C(A: Integer); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFC7C(A: Integer); stdcall;
procedure dep_004AFD84(A, B: Integer); stdcall;
var
  dep_008F5C84: Integer;
  dep_008F5C88: Integer;
  dep_004BF33C: TD004C05A4C;
implementation
procedure TArr.dep_004A95B4(N: Integer); begin end;
procedure TArr.dep_004A9E64(I: Integer; const V: TVec3); begin end;
function TF40.dep_00509074(I: Integer): TL14; begin Result := nil; end;
procedure TF60.dep_004F83CC(var M: TMatrix; I, P1, P2: Integer; P3: Single); begin end;
procedure TMat.V0; begin end;
procedure TMat.V1; begin end;
procedure TMat.V2; begin end;
procedure TMat.V3; begin end;
procedure TMat.V4; begin end;
procedure TMat.V5; begin end;
procedure TMat.V6; begin end;
procedure TMat.V7; begin end;
procedure TMat.V8; begin end;
procedure TMat.V9; begin end;
procedure TMat.V10; begin end;
procedure TMat.V11; begin end;
procedure TMat.V12; begin end;
procedure TMat.V13; begin end;
procedure TMat.V14; begin end;
procedure TMat.V15; begin end;
procedure TMat.V16; begin end;
procedure TMat.V17; begin end;
procedure TMat.V18; begin end;
procedure TMat.V19; begin end;
procedure TMat.V20; begin end;
procedure TMat.V21; begin end;
procedure TMat.V22; begin end;
procedure TMat.V23; begin end;
procedure TMat.V24; begin end;
function TMat.V25(I: Integer): Integer; begin Result := 0; end;
function TO64.dep_0088F1A0: TMat; begin Result := nil; end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
function dep_0040BC58(Size: Cardinal): Pointer; begin Result := nil; end;
procedure dep_004AFCCC(A: Integer); stdcall; begin end;
procedure dep_004AFCC4(A: Integer); stdcall; begin end;
procedure dep_004AFEB4(A, B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFE2C(A, B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFB74(A, B, C: Integer); stdcall; begin end;
procedure dep_004AFB84(A, B, C: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(A: Integer); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure dep_004AFD84(A, B: Integer); stdcall; begin end;
procedure TS.sub_005034D8(P1, P2: Integer; P3: Single; Opt: TOpt);
var
  L8: TL14;
  Vtx, Nrm, Col: PV3Arr;
  VN, VT, VC: PIntArr;
  D90, D94, D98: PV3Arr;
  Cnt: Single;
  MaxB: Integer;
  I, J: Integer;
  Wts, Bones: TVector;
begin
  if Opt.F64.dep_0088F1A0 = nil then Exit;
  if not Opt.F64.dep_0088F1A0.F30 then Exit;
  if Opt.F64.F10C >= 0 then
    FD4 := Opt.F64.F10C
  else if FD4 < 0 then
    FD4 := Opt.F64.dep_0088F1A0.V25(FD8);
  if FD4 = -1 then Exit;
  if FA4 = nil then
    FA4 := dep_0040BC58(F60.FC shl 6);
  for I := F60.FC - 1 downto 0 do
    F60.dep_004F83CC(FA4[I], I, P1, P2, P3);
  dep_00902464(FD4, F60.FC, 0, FA4);
  if FBC then begin
    if not Opt.F102 then begin
      if (FC0 = nil) or (FC0.F8 = 0) then begin
        if FC0 = nil then FC0 := dep_004BF33C.dep_004C05A4;
        FC0.dep_004C06C0;
        dep_004AFD84(FC0.F8, $1300);
      end else begin
        dep_004AFC7C(FC0.F8);
        FEC := -1;
        FF0 := -1;
        FF4 := Opt.F102;
        Inc(dep_008F5C84);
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
        FEC := -1;
        FF0 := -1;
        FF4 := Opt.F102;
        Inc(dep_008F5C84);
        Inc(dep_008F5C88, F60.FC);
        Exit;
      end;
    end;
  end;
  MaxB := F70;
  if MaxB > 4 then MaxB := 4;
  L8 := F40.dep_00509074(0);
  VC := L8.F1C.F24;
  if L8.F24.F8 > 0 then VN := L8.F24.F24 else VN := VC;
  if L8.F28.F8 > 0 then VT := L8.F28.F24 else VT := VC;
  if ((F90.F8 <> L8.F1C.F8) or FBC) and F46 then begin
    FEC := -1;
    if FBC then begin
      F90.dep_004A95B4(L8.F1C.F8 + 3);
      F94.dep_004A95B4(L8.F1C.F8 + 3);
      F98.dep_004A95B4(L8.F1C.F8 + 3);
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
      F90.dep_004A95B4(L8.F1C.F8);
      F94.dep_004A95B4(L8.F1C.F8);
      F98.dep_004A95B4(L8.F1C.F8);
    end;
    Vtx := FC.F24;
    Nrm := F10.F24;
    Col := F34.F24;
    D90 := F90.F24;
    D94 := F94.F24;
    D98 := F98.F24;
    for I := L8.F1C.F8 - 1 downto 0 do begin
      D98[I] := Col[VT[I]];
      D94[I] := Nrm[VN[I]];
      D90[I] := Vtx[VC[I]];
    end;
  end;
  if (FDC = nil) and F46 then begin
    if FDC = nil then FDC := dep_0040BC58(F90.F8 shl 4);
    if FE4 = nil then FE4 := dep_0040BC58(F90.F8 shl 4);
    if FBC then begin
      FDC[F90.F8 - 3] := dep_008F4B04;
      FE4[F90.F8 - 3] := dep_008F4B04;
      FDC[F90.F8 - 2] := dep_008F4B04;
      FE4[F90.F8 - 2] := dep_008F4B04;
      FDC[F90.F8 - 1] := dep_008F4B04;
      FE4[F90.F8 - 1] := dep_008F4B04;
    end;
    for I := L8.F1C.F8 - 1 downto 0 do begin
      Cnt := 0;
      Wts := dep_008F4B04;
      Bones := dep_008F4B04;
      for J := 0 to MaxB - 1 do
        with F64[VC[I]][J] do begin
          if W = 0 then Break;
          Wts[J] := W;
          Bones[J] := Idx;
          Cnt := Cnt + 1;
        end;
      FDC[I] := Wts;
      FE4[I] := Bones;
    end;
    if FE0 = nil then FE0 := dep_0040BC58(FC.F8 shl 4);
    if FE8 = nil then FE8 := dep_0040BC58(FC.F8 shl 4);
    for I := FC.F8 - 1 downto 0 do begin
      Cnt := 0;
      Wts := dep_008F4B04;
      Bones := dep_008F4B04;
      for J := 0 to MaxB - 1 do
        with F64[I][J] do begin
          if W = 0 then Break;
          Wts[J] := W;
          Bones[J] := Idx;
          Cnt := Cnt + 1;
        end;
      FE0[I] := Wts;
      FE8[I] := Bones;
    end;
  end;
  Vtx := FC.F24;
  Nrm := F10.F24;
  Col := F34.F24;
  D90 := F90.F24;
  D94 := F94.F24;
  D98 := F98.F24;
  if F46 then begin
    if not Opt.F102 then begin
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, D90);
      dep_004AFCCC($8075);
      dep_004AFD9C($1406, 0, D94);
      dep_00902174($84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(2, $1406, 12, D98);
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
      dep_004AFEB4(3, $1406, 0, Vtx);
      dep_00902174(FCC + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE0);
      dep_00902174(FD0 + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE8);
      dep_00902174($84C0);
      if dep_00901B84 then dep_009029A0(0, F80.F8);
      dep_004AFB84(4, L8.F1C.F8, $1405, VC);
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
    if not Opt.F102 then begin
      for I := 0 to L8.F1C.F8 - 1 do begin
        dep_004AFD94(@Nrm[VN[I]]);
        dep_00902E0C(@Col[VT[I]]);
        dep_004AFE9C(@Vtx[VC[I]]);
        Cnt := 0;
        Wts := dep_008F4B04;
        Bones := dep_008F4B04;
        for J := 0 to MaxB - 1 do
          with F64[VC[I]][J] do begin
            if W = 0 then Break;
            Wts[J] := W;
            Bones[J] := Idx;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @Wts);
        dep_009021E4(FD0 + $84C0, @Bones);
      end;
    end else
      for I := 0 to L8.F1C.F8 - 1 do begin
        dep_004AFE9C(@Vtx[VC[I]]);
        Cnt := 0;
        Wts := dep_008F4B04;
        Bones := dep_008F4B04;
        for J := 0 to MaxB - 1 do
          with F64[VC[I]][J] do begin
            if W = 0 then Break;
            Wts[J] := W;
            Bones[J] := Idx;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @Wts);
        dep_009021E4(FD0 + $84C0, @Bones);
      end;
    dep_004AFCD4;
  end;
  if FBC then dep_004AFCDC;
  FEC := -1;
  FF0 := -1;
  FF4 := Opt.F102;
  Inc(dep_008F5C84);
  Inc(dep_008F5C88, F60.FC);
end;
end.

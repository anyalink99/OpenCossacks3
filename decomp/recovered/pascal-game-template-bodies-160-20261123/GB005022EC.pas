unit GB005022EC;
{$G+}
interface
uses SysUtils, GC005022EC;
type
TAVA = array[0..0] of TAffineVector;
PAVA = ^TAVA;
TVA = array[0..0] of TVector;
PVA = ^TVA;
TIA = array[0..0] of Integer;
PIA = ^TIA;
TMA = array[0..0] of TMatrix;
PMA = ^TMA;
TRec8 = record A: Integer; W: Single; end;
TA8 = array[0..0] of TRec8;
PA8 = ^TA8;
TPA8 = array[0..0] of PA8;
PPA8 = ^TPA8;
TAL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  Pad1: array[0..$24-$C-1] of Byte;
  F24: PAVA;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004A9E64(I: Integer; const V: TAffineVector);
end;
TIL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  Pad1: array[0..$24-$C-1] of Byte;
  F24: PIA;
end;
TFG = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TIL;
  Pad1: array[0..$24-$20-1] of Byte;
  F24: TIL;
  F28: TIL;
end;
TFL = class(TObject)
  function dep_00509074(I: Integer): TFG;
end;
TBone = class(TObject)
  function dep_004F7CC8: PMA;
end;
TBL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004F8404(I: Integer): TBone;
end;
TC004BF33C = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Cardinal;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
end;
TSh = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  function dep_V64(X: Integer): Integer; virtual;
end;
TShA = class(TSh)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
end;
TRO = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Integer;
  function dep_0088F1A0: TShA;
end;
TOpt = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TRO;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TAL;
  F10: TAL;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: TAL;
  Pad2: array[0..$40-$38-1] of Byte;
  F40: TFL;
  Pad3: array[0..$46-$44-1] of Byte;
  F46: Boolean;
  Pad4: array[0..$50-$47-1] of Byte;
  F50: Integer;
  F54: Integer;
  Pad5: array[0..$60-$58-1] of Byte;
  F60: TBL;
  F64: PPA8;
  Pad6: array[0..$70-$68-1] of Byte;
  F70: Integer;
  Pad7: array[0..$80-$74-1] of Byte;
  F80: TAL;
  Pad8: array[0..$90-$84-1] of Byte;
  F90: TAL;
  F94: TAL;
  F98: TAL;
  F9C: TAL;
  FA0: TAL;
  FA4: PMA;
  Pad9: array[0..$BC-$A8-1] of Byte;
  FBC: Boolean;
  PadA: array[0..$C4-$BD-1] of Byte;
  FC4: TC004BF33C;
  FC8: TC004BF33C;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: PVA;
  FE0: PVA;
  FE4: PVA;
  FE8: PVA;
  FEC: Integer;
  FF0: Integer;
  FF4: Boolean;
  function dep_004F93D8: TAL;
  function dep_004F93F0: TAL;
  procedure sub_005022EC(P1: Integer; Rci: TOpt; B: Boolean);
end;
procedure dep_004AFB74(Mode: Cardinal; First, Count: Integer); stdcall;
procedure dep_004AFB84(Mode: Cardinal; Count: Integer; Typ: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFC7C(L: Cardinal); stdcall;
procedure dep_004AFCC4(C: Cardinal); stdcall;
procedure dep_004AFCCC(C: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFD84(L: Cardinal; Mode: Cardinal); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFD9C(Typ: Cardinal; Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFE2C(Size: Integer; Typ: Cardinal; Stride: Integer; P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFEB4(Size: Integer; Typ: Cardinal; Stride: Integer; P: Pointer); stdcall;
var dep_008F5C80: Integer;
    dep_008F5C88: Integer;
implementation
{$R-}
procedure TAL.dep_004A95B4(N: Integer); begin end;
procedure TAL.dep_004A9E64(I: Integer; const V: TAffineVector); begin end;
function TFL.dep_00509074(I: Integer): TFG; begin Result := nil; end;
function TBone.dep_004F7CC8: PMA; begin Result := nil; end;
function TBL.dep_004F8404(I: Integer): TBone; begin Result := nil; end;
constructor TC004BF33C.dep_004C05A4; begin end;
procedure TC004BF33C.dep_004C06C0; begin end;
procedure TSh.V00; begin end;
procedure TSh.V04; begin end;
procedure TSh.V08; begin end;
procedure TSh.V0C; begin end;
procedure TSh.V10; begin end;
procedure TSh.V14; begin end;
procedure TSh.V18; begin end;
procedure TSh.V1C; begin end;
procedure TSh.V20; begin end;
procedure TSh.V24; begin end;
procedure TSh.V28; begin end;
procedure TSh.V2C; begin end;
procedure TSh.V30; begin end;
procedure TSh.V34; begin end;
procedure TSh.V38; begin end;
procedure TSh.V3C; begin end;
procedure TSh.V40; begin end;
procedure TSh.V44; begin end;
procedure TSh.V48; begin end;
procedure TSh.V4C; begin end;
procedure TSh.V50; begin end;
procedure TSh.V54; begin end;
procedure TSh.V58; begin end;
procedure TSh.V5C; begin end;
procedure TSh.V60; begin end;
function TSh.dep_V64(X: Integer): Integer; begin Result := 0; end;
function TRO.dep_0088F1A0: TShA; begin Result := nil; end;
function TX.dep_004F93D8: TAL; begin Result := nil; end;
function TX.dep_004F93F0: TAL; begin Result := nil; end;
procedure dep_004AFB74(Mode: Cardinal; First, Count: Integer); stdcall; begin end;
procedure dep_004AFB84(Mode: Cardinal; Count: Integer; Typ: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFC7C(L: Cardinal); stdcall; begin end;
procedure dep_004AFCC4(C: Cardinal); stdcall; begin end;
procedure dep_004AFCCC(C: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFD84(L: Cardinal; Mode: Cardinal); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFD9C(Typ: Cardinal; Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFE2C(Size: Integer; Typ: Cardinal; Stride: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFEB4(Size: Integer; Typ: Cardinal; Stride: Integer; P: Pointer); stdcall; begin end;
procedure TX.sub_005022EC(P1: Integer; Rci: TOpt; B: Boolean);
var FG: TFG; VL, NL, T1, T2, TL: PAVA; NI, TI, IL: PIA; OV, ON, OT1, OT2, OT: PAVA; Cnt: Single; NB: Integer;
  I, J: Integer; Wt, Bn: TVector;
begin
  if not B then begin
    if Rci.F64.dep_0088F1A0 = nil then Exit;
    if not Rci.F64.dep_0088F1A0.F30 then Exit;
    if Rci.F64.F10C >= 0 then
      FD4 := Rci.F64.F10C
    else if FD4 < 0 then
      FD4 := Rci.F64.dep_0088F1A0.dep_V64(FD8);
    if FD4 = -1 then Exit;
    if Rci.F102 <> FF4 then FEC := -1;
    if FA4 = nil then FA4 := AllocMem(F60.FC shl 6);
    if FEC <> P1 then
      for I := F60.FC - 1 downto 0 do
        FA4[I] := F60.dep_004F8404(I).dep_004F7CC8[P1];
    dep_00902464(FD4, F60.FC, False, FA4);
  end else begin
    if FA4 = nil then FA4 := AllocMem(F60.FC shl 6);
    for I := F60.FC - 1 downto 0 do
      FA4[I] := F60.dep_004F8404(I).dep_004F7CC8[P1];
  end;
  if FBC then begin
    if not Rci.F102 then begin
      if (FC4 = nil) or (FC4.F8 = 0) then begin
        if FC4 = nil then FC4 := TC004BF33C.dep_004C05A4;
        FC4.dep_004C06C0;
        dep_004AFD84(FC4.F8, $1300);
      end else begin
        dep_004AFC7C(FC4.F8);
        FEC := P1;
        FF0 := -1;
        FF4 := Rci.F102;
        Inc(dep_008F5C80);
        Inc(dep_008F5C88, F60.FC);
        Exit;
      end;
    end else begin
      if (FC8 = nil) or (FC8.F8 = 0) then begin
        if FC8 = nil then FC8 := TC004BF33C.dep_004C05A4;
        FC8.dep_004C06C0;
        dep_004AFD84(FC8.F8, $1300);
      end else begin
        dep_004AFC7C(FC8.F8);
        FEC := P1;
        FF0 := -1;
        FF4 := Rci.F102;
        Inc(dep_008F5C80);
        Inc(dep_008F5C88, F60.FC);
        Exit;
      end;
    end;
  end;
  NB := F70;
  if NB > 4 then NB := 4;
  FG := F40.dep_00509074(0);
  IL := FG.F1C.F24;
  if FG.F24.F8 > 0 then NI := FG.F24.F24 else NI := IL;
  if FG.F28.F8 > 0 then TI := FG.F28.F24 else TI := IL;
  if ((F90.F8 <> FG.F1C.F8) or FBC) and F46 then begin
    FEC := -1;
    if FBC then begin
      F90.dep_004A95B4(FG.F1C.F8 + 3);
      F94.dep_004A95B4(FG.F1C.F8 + 3);
      F98.dep_004A95B4(FG.F1C.F8 + 3);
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
      F90.dep_004A95B4(FG.F1C.F8);
      F94.dep_004A95B4(FG.F1C.F8);
      F98.dep_004A95B4(FG.F1C.F8);
    end;
    VL := FC.F24;
    NL := F10.F24;
    TL := F34.F24;
    OV := F90.F24;
    ON := F94.F24;
    OT := F98.F24;
    for I := FG.F1C.F8 - 1 downto 0 do begin
      OT[I] := TL[TI[I]];
      ON[I] := NL[NI[I]];
      OV[I] := VL[IL[I]];
    end;
  end;
  if ((F9C.F8 <> FG.F1C.F8) or FBC) and F46 then begin
    FEC := -1;
    if FBC then begin
      F9C.dep_004A95B4(FG.F1C.F8 + 3);
      FA0.dep_004A95B4(FG.F1C.F8 + 3);
      F9C.dep_004A9E64(F9C.F8 - 3, dep_008F4A68);
      F9C.dep_004A9E64(F9C.F8 - 2, dep_008F4A68);
      F9C.dep_004A9E64(F9C.F8 - 1, dep_008F4A68);
      FA0.dep_004A9E64(F9C.F8 - 3, dep_008F4A68);
      FA0.dep_004A9E64(F9C.F8 - 2, dep_008F4A68);
      FA0.dep_004A9E64(F9C.F8 - 1, dep_008F4A68);
    end else begin
      F9C.dep_004A95B4(FG.F1C.F8);
      FA0.dep_004A95B4(FG.F1C.F8);
    end;
    OT1 := F9C.F24;
    OT2 := FA0.F24;
    T1 := dep_004F93D8.F24;
    T2 := dep_004F93F0.F24;
    for I := FG.F1C.F8 - 1 downto 0 do begin
      OT1[I] := T1[IL[I]];
      OT2[I] := T2[IL[I]];
    end;
  end;
  if (FDC = nil) and F46 then begin
    if FDC = nil then FDC := AllocMem(F90.F8 shl 4);
    if FE4 = nil then FE4 := AllocMem(F90.F8 shl 4);
    if FBC then begin
      FDC[F90.F8 - 3] := dep_008F4B04;
      FE4[F90.F8 - 3] := dep_008F4B04;
      FDC[F90.F8 - 2] := dep_008F4B04;
      FE4[F90.F8 - 2] := dep_008F4B04;
      FDC[F90.F8 - 1] := dep_008F4B04;
      FE4[F90.F8 - 1] := dep_008F4B04;
    end;
    for I := FG.F1C.F8 - 1 downto 0 do begin
      Cnt := 0;
      Wt := dep_008F4B04;
      Bn := dep_008F4B04;
      for J := 0 to NB - 1 do
        with F64[IL[I]][J] do begin
          if W = 0 then Break;
          Wt[J] := W;
          Bn[J] := A;
          Cnt := Cnt + 1;
        end;
      FDC[I] := Wt;
      FE4[I] := Bn;
    end;
    if FE0 = nil then FE0 := AllocMem(FC.F8 shl 4);
    if FE8 = nil then FE8 := AllocMem(FC.F8 shl 4);
    for I := FC.F8 - 1 downto 0 do begin
      Cnt := 0;
      Wt := dep_008F4B04;
      Bn := dep_008F4B04;
      for J := 0 to NB - 1 do
        with F64[I][J] do begin
          if W = 0 then Break;
          Wt[J] := W;
          Bn[J] := A;
          Cnt := Cnt + 1;
        end;
      FE0[I] := Wt;
      FE8[I] := Bn;
    end;
  end;
  VL := FC.F24;
  NL := F10.F24;
  T1 := dep_004F93D8.F24;
  T2 := dep_004F93F0.F24;
  TL := F34.F24;
  OV := F90.F24;
  ON := F94.F24;
  OT1 := F9C.F24;
  OT2 := FA0.F24;
  OT := F98.F24;
  if F46 then begin
    if not Rci.F102 then begin
      dep_004AFCCC($8074);
      dep_004AFEB4(3, $1406, 0, OV);
      dep_004AFCCC($8075);
      dep_004AFD9C($1406, 0, ON);
      dep_00902174($84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(2, $1406, 12, OT);
      dep_00902174(FCC + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FDC);
      dep_00902174(FD0 + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE4);
      dep_00902174(F50 + $84C0);
      dep_004AFE2C(3, $1406, 12, OT1);
      dep_004AFCCC($8078);
      dep_00902174(F54 + $84C0);
      dep_004AFE2C(3, $1406, 12, OT2);
      dep_004AFCCC($8078);
      dep_00902174($84C0);
      if dep_00901B84 then dep_009029A0(0, F90.F8);
      dep_004AFB74(4, 0, F90.F8);
      if dep_00901B84 then dep_009029A4;
      dep_00902174(F54 + $84C0);
      dep_004AFCC4($8078);
      dep_00902174(F50 + $84C0);
      dep_004AFCC4($8078);
      dep_00902174($84C0);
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
      dep_004AFEB4(3, $1406, 0, VL);
      dep_00902174(FCC + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE0);
      dep_00902174(FD0 + $84C0);
      dep_004AFCCC($8078);
      dep_004AFE2C(4, $1406, 0, FE8);
      dep_00902174($84C0);
      if dep_00901B84 then dep_009029A0(0, F80.F8);
      dep_004AFB84(4, FG.F1C.F8, $1405, IL);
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
    if not Rci.F102 then begin
      for I := 0 to FG.F1C.F8 - 1 do begin
        dep_004AFD94(@NL[NI[I]]);
        dep_00902E0C(@TL[TI[I]]);
        dep_004AFE9C(@VL[IL[I]]);
        dep_009021C4(F50 + $84C0, @T1[IL[I]]);
        dep_009021C4(F54 + $84C0, @T2[IL[I]]);
        Cnt := 0;
        Wt := dep_008F4B04;
        Bn := dep_008F4B04;
        for J := 0 to NB - 1 do
          with F64[IL[I]][J] do begin
            if W = 0 then Break;
            Wt[J] := W;
            Bn[J] := A;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @Wt);
        dep_009021E4(FD0 + $84C0, @Bn);
      end;
    end else
      for I := 0 to FG.F1C.F8 - 1 do begin
        dep_004AFE9C(@VL[IL[I]]);
        Cnt := 0;
        Wt := dep_008F4B04;
        Bn := dep_008F4B04;
        for J := 0 to NB - 1 do
          with F64[IL[I]][J] do begin
            if W = 0 then Break;
            Wt[J] := W;
            Bn[J] := A;
            Cnt := Cnt + 1;
          end;
        dep_009021E4(FCC + $84C0, @Wt);
        dep_009021E4(FD0 + $84C0, @Bn);
      end;
    dep_004AFCD4;
  end;
  if FBC then dep_004AFCDC;
  FEC := P1;
  FF0 := -1;
  FF4 := Rci.F102;
  Inc(dep_008F5C80);
  Inc(dep_008F5C88, F60.FC);
end;

end.

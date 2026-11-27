unit GB00582914;
interface
{$G+}
uses GC00582914;
type
TV3 = record X, Y, Z: Single; end;
PV3 = ^TV3;
TV4 = record X, Y, Z, W: Single; end;
TMS = array[0..15] of Single;
PMS = ^TMS;
TMD = array[0..15] of Double;
TVP = array[0..3] of Integer;
TGS = class(TObject)
  Pad0: array[0..$110-5] of Byte;
  F110: Integer;
  procedure dep_0088FAF8(C: Byte);
  procedure dep_0088FB14(C: Byte);
end;
TP = record
  Pad0: array[0..$8-1] of Byte;
  F8: TV3;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: TV3;
  Pad2: array[0..$3C-$24-1] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad3: array[0..$64-$44-1] of Byte;
  F64: TGS;
end;
TM50 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TMS;
  F68: TMS;
  Pad1: array[0..$B0-$A8-1] of Byte;
  FB0: TMS;
end;
TF5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TM50;
end;
TFX = class(TObject)
  Pad0: array[0..$23-5] of Byte;
  F23: Boolean;
  F24: Integer;
  procedure dep_004EC794(const P: TP);
  procedure dep_004ECB24(const P: TP);
end;
TD004C05A4 = class(TObject)
  F4: Integer;
  F8: Integer;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
  procedure dep_004C08D0;
  procedure dep_004C08EC;
  function dep_004C0900: Integer;
end;
TD004C05A4C = class of TD004C05A4;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TF5C;
  F60: Integer;
  F64: Boolean;
  Pad1: array[0..$A8-$65-1] of Byte;
  FA8: Single;
  FAC: Integer;
  FB0: Boolean;
  Pad2: array[0..$C0-$B1-1] of Byte;
  FC0: TFX;
  FC4: TFX;
  FC8: TFX;
  FCC: TFX;
  FD0: TFX;
  FD4: TFX;
  FD8: TFX;
  Pad3: array[0..$E8-$DC-1] of Byte;
  FE8: TFX;
  FEC: TD004C05A4;
  FF0: Integer;
  Pad4: array[0..$FC-$F4-1] of Byte;
  FFC: Single;
  F100: Single;
  Pad5: array[0..$11C-$104-1] of Byte;
  F11C: Single;
  F120: Single;
  F124: Single;
  F128: Single;
  F12C, F130, F134, F138, F13C, F140, F144, F148, F14C, F150, F154, F158: Single;
  F15C, F160, F164, F168, F16C, F170, F174, F178, F17C, F180, F184, F188: Single;
  F18C: Boolean;
  F18D: Boolean;
  function dep_004CA428: TV4;
  procedure sub_00582914(const P: TP);
end;
var dep_004BF448: TD004C05A4C;
var dep_008FC984: PMS;
var dep_008FC234: PBoolean;
var dep_008FCC98: PBoolean;
procedure dep_004A21A0(var D: TV3; const S: TV4);
procedure dep_004A2504(const A, B: TV3; var C: TV3);
function dep_004A2A08(const A, B: TV3): Single;
procedure dep_004A3D40(var D: TMD; const S: TMS);
procedure dep_004AFEEC(X, Y, Z: Double; M, J: Pointer; V: Pointer; A, B, C: Pointer); stdcall;
function dep_004A2188(X, Y, Z: Single): TV3;
function dep_004A22F4(X, Y, Z: Single): TV3;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD54(M: PMS); stdcall;
procedure dep_004AFB34(A, B, C, D: Integer); stdcall;
function dep_004BFA1C: Integer;
procedure dep_004AFB8C(A: Cardinal); stdcall;
procedure dep_004AFB6C(A: Cardinal); stdcall;
procedure dep_004AFBAC(A: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC6C(A: Cardinal); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFCD4; stdcall;
function dep_004A6A5C(S: Single): Integer;
procedure dep_004AFC24(X, Y, W, H: Integer; F, T: Cardinal; P: Pointer); stdcall;
procedure dep_004A35D4(var V: TV3; S: Single);
implementation
procedure TGS.dep_0088FAF8(C: Byte); begin end;
procedure TGS.dep_0088FB14(C: Byte); begin end;
procedure TFX.dep_004EC794(const P: TP); begin end;
procedure TFX.dep_004ECB24(const P: TP); begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
procedure TD004C05A4.dep_004C08D0; begin end;
procedure TD004C05A4.dep_004C08EC; begin end;
function TD004C05A4.dep_004C0900: Integer; begin Result := 0; end;
function TX.dep_004CA428: TV4; begin end;
procedure dep_004A21A0(var D: TV3; const S: TV4); begin end;
procedure dep_004A2504(const A, B: TV3; var C: TV3); begin end;
function dep_004A2A08(const A, B: TV3): Single; begin Result := 0; end;
procedure dep_004A3D40(var D: TMD; const S: TMS); begin end;
procedure dep_004AFEEC(X, Y, Z: Double; M, J: Pointer; V: Pointer; A, B, C: Pointer); stdcall; begin end;
function dep_004A2188(X, Y, Z: Single): TV3; begin end;
function dep_004A22F4(X, Y, Z: Single): TV3; begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD54(M: PMS); stdcall; begin end;
procedure dep_004AFB34(A, B, C, D: Integer); stdcall; begin end;
function dep_004BFA1C: Integer; begin Result := 0; end;
procedure dep_004AFB8C(A: Cardinal); stdcall; begin end;
procedure dep_004AFB6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFBAC(A: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure dep_004AFC24(X, Y, W, H: Integer; F, T: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004A35D4(var V: TV3; S: Single); begin end;
procedure TX.sub_00582914(const P: TP);
var LC: array[0..7] of Byte; L18: TV3; L19: Boolean; L20, L24: Single; L30, L38, L40: Double; L4C, L58, L64: TV3;
  LE8, L168: TMD; L1A8: TMS; LVP: TVP; L1C8: TV4; O, K: Integer;
  procedure dep_00582594;
  begin
    if P.F3C + LC[0] + Round(L18.X) = 0 then Exit;
  end;
  procedure dep_00582700(A, B, C: Single);
  begin
    if P.F3C = 0 then Exit;
  end;
  procedure dep_005827F0(A, B, C, D, E: Single);
  begin
    if P.F3C + Round(L18.X) = 0 then Exit;
  end;
  procedure dep_0058267C;
  begin
    if P.F3C + LC[0] + Round(L18.X) = 0 then Exit;
  end;
begin
  if not F64 then Exit;
  if P.F64.F110 = 1 then Exit;
  L1C8 := dep_004CA428;
  dep_004A21A0(L4C, L1C8);
  dep_004A2504(L4C, PV3(Integer(@P) + 8)^, L58);
  if dep_004A2A08(P.F18, L58) > 0 then begin
    dep_004A3D40(LE8, F5C.F50.F28);
    dep_004A3D40(L168, F5C.F50.F68);
    LVP[0] := 0;
    LVP[1] := 0;
    LVP[2] := P.F3C;
    LVP[3] := P.F40;
    dep_004AFEEC(L4C.X, L4C.Y, L4C.Z, @L168, @LE8, @LVP, @L30, @L38, @L40);
    L64 := dep_004A2188(L30, L38, L40);
    L18 := dep_004A22F4(L64.X - P.F3C / 2 + F124, L64.Y - P.F40 / 2 + F128, 0);
    F18D := True;
  end else begin
    F18D := False;
    F18C := False;
  end;
  if not F18D then Exit;
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD54(@F5C.F50.FB0);
  dep_004AFD74($1701);
  dep_004AFDCC;
  L1A8 := dep_008FC984^;
  L1A8[0] := 2 / P.F3C;
  L1A8[5] := 2 / P.F40;
  dep_004AFD54(@L1A8);
  if FB0 then begin
    if dep_008FC234^ or dep_008FCC98^ then begin
      F18C := True;
      dep_004AFB34(0, 0, 0, 0);
      P.F64.dep_0088FAF8(0);
      L19 := dep_008FCC98^;
      if L19 then begin
        if FEC = nil then FEC := dep_004BF448.dep_004C05A4;
        with FEC do
          if F8 = 0 then begin
            dep_004C06C0;
            Self.FEC.dep_004C08D0;
          end else if dep_004BFA1C = F4 then
            Self.FEC.dep_004C08D0
          else
            L19 := False;
      end;
      if not L19 then dep_004AFB8C($8165);
      P.F64.dep_0088FB14(3);
      dep_004AFC6C(7);
      dep_004AFE94(L18.X + 2, L18.Y, 1);
      dep_004AFE94(L18.X, L18.Y + 2, 1);
      dep_004AFE94(L18.X - 2, L18.Y, 1);
      dep_004AFE94(L18.X, L18.Y - 2, 1);
      dep_004AFCD4;
      P.F64.dep_0088FB14(2);
      if L19 then begin
        FEC.dep_004C08EC;
        F18C := FEC.dep_004C0900 <> 0;
      end else begin
        dep_004AFB6C($8165);
        dep_004AFBAC($8166, @F18C);
      end;
      P.F64.dep_0088FAF8(1);
      dep_004AFB34(-1, -1, -1, -1);
    end else begin
      dep_004AFC24(dep_004A6A5C(L64.X), P.F40 - dep_004A6A5C(P.F40 - L64.Y), 1, 1, $1902, $1406, @L20);
      F18C := L20 >= 1;
    end;
  end else
    F18C := True;
  if FA8 > 0 then begin
    O := dep_008F2008;
    dep_008F2008 := FF0;
    dep_00582594;
    dep_004AFDCC;
    dep_004AFE74(L18.X, L18.Y, L18.Z);
    if not FE8.F23 and (FE8.F24 <> 0) then dep_00582700(FA8, FFC, F100);
    dep_004AFDBC;
    if not FC0.F23 and (FC0.F24 <> 0) then begin
      dep_004AFDCC;
      FC0.dep_004EC794(P);
      for K := 1 to FAC do begin
        L24 := Random * 2 - 1;
        L4C := L18;
        if L24 < 0 then dep_004A35D4(L4C, L24)
        else dep_004A35D4(L4C, 0.8 * L24);
        dep_004AFDCC;
        dep_004AFE74(L4C.X, L4C.Y, L4C.Z);
        L24 := Random * 0.5 + 0.1;
        dep_004AFC6C(7);
        dep_004AFDFC(0, 0);
        dep_004AFE94(-FA8 * L24 * F11C, -FA8 * L24 * F120, 0);
        dep_004AFDFC(1, 0);
        dep_004AFE94(FA8 * L24 * F11C, -FA8 * L24 * F120, 0);
        dep_004AFDFC(1, 1);
        dep_004AFE94(FA8 * L24 * F11C, FA8 * L24 * F120, 0);
        dep_004AFDFC(0, 1);
        dep_004AFE94(-FA8 * L24 * F11C, FA8 * L24 * F120, 0);
        dep_004AFCD4;
        dep_004AFDBC;
      end;
      FC0.dep_004ECB24(P);
      dep_004AFDBC;
    end;
    if not FC4.F23 and (FC4.F24 <> 0) then dep_005827F0(FA8, F12C, F130, F134, F138);
    if not FC8.F23 and (FC8.F24 <> 0) then dep_005827F0(FA8, F13C, F140, F144, F148);
    if not FCC.F23 and (FCC.F24 <> 0) then dep_005827F0(FA8, F14C, F150, F154, F158);
    if not FD0.F23 and (FD0.F24 <> 0) then dep_005827F0(FA8, F15C, F160, F164, F168);
    if not FD4.F23 and (FD4.F24 <> 0) then dep_005827F0(FA8, F16C, F170, F174, F178);
    if not FD8.F23 and (FD8.F24 <> 0) then dep_005827F0(FA8, F17C, F180, F184, F188);
    dep_0058267C;
    dep_008F2008 := O;
  end;
  dep_004AFD74($1701);
  dep_004AFDBC;
  dep_004AFD74($1700);
  dep_004AFDBC;
end;
end.

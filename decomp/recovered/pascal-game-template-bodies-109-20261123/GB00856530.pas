unit GB00856530;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TMat = array[0..15] of Single;
PMat = ^TMat;
TGLP = procedure(A: Integer); stdcall;
TG = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: Byte;
  Pad1: Byte;
  F8E: Byte;
  Pad2: array[0..$108-$8F-1] of Byte;
  F108: Byte;
  procedure dep_0088F040(B: Byte);
  function dep_0088FD34(A: Integer): Integer;
  procedure dep_0088F8A8(A, B, C: Integer);
  function dep_0088F750(N: Integer): TV4;
  function dep_0088F764(N: Integer): TV4;
  function dep_0088F778(N: Integer): TV4;
  function dep_0088F78C(N: Integer): TV4;
  function dep_0088F7B4(N: Integer): Integer;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F4EC(A: Integer; const B: TV4; const E: TV4; D: Integer; C: Integer);
end;
TP1 = packed record
  Pad0: array[0..$48-1] of Byte;
  F48: TObject;
  Pad1: array[0..$64-$4C-1] of Byte;
  F64: TG;
end;
TR24 = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  class function C12: Integer; virtual; abstract;
end;
TR = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TR24;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  function V5: Integer; virtual; abstract;
end;
TQ18 = class(TObject)
  function dep_004EF158: TR;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ18;
end;
TW8 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TL50 = class(TObject)
  procedure dep_004C0F5C;
end;
TL80 = class(TObject)
  procedure dep_004EEC6C(const P: TP1);
end;
TL198 = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: TL80;
  procedure dep_004F00DC(const P: TP1);
end;
TL180 = class(TObject)
  procedure dep_00545880;
end;
TLEC = class(TObject)
  function dep_0081C014: Boolean;
  function dep_0081EA54: Integer;
  function dep_0081EA4C: Integer;
  function dep_0081EA68: Integer;
end;
TLV = class(TObject)
  procedure dep_0085A694(A: Integer);
end;
TLF0 = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15(const P: TP1; O: TObject); virtual; abstract;
  function dep_0085AF44(A: Integer): Boolean;
  function dep_0085AF74(A: Integer): TLV;
  procedure dep_0085B184(A: Integer);
end;
TLF4 = class(TObject)
  procedure dep_00854054(const P: TP1; O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW8;
  F50: TL50;
  Pad1: Byte;
  F55: Boolean;
  Pad2: array[0..$68-$56-1] of Byte;
  F68: TV4;
  F78: TV4;
  Pad3: array[0..$C8-$88-1] of Byte;
  FC8: Double;
  Pad4: array[0..$D8-$D0-1] of Byte;
  FD8: Integer;
  FDC: Integer;
  FE0: TW8;
  Pad5: array[0..$EC-$E4-1] of Byte;
  FEC: TLEC;
  FF0: TLF0;
  FF4: TLF4;
  FF8: Integer;
  FFC: Integer;
  Pad6: array[0..$108-$100-1] of Byte;
  F108, F10C, F110, F114, F118, F11C, F120, F124: Single;
  Pad7: array[0..$160-$128-1] of Byte;
  F160: TQ;
  F164: TQ;
  Pad8: array[0..$180-$168-1] of Byte;
  F180: TL180;
  F184: Boolean;
  Pad9: array[0..2] of Byte;
  F188: Integer;
  F18C: Integer;
  F190: Boolean;
  F191: Boolean;
  Pad10: array[0..1] of Byte;
  F194: Integer;
  F198: TL198;
  Pad11: array[0..$1A4-$19C-1] of Byte;
  F1A4: Boolean;
  Pad12: array[0..2] of Byte;
  F1A8: Integer;
  Pad13: array[0..$1AE-$1AC-1] of Byte;
  F1AE: Boolean;
  F1AF: Boolean;
  Pad14: array[0..$1B8-$1B0-1] of Byte;
  F1B8, F1C8, F1D8, F1E8, F1F8, F208, F218, F228: TV4;
  F238: Integer;
  F23C: Integer;
  procedure dep_00855B38;
  function dep_00855FD8: Integer;
  function dep_00855FE0: Boolean;
  function dep_0085600C: Boolean;
  procedure dep_0085756C(const P: TP1);
  procedure dep_0085787C(const P: TP1);
  procedure sub_00856530(var P1: TP1);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(P: Pointer); stdcall;
var
  dep_008FC6B8: ^Boolean;
  dep_008FC87C: ^Integer;
  dep_008FC984: PMat;
  dep_008FC9DC: Integer;

implementation
procedure TG.dep_0088F040(B: Byte); begin end;
function TG.dep_0088FD34(A: Integer): Integer; begin Result := 0; end;
procedure TG.dep_0088F8A8(A, B, C: Integer); begin end;
function TG.dep_0088F750(N: Integer): TV4; begin end;
function TG.dep_0088F764(N: Integer): TV4; begin end;
function TG.dep_0088F778(N: Integer): TV4; begin end;
function TG.dep_0088F78C(N: Integer): TV4; begin end;
function TG.dep_0088F7B4(N: Integer): Integer; begin Result := 0; end;
procedure TG.dep_0088EFE8(B: Byte); begin end;
procedure TG.dep_0088F4EC(A: Integer; const B: TV4; const E: TV4; D: Integer; C: Integer); begin end;
function TQ18.dep_004EF158: TR; begin Result := nil; end;
procedure TL50.dep_004C0F5C; begin end;
procedure TL80.dep_004EEC6C(const P: TP1); begin end;
procedure TL198.dep_004F00DC(const P: TP1); begin end;
procedure TL180.dep_00545880; begin end;
function TLEC.dep_0081C014: Boolean; begin Result := False; end;
function TLEC.dep_0081EA54: Integer; begin Result := 0; end;
function TLEC.dep_0081EA4C: Integer; begin Result := 0; end;
function TLEC.dep_0081EA68: Integer; begin Result := 0; end;
procedure TLV.dep_0085A694(A: Integer); begin end;
function TLF0.dep_0085AF44(A: Integer): Boolean; begin Result := False; end;
function TLF0.dep_0085AF74(A: Integer): TLV; begin Result := nil; end;
procedure TLF0.dep_0085B184(A: Integer); begin end;
procedure TLF4.dep_00854054(const P: TP1; O: TObject); begin end;
procedure TX.dep_00855B38; begin end;
function TX.dep_00855FD8: Integer; begin Result := 0; end;
function TX.dep_00855FE0: Boolean; begin Result := False; end;
function TX.dep_0085600C: Boolean; begin Result := False; end;
procedure TX.dep_0085756C(const P: TP1); begin end;
procedure TX.dep_0085787C(const P: TP1); begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(P: Pointer); stdcall; begin end;

procedure TX.sub_00856530(var P1: TP1);
var
  V: TLV;
  M1, M2: TMat;
begin
  if F184 and dep_008FC6B8^ then
  begin
    F1AF := (P1.F64.F8E and $10) <> 0;
    if dep_0085600C and FF0.dep_0085AF44(F188) then
    begin
      V := FF0.dep_0085AF74(F188);
      FF0.dep_0085B184(F188);
      FF0.V15(P1, Self);
      if F190 then
      begin
        FF4.dep_00854054(P1, Self);
        if (V <> nil) and ((P1.F64.F108 and 8) <> 0) then
          V.dep_0085A694(F18C);
      end;
    end;
    if F198 <> nil then
    begin
      P1.F48 := F198;
      F198.dep_004F00DC(P1);
      if (P1.F64.F108 and 4) <> 0 then
        F198.F80.dep_004EEC6C(P1);
    end;
    if F191 and F55 and dep_00855FE0 and (F4C <> nil) and (F4C.F8 <> 0) then
    begin
      TGLP(dep_008FC87C^ + 0)(F194 + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(dep_00855FD8));
      P1.F64.dep_0088F8A8(F194, dep_00855FD8, F4C.F8);
      dep_004AFD74($1702);
      dep_004AFDCC;
      dep_0085756C(P1);
      dep_004AFD74($1700);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    if F1A4 then
    begin
      TGLP(dep_008FC87C^ + 0)(F1A8 + $84C0);
      dep_004AFD74($1702);
      dep_004AFDCC;
      dep_0085756C(P1);
      dep_004AFD74($1700);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    if (FE0 <> nil) and (FE0.F8 <> 0) then
    begin
      TGLP(dep_008FC87C^ + 0)(FDC + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(FD8));
      P1.F64.dep_0088F8A8(FDC, FD8, FE0.F8);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    if (FEC <> nil) and FEC.dep_0081C014 and (FEC.dep_0081EA54 <> 0) then
    begin
      TGLP(dep_008FC87C^ + 0)(FEC.dep_0081EA4C + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(FEC.dep_0081EA68));
      P1.F64.dep_0088F8A8(FEC.dep_0081EA4C, FEC.dep_0081EA68, FEC.dep_0081EA54);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
  end
  else if dep_0085600C and dep_008FC6B8^ then
  begin
    F1AF := (P1.F64.F8E and $10) <> 0;
    if F50 = nil then
      dep_00855B38;
    F50.dep_004C0F5C;
    FF4.dep_00854054(P1, Self);
    if F160 <> nil then
    begin
      TGLP(dep_008FC87C^ + 0)(FFC + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(F160.F18.dep_004EF158.F24.C12));
      P1.F64.dep_0088F8A8(FFC, F160.F18.dep_004EF158.F24.C12, F160.F18.dep_004EF158.V5);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    if F55 and dep_00855FE0 and (F4C <> nil) and (F4C.F8 <> 0) then
    begin
      TGLP(dep_008FC87C^ + 0)(FF8 + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(dep_00855FD8));
      P1.F64.dep_0088F8A8(FF8, dep_00855FD8, F4C.F8);
      dep_004AFD74($1702);
      dep_004AFDCC;
      dep_0085756C(P1);
      dep_004AFD74($1700);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    if (FE0 <> nil) and (FE0.F8 <> 0) then
    begin
      TGLP(dep_008FC87C^ + 0)(FDC + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(FD8));
      P1.F64.dep_0088F8A8(FDC, FD8, FE0.F8);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    if (FEC <> nil) and FEC.dep_0081C014 and (FEC.dep_0081EA54 <> 0) then
    begin
      TGLP(dep_008FC87C^ + 0)(FEC.dep_0081EA4C + $84C0);
      P1.F64.dep_0088F040(P1.F64.dep_0088FD34(FEC.dep_0081EA68));
      P1.F64.dep_0088F8A8(FEC.dep_0081EA4C, FEC.dep_0081EA68, FEC.dep_0081EA54);
      TGLP(dep_008FC87C^ + 0)($84C0);
    end;
    dep_0085787C(P1);
  end
  else if F164 <> nil then
  begin
    F1AF := (P1.F64.F8E and $10) <> 0;
    F1AE := (P1.F64.F8C and $10) <> 0;
    F1B8 := P1.F64.dep_0088F750($404);
    F1C8 := P1.F64.dep_0088F764($404);
    F1D8 := P1.F64.dep_0088F778($404);
    F1E8 := P1.F64.dep_0088F78C($404);
    F1F8 := P1.F64.dep_0088F750($405);
    F208 := P1.F64.dep_0088F764($405);
    F218 := P1.F64.dep_0088F778($405);
    F228 := P1.F64.dep_0088F78C($405);
    F238 := P1.F64.dep_0088F7B4($404);
    F23C := P1.F64.dep_0088F7B4($405);
    P1.F64.dep_0088F040($14);
    P1.F64.dep_0088F8A8(0, $DE1, F164.F18.dep_004EF158.V5);
    dep_004AFD74($1702);
    dep_004AFDCC;
    M1 := dep_008FC984^;
    M1[0] := F108;
    M1[5] := F10C;
    M1[12] := FC8 * F110;
    M1[13] := FC8 * F114;
    dep_004AFD54(@M1);
    dep_004AFD74($1700);
    if dep_008FC6B8^ then
    begin
      TGLP(dep_008FC87C^ + 0)($84C1);
      P1.F64.dep_0088F040($14);
      P1.F64.dep_0088F8A8(1, $DE1, F164.F18.dep_004EF158.V5);
      dep_004AFD74($1702);
      dep_004AFDCC;
      M2 := dep_008FC984^;
      M2[0] := F118;
      M2[5] := F11C;
      M2[12] := FC8 * F120;
      M2[13] := FC8 * F124;
      dep_004AFD54(@M2);
      dep_004AFD74($1700);
      TGLP(dep_008FC87C^ + 0)($84C0);
      F180.dep_00545880;
    end;
    dep_0085787C(P1);
    P1.F64.dep_0088EFE8(4);
    P1.F64.dep_0088F4EC(dep_008FC9DC + 0, F68, F78, dep_008FC9DC, $40);
  end;
end;
end.

unit GB0055F5B0;
interface
type
TR16 = record A, B, C, D: Single; end;
TV3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
TBS = set of 0..31;
TSet16 = set of 0..15;
TBtn = class(TObject)
  procedure v00; virtual; abstract;
  procedure v01; virtual; abstract;
  procedure v02; virtual; abstract;
  procedure v03; virtual; abstract;
  procedure v04; virtual; abstract;
  procedure v05; virtual; abstract;
  procedure v06; virtual; abstract;
  procedure v07; virtual; abstract;
  procedure v08; virtual; abstract;
  procedure v09; virtual; abstract;
  function v10: Boolean; virtual; abstract;
  function dep_004C00DC: Boolean;
  procedure dep_004C00E4(B: Boolean);
end;
TO11C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR16;
  procedure dep_004E9A90(const R: TR16);
  function dep_004E9BEC: Integer;
end;
TF50 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TBtn;
  Pad1: array[0..$110-$24-1] of Byte;
  F110: Byte;
  F111: Byte;
  F112: Byte;
  F113: Byte;
  F114: Integer;
  Pad2: array[0..$11C-$118-1] of Byte;
  F11C: TO11C;
  F120: Word;
  F122: Byte;
  F123: TSet16;
  F125: Byte;
end;
TF30 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
  Pad1: array[0..$20-$1D-1] of Byte;
  F20: TBtn;
  Pad2: array[0..$11C-$24-1] of Byte;
  F11C: TO11C;
  procedure dep_004D274C(I: Integer);
  procedure dep_004D27B4(S: TSet16);
  procedure dep_004D27F0(B: Byte);
  procedure dep_004D2800(B: Byte);
  procedure dep_004D285C(B: Byte);
end;
TF60 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TF30;
  procedure dep_004D2C60;
end;
TOB = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR16;
end;
TOA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TR16;
end;
TE = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TOA;
  Pad1: array[0..$C0-$A8-1] of Byte;
  FC0: TOB;
  FC4: TOB;
  procedure dep_004CA428(var R: TR16);
end;
TD = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TF50;
  function dep_004D0890: TE;
  procedure dep_004CFDCC(X: TF30);
end;
TC004C86F8 = class(TD)
  procedure dep_004D08BC(I: Integer);
end;
TGLS = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TBS;
  function dep_0088F2B8: Integer;
  procedure dep_0088F318(I: Integer);
  procedure dep_0088F2D0(I: Integer);
  procedure dep_0088F8DC;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F0E0(B: Byte; C: Boolean);
  function dep_0088F9FC: Pointer;
end;
TRec = record
  F0: TD;
  Pad0: array[0..$64-5] of Byte;
  F64: TGLS;
end;
TP4 = class;
TFC = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TF10 = class(TObject)
  function dep_004CA7DC: Single;
  procedure dep_004CBD38(var R: TRec);
end;
TEvS = function(P: TP4): Single of object;
TEvP = procedure(var R: TRec; P: TP4) of object;
TP4 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TFC;
  F10: TF10;
  Pad0: array[0..$20-$14-1] of Byte;
  F20: TEvS;
  F28: TEvP;
  F30: TR16;
  F40: TV3;
  F4C: TR16;
  F5C: TR16;
  F6C: TR16;
  Pad1: array[0..$88-$7C-1] of Byte;
  F88: Integer;
  F8C: Byte;
  procedure v00; virtual; abstract;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0055E6AC(I: Integer): TItem;
end;
TCol = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: Single;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TCol;
  F34: TCol;
  Pad1: array[0..$48-$38-1] of Byte;
  F48: Boolean;
  Pad2: array[0..$60-$49-1] of Byte;
  F60: TF60;
  Pad3: array[0..$70-$64-1] of Byte;
  F70: Byte;
  Pad4: array[0..$78-$71-1] of Byte;
  F78: TL;
  F7C: Integer;
  F80: TPt;
  F88: Integer;
  Pad5: array[0..$98-$8C-1] of Byte;
  F98: Single;
  F9C: Integer;
  FA0: Single;
  procedure dep_0055F2B0(I: Integer);
  procedure dep_0055F4E4(P: TP4);
  function dep_0055FE04: TPt;
  procedure dep_0055E240(var R: TPt; P: TP4);
  procedure sub_0055F5B0(var P1: TRec; P2: Integer; P3: Integer; P4: TP4);
end;
procedure dep_004AFBC4(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFB24(A, B, C, D: Single); stdcall;
procedure dep_004AFD24(A: Cardinal; B: Integer); stdcall;
procedure dep_004AFD74(A: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFDA4(A, B, C, D, E, F: Double); stdcall;
procedure dep_004AFDAC(N: Cardinal; V: Single); stdcall;
procedure dep_004AFB1C(M: Cardinal); stdcall;
procedure dep_004AFEE4(A, B, C, D, E, F, G, H, I: Double); stdcall;
procedure dep_004AFE74(A, B, C: Single); stdcall;
procedure dep_004AFB0C(N: Cardinal; T: Integer); stdcall;
procedure dep_004AFB44(A, B, C, D, E, F, G, H: Integer); stdcall;
procedure dep_004A21A0(var V: TV3; const Q: TR16);
procedure dep_004A3AC4(var Q: TR16; var V: TV3; Ang: Single);
procedure dep_004A35F4(var Q: TR16; S: Single);
procedure dep_004B0304(P: Pointer);
var
  dep_008FC3EC: ^Boolean;
  dep_008FBA9C: ^Boolean;
  dep_008FC1B8: ^TR16;
  dep_008FCA04: ^TV3;
  dep_008FC030: ^TV3;
  dep_008FCB48: ^Single;
  dep_008FC790: ^Single;
  dep_008F62A8: array[Boolean] of Single;
implementation
function TBtn.dep_004C00DC: Boolean; begin Result := False; end;
procedure TBtn.dep_004C00E4(B: Boolean); begin end;
procedure TO11C.dep_004E9A90(const R: TR16); begin end;
function TO11C.dep_004E9BEC: Integer; begin Result := 0; end;
procedure TF30.dep_004D274C(I: Integer); begin end;
procedure TF30.dep_004D27B4(S: TSet16); begin end;
procedure TF30.dep_004D27F0(B: Byte); begin end;
procedure TF30.dep_004D2800(B: Byte); begin end;
procedure TF30.dep_004D285C(B: Byte); begin end;
procedure TF60.dep_004D2C60; begin end;
procedure TE.dep_004CA428(var R: TR16); begin end;
function TD.dep_004D0890: TE; begin Result := nil; end;
procedure TD.dep_004CFDCC(X: TF30); begin end;
procedure TC004C86F8.dep_004D08BC(I: Integer); begin end;
function TGLS.dep_0088F2B8: Integer; begin Result := 0; end;
procedure TGLS.dep_0088F318(I: Integer); begin end;
procedure TGLS.dep_0088F2D0(I: Integer); begin end;
procedure TGLS.dep_0088F8DC; begin end;
procedure TGLS.dep_0088EFE8(B: Byte); begin end;
procedure TGLS.dep_0088F0E0(B: Byte; C: Boolean); begin end;
function TGLS.dep_0088F9FC: Pointer; begin Result := nil; end;
function TF10.dep_004CA7DC: Single; begin Result := 0; end;
procedure TF10.dep_004CBD38(var R: TRec); begin end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0055E6AC(I: Integer): TItem; begin Result := nil; end;
procedure TX.dep_0055F2B0(I: Integer); begin end;
procedure TX.dep_0055F4E4(P: TP4); begin end;
function TX.dep_0055FE04: TPt; begin Result.X := 0; end;
procedure TX.dep_0055E240(var R: TPt; P: TP4); begin end;
procedure dep_004AFBC4(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFB24(A, B, C, D: Single); stdcall; begin end;
procedure dep_004AFD24(A: Cardinal; B: Integer); stdcall; begin end;
procedure dep_004AFD74(A: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFDA4(A, B, C, D, E, F: Double); stdcall; begin end;
procedure dep_004AFDAC(N: Cardinal; V: Single); stdcall; begin end;
procedure dep_004AFB1C(M: Cardinal); stdcall; begin end;
procedure dep_004AFEE4(A, B, C, D, E, F, G, H, I: Double); stdcall; begin end;
procedure dep_004AFE74(A, B, C: Single); stdcall; begin end;
procedure dep_004AFB0C(N: Cardinal; T: Integer); stdcall; begin end;
procedure dep_004AFB44(A, B, C, D, E, F, G, H: Integer); stdcall; begin end;
procedure dep_004A3AC4(var Q: TR16; var V: TV3; Ang: Single); begin end;
procedure dep_004A35F4(var Q: TR16; S: Single); begin end;
procedure dep_004A21A0(var V: TV3; const Q: TR16); begin end;
procedure dep_004B0304(P: Pointer); begin end;

procedure TX.sub_0055F5B0(var P1: TRec; P2: Integer; P3: Integer; P4: TP4);
var
  LC: Single;
  L10: Integer;
  L14, L18, L1C: Single;
  L20, L24, L28, L2C: Integer;
  L30: TItem;
  J, I, K: Integer;
  L40: Integer;
  B1, B2: Boolean;
  L5C: array[0..3] of Integer;
  L6C, L7C: TR16;
  L8C: array[0..3] of Integer;
  L9C: TR16;
  E: TE;
begin
  L10 := P1.F64.dep_0088F2B8;
  if (P4.F88 = 0) and (F60 <> nil) and dep_008FC3EC^ and dep_008FBA9C^ then begin
    if P1.F0.F50.F20.dep_004C00DC then P1.F0.F50.F20.dep_004C00E4(False);
    F60.F30.dep_004D274C(P1.F0.F50.F114);
    F60.F30.F11C.dep_004E9A90(P1.F0.F50.F11C.F18);
    F60.F30.dep_004D27B4(P1.F0.F50.F123 + [5]);
    F60.F30.dep_004D27F0(P1.F0.F50.F110);
    F60.F30.dep_004D2800(P1.F0.F50.F112);
    F60.F30.dep_004D285C(P1.F0.F50.F125);
    if F60.F30.F20 = nil then begin
      F60.dep_004D2C60;
      P1.F0.dep_004CFDCC(F60.F30);
    end;
    if not F60.F30.F20.dep_004C00DC and F60.F30.F20.v10 then begin
      F60.F30.F20.dep_004C00E4(True);
      F60.F30.F1C := True;
    end
    else if not F60.F30.F20.v10 then
      P1.F0.F50.F20.dep_004C00E4(True);
  end
  else if (L10 <> 0) and (L10 <> P4.F88) then
    P1.F64.dep_0088F318(L10);
  P4.F30 := P1.F0.F50.F11C.F18;
  E := P1.F0.dep_004D0890;
  if E <> nil then begin
    E.dep_004CA428(L9C);
    dep_004A21A0(P4.F40, L9C);
    P4.F4C := E.FA4.F1C;
    P4.F5C := E.FC0.F18;
    P4.F6C := E.FC4.F18;
  end;
  F80 := dep_0055FE04;
  if (F80.X <= 0) and (F80.Y <= 0) then dep_0055F2B0(F7C shr 1);
  dep_0055F4E4(P4);
  if Assigned(P4.F20) then LC := P4.F20(P4) / F98
  else LC := P4.F10.dep_004CA7DC / F98;
  if F48 then LC := LC * 0.5;
  if P4.FC.F8 = 0 then begin
    P4.v00;
    dep_0055E240(F80, P4);
    P1.F64.dep_0088F8DC;
  end;
  if P4.F88 <> 0 then begin
    P1.F64.dep_0088F2D0(P4.F88);
    dep_004AFBC4($BA2, @L8C);
    dep_004AFC5C(0, 0, F7C, F7C);
  end;
  dep_004AFBC4($D31, @L40);
  dep_004AFBC4($BA2, @L5C);
  B1 := 8 in P1.F64.F8C;
  B2 := 7 in P1.F64.F8C;
  dep_004AFB24(F30.F18, F30.F1C, F30.F20, F30.F24);
  if (F70 = 0) or (F70 = 2) then P1.F64.dep_0088EFE8(8);
  P1.F64.dep_0088EFE8(7);
  if F60 <> nil then dep_004AFD24($B53, F60.F30.F11C.dep_004E9BEC);
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  L14 := L5C[2] * LC / F7C;
  L18 := L5C[3] * LC / F7C;
  L1C := dep_008F62A8[F48] * LC;
  dep_004AFDA4(-L14, L14, L1C - L18, L1C + L18, LC * 0.5, LC * 5.0);
  L24 := (L5C[2] - F7C) div 2;
  L2C := (L5C[3] - F7C) div 2;
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFDAC($D1C, FA0);
  if P4.F88 <> 0 then dep_004AFB1C($4100);
  K := 0;
  for I := 0 to F78.dep_00425DDC - 1 do begin
    L30 := F78.dep_0055E6AC(I);
    L6C := dep_008FC1B8^;
    dep_004A3AC4(L6C, dep_008FCA04^, L30.F10 * dep_008FCB48^);
    for J := 0 to L30.FC - 1 do begin
      L20 := (K mod F88) * F7C;
      L28 := (K div F88) * F7C;
      L7C := L6C;
      dep_004A3AC4(L7C, dep_008FC030^, J * dep_008FC790^ / L30.FC);
      dep_004A35F4(L7C, -LC * 2.0);
      if P4.F88 = 0 then dep_004AFB1C($4100)
      else dep_004AFC5C(L20, L28, F7C, F7C);
      dep_004AFD4C;
      dep_004AFEE4(L7C.A, L7C.B, L7C.C, 0, 0, 0, 0, 1.0, 0);
      if F70 = 1 then (P1.F0 as TC004C86F8).dep_004D08BC(L40);
      dep_004AFE74(F34.F1C, F34.F20, F34.F24);
      if Assigned(P4.F28) then P4.F28(P1, P4)
      else P4.F10.dep_004CBD38(P1);
      dep_004B0304(P1.F64.dep_0088F9FC);
      if P4.F88 = 0 then begin
        dep_004AFB0C($DE1, P4.FC.F8);
        dep_004AFB44($DE1, 0, L20, L28, L24, L2C, F7C, F7C);
      end;
      Inc(K);
    end;
  end;
  dep_004AFDAC($D1C, 1.0);
  P1.F64.dep_0088F0E0(7, B2);
  P1.F64.dep_0088F0E0(8, B1);
  dep_004AFDBC;
  dep_004AFD74($1701);
  dep_004AFDBC;
  dep_004AFD74($1700);
  P1.F64.dep_0088F9FC;
  if P4.F88 <> 0 then begin
    dep_004AFC5C(L8C[0], L8C[1], L8C[2], L8C[3]);
    P1.F64.dep_0088F318(P4.F88);
  end
  else dep_004AFB1C($4100);
  if F70 = 1 then (P1.F0 as TC004C86F8).dep_004D08BC(L40);
  if (P4.F88 = 0) and (F60 <> nil) and dep_008FC3EC^ and dep_008FBA9C^ then begin
    if F60.F30.F20.dep_004C00DC and F60.F30.F20.v10 then F60.F30.F20.dep_004C00E4(False);
    if not P1.F0.F50.F20.dep_004C00DC then begin
      P1.F0.F50.F20.dep_004C00E4(True);
      F60.F30.F1C := False;
    end;
  end
  else if (L10 <> 0) and (L10 <> P4.F88) then
    P1.F64.dep_0088F2D0(L10);
  P4.F8C := 0;
end;
end.

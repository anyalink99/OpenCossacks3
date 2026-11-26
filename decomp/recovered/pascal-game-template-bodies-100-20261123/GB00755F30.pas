unit GB00755F30;
interface
type
PVec3 = ^TVec3;
TVec3 = record X, Y, Z: Single; end;
TQuad = record Q: LongWord; end;
TRec24 = record B: array[0..3] of Byte; R: array[0..4] of Integer; end;
TRec16 = record C: array[0..3] of TQuad; end;
TRec13 = packed record B: array[0..9] of Byte; S: ShortInt; C: array[0..1] of Byte; end;
PSingle = ^Single;
{$A1}
TD890 = class(TObject)
  procedure dep_00890D00(const V: TVec3);
  function dep_00890D28: TVec3;
  procedure dep_00890CD0(const V: TRec16);
end;
TGC = class(TObject)
  function dep_0082EDCC(X, Y: Integer): Single;
end;
TD10 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TGC;
  Pad1: array[0..7] of Byte;
  FD4: Integer;
  FD8: Integer;
  function dep_00810498(X, Y: Single): Single;
  procedure dep_0080F848(X, Y, Z, W: Integer);
  procedure dep_0080D024;
end;
TO3 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TD890;
  Pad1: array[0..87] of Byte;
  FA0: string;
  procedure dep_0073AB0C(X: Single);
  procedure dep_0073AAC8(X: Single);
end;
TD1824 = class(TObject)
  function dep_0073B8E4: TO3;
end;
TDA0 = class(TObject)
  procedure dep_004EF2C0(X: Integer);
end;
TO2 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TD890;
  Pad1: array[0..87] of Byte;
  FA0: TDA0;
  Pad2: array[0..3] of Byte;
  FA8: string;
  Pad3: array[0..11] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  Pad4: array[0..11] of Byte;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  Pad5: array[0..51] of Byte;
  F110: Byte;
  F111: Byte;
  F112: Byte;
  F113: Byte;
  Pad6: array[0..39] of Byte;
  F13C: string;
  F140: string;
  F144: string;
  F148: string;
  procedure dep_0080B234(X: Single);
  procedure dep_0080B24C(X: Single);
  procedure dep_0080B208(const V: TVec3);
  procedure dep_0080A294(X: Single);
  procedure dep_0080B264(X: Single);
  procedure dep_004CB434(X: Single);
  procedure dep_0080B0CC;
end;
TD1810 = class(TObject)
  function dep_00710220: Pointer;
end;
TD18 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TD1810;
  Pad1: array[0..15] of Byte;
  F24: TD1824;
end;
TD4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TD10;
  Pad1: array[0..3] of Byte;
  F18: TD18;
end;
TO48 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TD890;
  F48: TD890;
  F4C: TD890;
  F50: TD890;
  function dep_007CA824: Boolean;
  procedure dep_007CA724(B: Boolean);
  procedure dep_007CCA74(X: Single);
end;
TP1 = class(TObject)
  function dep_0078EC3C(A, B: string; const V: TVec3; C1, C2, C3, C4, C5, C6, C7: Integer): TO48;
end;
TPR = class(TObject)
  F4: string;
  F8: string;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad0: array[0..3] of Byte;
  F1C: TRec16;
  F2C: TRec16;
  F3C: TRec16;
end;
TPR2 = class(TObject)
  F4: Single;
  F8: Single;
  FC: Single;
  Pad0: array[0..3] of Byte;
  F14: Single;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: TVec3;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Single;
  F40: Single;
  F44: Byte;
  F45: Byte;
  F46: Byte;
  F47: Byte;
  F48: Integer;
  F4C: string;
  F50: string;
  F54: string;
  F58: string;
  F5C: string;
end;
TPR3 = class(TObject)
  F4: string;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
end;
TX = class(TObject)
  F4: TD4;
  Pad0: array[0..11] of Byte;
  F14: string;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  Pad1: array[0..0] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: array of array of Byte;
  F28: array of array of Single;
  F2C: array of array of TRec24;
  F30: array of array of TRec16;
  F34: array of array of TRec13;
  F38: Boolean;
  F39: Boolean;
  F3A: Boolean;
  F3B: Boolean;
  F3C: Boolean;
  Pad2: array[0..2] of Byte;
  F40: Single;
  F44: Single;
  F48: Single;
  F4C: Boolean;
  Pad3: array[0..2] of Byte;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Single;
  Pad4: array[0..3] of Byte;
  F64: Single;
  F68: Single;
  F6C: Single;
  Pad5: array[0..3] of Byte;
  F74: Single;
  F78: Single;
  F7C: Boolean;
  F7D: Boolean;
  F7E: Boolean;
  F7F: Boolean;
  F80: Byte;
  F81: Boolean;
  F82: Boolean;
  Pad6: array[0..5] of Byte;
  F89: Boolean;
  F8A: Boolean;
  F8B: Boolean;
  F8C: Boolean;
  procedure dep_0075CA34;
  procedure dep_0075CF6C;
  procedure dep_0075CFB8;
  procedure dep_0075D004;
  procedure dep_00755168(X, Y: Integer; B: Byte);
  procedure dep_007551A8(X, Y: Integer; V: Single);
  function dep_007553A0(X, Y: Integer): Single;
  procedure dep_00755664(X, Y: Integer; const R: TRec24; B: Integer);
  function dep_00755920(X, Y: Integer): TRec24;
  function dep_00755BC8(const R: TRec24; A: Single): TRec24;
  function dep_00755D1C(const R: TRec16; A: Single): TRec16;
  function dep_007550F8(X, Y: Integer): Integer;
  procedure dep_0075505C(X, Y: Integer; Q: TQuad);
  function dep_00755C6C(const R: TRec13; A: Single): TRec13;
  procedure dep_00755010(X, Y: Integer; const R: TRec13);
  procedure dep_00755DB4(X, Y, Z, B: Single);
  function dep_0075C370: Integer;
  function dep_0075C378: Integer;
  function dep_0075C380: Integer;
  function dep_00754E88(J: Integer): TPR;
  function dep_00754E9C(J: Integer): TPR2;
  function dep_00754EB0(J: Integer): TPR3;
  procedure Stand(P1: TP1; P2: Boolean; P18, P14, A, P4, P5: Single);
end;
{$A8}
function dep_004A6A5C(X: Single): Integer;
function dep_004A6AA0(X: Single): Integer;
function dep_004A2170(X, Y, Z: Single): TVec3;
function dep_004A2188(X, Y, Z: Single): TVec3;
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure dep_004A3B9C(var V: TVec3; A: Single);
function dep_004A3C7C(const V: TVec3; A: Single): TVec3;
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A: TVec3; const B): TVec3;
function dep_004A29D0(const A: TVec3; const B): Single;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_0050DBF0(A, B: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A6B30(X, Lo, Hi: Single): Boolean;
function dep_00403A28(A, B: Single): Extended;
function dep_004A2B6C(X: Single): Single;
function dep_004A36CC(const V: TRec16; S: Single): TRec16;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_008CECB0(const S: string): string;
function dep_0080C5D0(P: Pointer): TO2;
var dep_008FC428: PSingle;
var dep_008FC6BC: PVec3;
implementation
procedure TD890.dep_00890D00(const V: TVec3); begin end;
function TD890.dep_00890D28: TVec3; begin end;
procedure TD890.dep_00890CD0(const V: TRec16); begin end;
function TGC.dep_0082EDCC(X, Y: Integer): Single; begin end;
function TD10.dep_00810498(X, Y: Single): Single; begin end;
procedure TD10.dep_0080F848(X, Y, Z, W: Integer); begin end;
procedure TD10.dep_0080D024; begin end;
procedure TO3.dep_0073AB0C(X: Single); begin end;
procedure TO3.dep_0073AAC8(X: Single); begin end;
function TD1824.dep_0073B8E4: TO3; begin end;
procedure TDA0.dep_004EF2C0(X: Integer); begin end;
procedure TO2.dep_0080B234(X: Single); begin end;
procedure TO2.dep_0080B24C(X: Single); begin end;
procedure TO2.dep_0080B208(const V: TVec3); begin end;
procedure TO2.dep_0080A294(X: Single); begin end;
procedure TO2.dep_0080B264(X: Single); begin end;
procedure TO2.dep_004CB434(X: Single); begin end;
procedure TO2.dep_0080B0CC; begin end;
function TD1810.dep_00710220: Pointer; begin end;
function TO48.dep_007CA824: Boolean; begin end;
procedure TO48.dep_007CA724(B: Boolean); begin end;
procedure TO48.dep_007CCA74(X: Single); begin end;
function TP1.dep_0078EC3C(A, B: string; const V: TVec3; C1, C2, C3, C4, C5, C6, C7: Integer): TO48; begin end;
procedure TX.dep_0075CA34; begin end;
procedure TX.dep_0075CF6C; begin end;
procedure TX.dep_0075CFB8; begin end;
procedure TX.dep_0075D004; begin end;
procedure TX.dep_00755168(X, Y: Integer; B: Byte); begin end;
procedure TX.dep_007551A8(X, Y: Integer; V: Single); begin end;
function TX.dep_007553A0(X, Y: Integer): Single; begin end;
procedure TX.dep_00755664(X, Y: Integer; const R: TRec24; B: Integer); begin end;
function TX.dep_00755920(X, Y: Integer): TRec24; begin end;
function TX.dep_00755BC8(const R: TRec24; A: Single): TRec24; begin end;
function TX.dep_00755D1C(const R: TRec16; A: Single): TRec16; begin end;
function TX.dep_007550F8(X, Y: Integer): Integer; begin end;
procedure TX.dep_0075505C(X, Y: Integer; Q: TQuad); begin end;
function TX.dep_00755C6C(const R: TRec13; A: Single): TRec13; begin end;
procedure TX.dep_00755010(X, Y: Integer; const R: TRec13); begin end;
procedure TX.dep_00755DB4(X, Y, Z, B: Single); begin end;
function TX.dep_0075C370: Integer; begin end;
function TX.dep_0075C378: Integer; begin end;
function TX.dep_0075C380: Integer; begin end;
function TX.dep_00754E88(J: Integer): TPR; begin end;
function TX.dep_00754E9C(J: Integer): TPR2; begin end;
function TX.dep_00754EB0(J: Integer): TPR3; begin end;
function dep_004A6A5C(X: Single): Integer; begin end;
function dep_004A6AA0(X: Single): Integer; begin end;
function dep_004A2170(X, Y, Z: Single): TVec3; begin end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
function dep_004A3C7C(const V: TVec3; A: Single): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A: TVec3; const B): TVec3; begin end;
function dep_004A29D0(const A: TVec3; const B): Single; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin end;
function dep_0050DBF0(A, B: Single): Single; begin end;
function dep_004A6520(X: Single): Single; begin end;
function dep_004A6B30(X, Lo, Hi: Single): Boolean; begin end;
function dep_00403A28(A, B: Single): Extended; begin end;
function dep_004A2B6C(X: Single): Single; begin end;
function dep_004A36CC(const V: TRec16; S: Single): TRec16; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_008CECB0(const S: string): string; begin end;
function dep_0080C5D0(P: Pointer): TO2; begin end;
procedure TX.Stand(P1: TP1; P2: Boolean; P18, P14, A, P4, P5: Single);
var
  L10: Single;
  J, W, H: Integer;
  L20: Single;
  L24, L28: Integer;
  L29, L2A: Boolean;
  L30, L34: Single;
  L38: Integer;
  L39: Byte;
  L40: Single;
  M: array of array of Boolean;
  L48: TO48;
  L4C, L50: Integer;
  L54, L58, L5C, L60, L64, L68, L6C, L70: Single;
  L94: TRec24;
  LA1: TRec13;
  LB4: TRec16;
  LC0, LCC: TVec3;
  LD8: TRec24;
  LF0, LFC, L108, L114, L120, L12C, L138, L144: TVec3;
  I, X0, Y0, K: Integer;
  PR: TPR;
  PR2: TPR2;
  PR3: TPR3;
  G: TGC;
  O2: TO2;
  O3: TO3;
begin
  I := I;
  I := I;
  if not F89 then dep_0075CA34;
  if not F8A then dep_0075CF6C;
  if not F8B then dep_0075CFB8;
  if not F8C then dep_0075D004;
  if Abs(A - dep_004A6A5C(A / (Pi / 2)) * (Pi / 2)) < dep_008FC428^ then begin
    L144 := dep_004A2170(F74, 0, F78);
    dep_004A3B9C(L144, -A);
    L30 := P18 + L144.X;
    L34 := P14 + L144.Z;
  end else begin
    L30 := P18 + F74;
    L34 := P14 + F78;
  end;
  L4C := (F1C - 1) div 2;
  L50 := (F20 - 1) div 2;
  X0 := dep_004A6AA0(L30 - L4C);
  Y0 := dep_004A6AA0(L34 - L50);
  W := F1C + X0 - 1;
  H := F20 + Y0 - 1;
  L54 := dep_004A6AA0((W + X0) / 2) + 0.5;
  L5C := (W + X0) / 2 - L54;
  L58 := dep_004A6AA0((H + Y0) / 2) + 0.5;
  L60 := (H + Y0) / 2 - L58;
  L138 := dep_004A2188(L5C, 0, L60);
  dep_004A3B9C(L138, 2 * Pi - A);
  L5C := L138.X + L54;
  L60 := L138.Z + L58;
  SetLength(M, H - Y0 + 1, W - X0 + 1);
  for J := 0 to H - Y0 do
    M[J, W - X0] := True;
  for I := 0 to W - X0 do
    M[H - Y0, I] := True;
  for J := Y0 to H - 1 do
    for I := X0 to W - 1 do begin
      L39 := F24[J - Y0, I - X0];
      L24 := dep_004A6A5C(dep_004A6A5C(Cos(A)) * (J - L58 + 0.5) + dep_004A6A5C(Sin(A)) * (I - L54 + 0.5) + L58 - 0.5);
      L28 := dep_004A6A5C(dep_004A6A5C(Cos(A)) * (I - L54 + 0.5) - dep_004A6A5C(Sin(A)) * (J - L58 + 0.5) + L54 - 0.5);
      if F80 and L39 <> 0 then
        dep_00755168(L24, L28, L39);
      if F81 and (L39 = 0) then
        dep_00755168(L24, L28, L39 xor 1);
      M[J - Y0, I - X0] := Boolean(L39);
    end;
  if F3C then
    L20 := dep_004A2B6C(dep_00403A28(F40, F44))
  else
    L20 := F48;
  L10 := F4.F10.dep_00810498(L30, -L34);
  if F39 then
    for J := Y0 to H do
      for I := X0 to W do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L40 := F28[J - Y0, I - X0];
        if not F3B then
          L40 := (L40 - F5C) * L20 + F5C
        else
          L40 := L40 * L20;
        if not M[J - Y0, I - X0] then
          if F3B then
            dep_007551A8(L24, L28, L40 + F64)
          else if F3A then
            dep_007551A8(L24, L28, L10 + L40 + F64)
          else
            dep_007551A8(L24, L28, (L10 - dep_007553A0(L24, L28)) * F68 + L40 + F64 + dep_007553A0(L24, L28));
      end;
  if F18 then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := dep_004A6AA0(dep_004A6A5C(dep_004A6A5C(Cos(A))) * (J - (H + Y0) / 2) + dep_004A6A5C(dep_004A6A5C(Sin(A))) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(dep_004A6A5C(Cos(A))) * (I - (W + X0) / 2) - dep_004A6A5C(dep_004A6A5C(Sin(A))) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := F2C[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then
          dep_00755664(L24, L28, dep_00755BC8(L94, A), 1);
      end;
  if F82 then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        LB4 := F30[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then begin
          LB4 := dep_00755D1C(LB4, A);
          if dep_007550F8(L24 * 2, L28 * 2) = 0 then
            dep_0075505C(L24 * 2, L28 * 2, LB4.C[0]);
          if dep_007550F8(L24 * 2, L28 * 2 + 1) = 0 then
            dep_0075505C(L24 * 2, L28 * 2 + 1, LB4.C[1]);
          if dep_007550F8(L24 * 2 + 1, L28 * 2) = 0 then
            dep_0075505C(L24 * 2 + 1, L28 * 2, LB4.C[2]);
          if dep_007550F8(L24 * 2 + 1, L28 * 2 + 1) = 0 then
            dep_0075505C(L24 * 2 + 1, L28 * 2 + 1, LB4.C[3]);
        end;
      end;
  L2A := False;
  if F38 then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        LA1 := F34[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then
          dep_00755010(L24, L28, dep_00755C6C(LA1, A));
        if LA1.S > -1 then
          L2A := True;
      end;
  if F39 and F4C then
    for J := Y0 to H do
      for I := X0 to W do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        if not M[J - Y0, I - X0] then
          if (J = Y0) or (J = H) or (I = X0) or (W = I) or M[J - Y0 + 1, I - X0] or M[J - Y0 - 1, I - X0]
            or M[J - Y0, I - X0 + 1] or M[J - Y0, I - X0 + 1] or M[J - Y0 + 1, I - X0 + 1] or M[J - Y0 + 1, I - X0 - 1]
            or M[J - Y0 - 1, I - X0 - 1] or M[J - Y0 - 1, I - X0 + 1] then
            for K := 0 to F54 - 1 do
              dep_00755DB4(dep_004A6A5C((L28 - L30) * (F50 - F58) / Sqrt(Sqr(L28 - L30) + Sqr(L24 - L34)) + L28),
                dep_004A6A5C((L24 - L34) * ((F50 - F58) * 0.8) / Sqrt(Sqr(L28 - L30) + Sqr(L24 - L34)) + L24), F50, 0);
      end;
  if L2A then begin
    F4.F10.dep_0080F848(dep_004A6A5C(L30), -dep_004A6A5C(L34), 1, dep_004A6A5C(Sqrt(Sqr(F1C) + Sqr(F20)) / 2) + 1);
    F4.F10.dep_0080F848(dep_004A6A5C(L30), -dep_004A6A5C(L34), 1, dep_004A6A5C(Sqrt(Sqr(F1C) + Sqr(F20)) / 2) + 1);
  end;
  if F18 then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do
        if M[J - Y0, I - X0] then begin
          if (J <> Y0) and not M[J - Y0 - 1, I - X0] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[1] := dep_00755BC8(dep_00755920(L24, L28), -A).B[0];
            L94.B[3] := dep_00755BC8(dep_00755920(L24, L28), -A).B[2];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> H) and not M[J - Y0 + 1, I - X0] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[0] := dep_00755BC8(dep_00755920(L24, L28), -A).B[1];
            L94.B[2] := dep_00755BC8(dep_00755920(L24, L28), -A).B[3];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (I <> X0) and not M[J - Y0, I - X0 - 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[2] := dep_00755BC8(dep_00755920(L24, L28), -A).B[0];
            L94.B[3] := dep_00755BC8(dep_00755920(L24, L28), -A).B[1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (W <> I) and not M[J - Y0, I - X0 + 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[0] := dep_00755BC8(dep_00755920(L24, L28), -A).B[2];
            L94.B[1] := dep_00755BC8(dep_00755920(L24, L28), -A).B[3];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> Y0) and (I <> X0) and not M[J - Y0 - 1, I - X0 - 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[3] := dep_00755BC8(dep_00755920(L24, L28), -A).B[0];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> Y0) and (W <> I) and not M[J - Y0 - 1, I - X0 + 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[1] := dep_00755BC8(dep_00755920(L24, L28), -A).B[2];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> H) and (I <> X0) and not M[J - Y0 + 1, I - X0 - 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[2] := dep_00755BC8(dep_00755920(L24, L28), -A).B[1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> W) and (W <> I) and not M[J - Y0 + 1, I - X0 + 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.B[0] := dep_00755BC8(dep_00755920(L24, L28), -A).B[3];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
        end;
  if F18 then
    for I := X0 to W - 1 do begin
      J := Y0;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
        L94.B[0] := dep_00755BC8(dep_00755920(L24, L28), -A).B[1];
        L94.B[2] := dep_00755BC8(dep_00755920(L24, L28), -A).B[3];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
      J := H - 1;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
        L94.B[1] := dep_00755BC8(dep_00755920(L24, L28), -A).B[0];
        L94.B[3] := dep_00755BC8(dep_00755920(L24, L28), -A).B[2];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
    end;
  if F18 then
    for J := Y0 to H - 1 do begin
      I := X0;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94.B[0] := dep_00755BC8(dep_00755920(L24, L28), -A).B[2];
        L94.B[1] := dep_00755BC8(dep_00755920(L24, L28), -A).B[3];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
      I := W - 1;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94.B[2] := dep_00755BC8(dep_00755920(L24, L28), -A).B[0];
        L94.B[3] := dep_00755BC8(dep_00755920(L24, L28), -A).B[1];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
    end;
  if P2 and F39 then
    F4.F10.dep_0080D024;
  if (P1 <> nil) and F19 then
    for J := 0 to dep_0075C370 - 1 do begin
      PR := dep_00754E88(J);
      LC0 := dep_004A2188(PR.FC, 0, PR.F14);
      LCC := dep_004A3C7C(LC0, 2 * Pi - A);
      dep_004A35D4(LCC, F6C);
      if F7C then
        LFC := dep_004A2188(L30 + LCC.X, 0, L34 + LCC.Z)
      else
        LFC := dep_004A2188(L5C + LCC.X, 0, L60 + LCC.Z);
      if F7D then
        LFC.Y := PR.F10 * F6C * L20;
      L29 := False;
      if ((P4 > 0) or (P5 < 90)) and dep_004A6B30(LFC.X, -F4.F10.FD4 div 2, F4.F10.FD4 div 2)
        and dep_004A6B30(LFC.Z, -F4.F10.FD8 div 2, F4.F10.FD8 div 2) then begin
        G := F4.F10.FC8;
        LF0 := dep_004A2188(F4.F10.FD4 div 2 + LFC.X, 0, -LFC.Z + F4.F10.FD8 div 2);
        L24 := dep_004A6AA0(LF0.X);
        L28 := dep_004A6AA0(LF0.Z);
        L108 := dep_004A2144(L24, G.dep_0082EDCC(L24, L28), L28);
        L114 := dep_004A2144(L24 + 1, G.dep_0082EDCC(L24 + 1, L28 + 1), L28 + 1);
        L120 := dep_004A2144(L24, G.dep_0082EDCC(L24, L28 + 1), L28 + 1);
        LC0 := dep_004A3308(dep_004A2504(L120, L108));
        LCC := dep_004A3308(dep_004A2504(L120, L114));
        L12C := dep_004A3308(dep_004A2A60(LCC, LC0));
        L64 := dep_004A31FC(dep_004A2A60(L12C, dep_008FC6BC^));
        L68 := dep_004A29D0(L12C, dep_008FC6BC^);
        L6C := dep_004A6520(dep_0050DBF0(L64, L68));
        if L6C > 90 then
          L6C := 180 - L6C;
        L108 := dep_004A2144(L24, G.dep_0082EDCC(L24, L28), L28);
        L114 := dep_004A2144(L24 + 1, G.dep_0082EDCC(L24 + 1, L28 + 1), L28 + 1);
        L120 := dep_004A2144(L24 + 1, G.dep_0082EDCC(L24 + 1, L28), L28);
        LC0 := dep_004A3308(dep_004A2504(L120, L108));
        LCC := dep_004A3308(dep_004A2504(L120, L114));
        L12C := dep_004A3308(dep_004A2A60(LCC, LC0));
        L64 := dep_004A31FC(dep_004A2A60(L12C, dep_008FC6BC^));
        L68 := dep_004A29D0(L12C, dep_008FC6BC^);
        L70 := dep_004A6520(dep_0050DBF0(L64, L68));
        if L70 > 90 then
          L70 := 180 - L70;
        if (L6C < P5) and (L70 < P5) and (L6C > P4) and (L70 > P4) then
          L29 := True;
      end else
        L29 := True;
      if L29 then begin
        L48 := P1.dep_0078EC3C(PR.F4, PR.F8, LFC, 0, 0, 0, 0, 0, 0, 0);
        if L48 <> nil then begin
          if F7F and not L48.dep_007CA824 then begin
            L10 := F4.F10.dep_00810498(LFC.X, -LFC.Z);
            LFC.Y := LFC.Y + L10;
            L48.F44.dep_00890D00(LFC);
          end;
          if F7D then begin
            L48.dep_007CA724(False);
            L48.F44.dep_00890D00(LFC);
          end;
          if not F7E then begin
            L48.F48.dep_00890CD0(PR.F1C);
            L48.F50.dep_00890CD0(dep_004A36CC(PR.F3C, F6C));
            L48.F4C.dep_00890CD0(PR.F2C);
            L48.dep_007CCA74(dep_004A6520(A));
            LFC.Y := L48.F44.dep_00890D28.Y;
            L48.F44.dep_00890D00(LFC);
          end;
        end else
          dep_008CECB0('TXPattern.Stand()-pattern: ' + F14 + ', failed to create gameobject: ' + PR.F4 + ' ' + PR.F8);
      end;
    end;
  if F1A then
    for J := 0 to dep_0075C378 - 1 do begin
      PR2 := dep_00754E9C(J);
      LC0 := dep_004A2188(PR2.FC, 0, PR2.F14);
      LCC := dep_004A3C7C(LC0, 2 * Pi - A);
      dep_004A35D4(LCC, F6C);
      if F7C then
        LFC := dep_004A2188(L30 + LCC.X, 0, L34 + LCC.Z)
      else
        LFC := dep_004A2188(L5C + LCC.X, 0, L60 + LCC.Z);
      O2 := dep_0080C5D0(F4.F18.F10.dep_00710220);
      if O2 <> nil then begin
        O2.dep_0080B234(PR2.F4);
        O2.dep_0080B24C(PR2.F8);
        O2.F44.dep_00890D00(LFC);
        O2.FB8 := PR2.F18;
        O2.FBC := PR2.F1C;
        O2.FC0 := PR2.F20;
        O2.dep_0080B208(dep_004A368C(PR2.F24, F6C));
        O2.FD0 := PR2.F30;
        O2.FD4 := PR2.F34;
        O2.FD8 := PR2.F38;
        O2.dep_0080A294(PR2.F3C);
        O2.dep_0080B264(PR2.F40);
        O2.F110 := PR2.F44;
        O2.F111 := PR2.F45;
        O2.F112 := PR2.F46;
        O2.F113 := PR2.F47;
        O2.FA0.dep_004EF2C0(PR2.F48);
        O2.FA8 := PR2.F4C;
        O2.F13C := PR2.F50;
        O2.F140 := PR2.F54;
        O2.F144 := PR2.F58;
        O2.F148 := PR2.F5C;
        O2.dep_004CB434(dep_004A6520(A));
        O2.dep_0080B0CC;
      end;
    end;
  for J := 0 to dep_0075C380 - 1 do begin
    PR3 := dep_00754EB0(J);
    LC0 := dep_004A2188(PR3.F10, PR3.F14, PR3.F18);
    if not F3B then
      LC0.Y := LC0.Y + L10;
    LCC := dep_004A3C7C(LC0, 2 * Pi - A);
    dep_004A35D4(LCC, F6C);
    if F7C then
      LFC := dep_004A2188(L30 + LCC.X, LCC.Y, L34 + LCC.Z)
    else
      LFC := dep_004A2188(L5C + LCC.X, LCC.Y, L60 + LCC.Z);
    O3 := F4.F18.F24.dep_0073B8E4;
    if O3 <> nil then begin
      O3.FA0 := PR3.F4;
      O3.dep_0073AB0C(PR3.F8);
      O3.dep_0073AAC8(PR3.FC);
      O3.F44.dep_00890D00(LFC);
    end;
  end;
end;

end.

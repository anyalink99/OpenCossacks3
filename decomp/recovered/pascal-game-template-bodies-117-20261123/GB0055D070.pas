unit GB0055D070;
interface
{$G+}
uses GC0055D070;
type
TSet8 = set of 0..7;
TMat = array[0..15] of Single;
TD004A9B84 = class(TObject)
  F4, F8: Integer;
  constructor dep_004A9B84;
  procedure dep_004A95B4(N: Integer);
end;
TC004A89AC = class(TD004A9B84) end;
TGLS = class(TObject)
  F4: array[0..33] of Integer;
  F8C, F8D, F8E: TSet8;
  F8F: Byte;
  F90: array[0..37] of Integer;
  F128: Byte;
  F129, F12A, F12B: Byte;
  F12C: Integer;
  F130, F131, F132, F133: Byte;
end;
TP1 = record
  F0: array[0..24] of Integer;
  F64: TGLS;
end;
TF8 = class(TObject)
  F4: array[0..14] of Integer;
  F40: TSet8;
  F41, F42, F43: Byte;
  F44: Single;
  F48: Byte;
  F49: array[0..27] of Byte;
  F65, F66: Byte;
  F67: Byte;
  F68: array[0..1] of Integer;
  F70: Byte;
end;
TFC = class(TObject)
  F4, F8: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  FC: TFC;
  F10, F14: Integer;
  F18: Single;
  F1C: Boolean;
  F20: array[0..22] of Integer;
  F7C, F80, F84: TD004A9B84;
  F88: Integer;
  F8C: Boolean;
  F90, FA0, FB0, FC0, FD0, FE0, FF0: TVec4;
  F100, F104, F108: Integer;
  F10C: Single;
  F110, F111, F112, F113, F114, F115: Boolean;
  F118: Integer;
  F11C, F11D: Byte;
  F120: array[0..3] of Single;
  procedure dep_0055CE08(const P: TP1);
  procedure sub_0055D070(const P1: TP1; P2: Integer);
end;
procedure dep_0088EFE8(G: TGLS; B: Byte);
procedure dep_0088EF90(G: TGLS; B: Byte);
procedure dep_0088FB34(G: TGLS; B: Byte; S: Single);
procedure dep_0088FB78(G: TGLS; A, B: Byte);
procedure dep_0088F8A8(G: TGLS; A, B, C: Integer);
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall;
procedure dep_004AFC4C(T, P: Cardinal; V: Integer); stdcall;
procedure dep_004AFCA4(const V: TVec4); stdcall;
procedure dep_004AFE44(T, P, V: Cardinal); stdcall;
procedure dep_004A3418(var V: TVec4);
function dep_004A29E8(const A, B: TVec4): Single;
function dep_004A2DB0(const A, B: TVec4; S: Single): TVec4;
function dep_004A6E64(A, B, C: Single): Single;
function dep_004A2888(const A, B: TVec4; X, Y: Single): TVec4;
function dep_004A257C(const A, B: TVec4): TVec4;
var
  dep_008F62A8: array[0..2] of Single;
  dep_008F62B4: array[0..1] of Integer;
  dep_008F62BC: array[0..3] of Integer;
implementation
constructor TD004A9B84.dep_004A9B84; begin end;
procedure TD004A9B84.dep_004A95B4(N: Integer); begin end;
procedure dep_0088EFE8(G: TGLS; B: Byte); begin end;
procedure dep_0088EF90(G: TGLS; B: Byte); begin end;
procedure dep_0088FB34(G: TGLS; B: Byte; S: Single); begin end;
procedure dep_0088FB78(G: TGLS; A, B: Byte); begin end;
procedure dep_0088F8A8(G: TGLS; A, B, C: Integer); begin end;
procedure TX.dep_0055CE08(const P: TP1); begin end;
procedure dep_004AFBBC(P: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFC4C(T, P: Cardinal; V: Integer); stdcall; begin end;
procedure dep_004AFCA4(const V: TVec4); stdcall; begin end;
procedure dep_004AFE44(T, P, V: Cardinal); stdcall; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A29E8(const A, B: TVec4): Single; begin Result := 0; end;
function dep_004A2DB0(const A, B: TVec4; S: Single): TVec4; begin end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A2888(const A, B: TVec4; X, Y: Single): TVec4; begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_0055D070(const P1: TP1; P2: Integer);
var
  S0, S4, S8, SC, S10: Single;
  M: TMat;
  N: Integer;
begin
  if F7C = nil then
    F7C := TC004A89AC.dep_004A9B84;
  if F80 = nil then
    F80 := TC004A89AC.dep_004A9B84;
  if (F8.F70 = 2) and (F84 = nil) then
    F84 := TC004A89AC.dep_004A9B84;
  if F4 shl 2 > F7C.F8 then
    F7C.dep_004A95B4(F4 shl 2);
  if F4 shl 2 > F80.F8 then
    F80.dep_004A95B4(F4 shl 2);
  if (F8.F70 = 2) and (F4 shl 2 > F84.F8) then
    F84.dep_004A95B4(F4 shl 2);
  P2 := P2;
  N := P2 shl 2;
  if N > F7C.F8 then
    F7C.dep_004A95B4(N);
  if N > F80.F8 then
    F80.dep_004A95B4(N);
  if (F8.F70 = 2) and (P2 shl 2 > F84.F8) then
    F84.dep_004A95B4(P2 shl 2);
  if F8.F70 = 2 then
    dep_0055CE08(P1);
  F110 := 0 in P1.F64.F8D;
  F111 := 4 in P1.F64.F8C;
  F112 := 4 in P1.F64.F8E;
  F113 := 0 in P1.F64.F8C;
  F115 := Boolean(P1.F64.F128);
  F118 := P1.F64.F12C;
  F114 := 2 in P1.F64.F8C;
  F11C := P1.F64.F131;
  F11D := P1.F64.F133;
  dep_004AFBBC($B00, @F120);
  if F8.F70 <> 2 then
  begin
    dep_0088EFE8(P1.F64, 8);
    dep_0088EFE8(P1.F64, 4);
  end
  else
    dep_0088EF90(P1.F64, 4);
  dep_0088EF90(P1.F64, 20);
  if 1 in F8.F40 then
  begin
    dep_0088EF90(P1.F64, 0);
    dep_0088FB34(P1.F64, 7, F8.F44);
  end
  else
    dep_0088EFE8(P1.F64, 0);
  if 0 in F8.F40 then
  begin
    dep_0088EF90(P1.F64, 2);
    dep_0088FB78(P1.F64, 6, 7);
  end
  else
    dep_0088EFE8(P1.F64, 2);
  dep_0088F8A8(P1.F64, 0, $DE1, FC.F8);
  dep_004AFC4C($DE1, $2801, dep_008F62BC[F8.F66]);
  dep_004AFC4C($DE1, $2800, dep_008F62B4[F8.F65]);
  if not F8C then
  begin
    F8C := True;
    if (F88 <> 0) and (F8.F66 > 1) then
      dep_00902C00($DE1);
  end;
  if F8.F70 <> 2 then
    if F1C then
    begin
      dep_004AFCA4(dep_008F4AF4);
      dep_004AFE44($2300, $2200, $2100);
    end
    else
      dep_004AFE44($2300, $2200, $1E01);
  dep_004AFBBC($BA6, @M);
  F90.X := M[0];
  F90.Y := M[4];
  F90.Z := M[8];
  dep_004A3418(F90);
  FA0.X := M[1];
  FA0.Y := M[5];
  FA0.Z := M[9];
  dep_004A3418(FA0);
  if 2 in F8.F40 then
  begin
    SC := dep_004A29E8(FA0, dep_008F4AB4);
    FA0 := dep_004A2DB0(FA0, dep_008F4AB4, Abs(SC));
    dep_004A3418(FA0);
    S10 := dep_004A6E64(1 / SC, 1, 1.414) * F10C;
  end
  else
    S10 := F10C;
  S0 := Sqrt(F18);
  S4 := 1 / S0;
  S8 := dep_008F62A8[F8.F48] * S10 * S4;
  S0 := S0 * S10;
  S4 := S4 * S10;
  FC0 := dep_004A257C(dep_004A2888(F90, FA0, S0, S4 + S8), FB0);
  FD0 := dep_004A257C(dep_004A2888(F90, FA0, -S0, S4 + S8), FB0);
  FE0 := dep_004A257C(dep_004A2888(F90, FA0, -S0, -S4 + S8), FB0);
  FF0 := dep_004A257C(dep_004A2888(F90, FA0, S0, -S4 + S8), FB0);
end;
end.

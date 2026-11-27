unit GB005A5AA0;
{$G+}
interface
uses GC005A5AA0;
type
TStates = set of 0..7;
TF64 = class(TObject)
  Pad0: array[4..$8B] of Byte;
  F8C: TStates;
  Pad1: array[$8D..$113] of Byte;
  F114: Byte;
  procedure dep_0088F6E0(M: Integer; V: Single);
  procedure dep_0088EFE8(S: Byte);
  procedure dep_0088FAF8(B: Byte);
  procedure dep_0088F0E0(S: Byte; On: Boolean);
end;
TP1 = class(TObject)
  Pad0: array[4..$3B] of Byte;
  F3C, F40, F44: Integer;
  Pad1: array[$48..$63] of Byte;
  F64: TF64;
  Pad2: array[$68..$101] of Byte;
  F102: Boolean;
end;
TFA0 = class(TObject)
  procedure dep_004EF810(P: TP1);
  function dep_004EFAFC(P: TP1): Boolean;
end;
TF44 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C, F20, F24: Single;
end;
TF5C = class(TObject)
  Pad0: array[4..$4F] of Byte;
  F50: Integer;
end;
TV = class(TObject)
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
  procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
  procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
  procedure W12; virtual;
  procedure W13; virtual;
  procedure W14; virtual;
  procedure W15; virtual;
  procedure W16; virtual;
  procedure W17; virtual;
  procedure W18; virtual;
  procedure W19; virtual;
  procedure W20; virtual;
  procedure W21; virtual;
  procedure W22; virtual;
  procedure W23; virtual;
  procedure W24; virtual;
  procedure W25; virtual;
  procedure W26; virtual;
  procedure W27; virtual;
  procedure W28; virtual;
  procedure W29; virtual;
  procedure W30; virtual;
  procedure W31; virtual;
  procedure W32; virtual;
  procedure W33; virtual;
  procedure W34; virtual;
  procedure W35; virtual;
  procedure W36; virtual;
  procedure W37; virtual;
  procedure W38; virtual;
  procedure V9C(A, B: Integer; P: TP1); virtual;
  function dep_004C9D90: Integer;
end;
TOSWHUDObjects = class(TV)
  Pad0: array[4..$43] of Byte;
  F44: TF44;
  Pad1: array[$48..$5B] of Byte;
  F5C: TF5C;
  Pad2: array[$60..$9F] of Byte;
  FA0: TFA0;
  Pad3: array[$A4..$A7] of Byte;
  FA8, FAC, FB0: Single;
  Pad4: array[$B4..$B7] of Byte;
  FB8: Single;
  Pad5: array[$BC..$17F] of Byte;
  F180, F184: Integer;
  procedure sub_005A5AA0(P1: TP1; T: Single);
end;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD54(Tex: Cardinal); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDE4(A, X, Y, Z: Single); stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFD94(const V: TVec); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure TF64.dep_0088F6E0(M: Integer; V: Single); begin end;
procedure TF64.dep_0088EFE8(S: Byte); begin end;
procedure TF64.dep_0088FAF8(B: Byte); begin end;
procedure TF64.dep_0088F0E0(S: Byte; On: Boolean); begin end;
procedure TFA0.dep_004EF810(P: TP1); begin end;
function TFA0.dep_004EFAFC(P: TP1): Boolean; begin Result := False; end;
procedure TV.W0; begin end;
procedure TV.W1; begin end;
procedure TV.W2; begin end;
procedure TV.W3; begin end;
procedure TV.W4; begin end;
procedure TV.W5; begin end;
procedure TV.W6; begin end;
procedure TV.W7; begin end;
procedure TV.W8; begin end;
procedure TV.W9; begin end;
procedure TV.W10; begin end;
procedure TV.W11; begin end;
procedure TV.W12; begin end;
procedure TV.W13; begin end;
procedure TV.W14; begin end;
procedure TV.W15; begin end;
procedure TV.W16; begin end;
procedure TV.W17; begin end;
procedure TV.W18; begin end;
procedure TV.W19; begin end;
procedure TV.W20; begin end;
procedure TV.W21; begin end;
procedure TV.W22; begin end;
procedure TV.W23; begin end;
procedure TV.W24; begin end;
procedure TV.W25; begin end;
procedure TV.W26; begin end;
procedure TV.W27; begin end;
procedure TV.W28; begin end;
procedure TV.W29; begin end;
procedure TV.W30; begin end;
procedure TV.W31; begin end;
procedure TV.W32; begin end;
procedure TV.W33; begin end;
procedure TV.W34; begin end;
procedure TV.W35; begin end;
procedure TV.W36; begin end;
procedure TV.W37; begin end;
procedure TV.W38; begin end;
procedure TV.V9C(A, B: Integer; P: TP1); begin end;
function TV.dep_004C9D90: Integer; begin Result := 0; end;
procedure dep_004AFD74(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD54(Tex: Cardinal); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDE4(A, X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFD94(const V: TVec); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TOSWHUDObjects.sub_005A5AA0(P1: TP1; T: Single);
var B: Byte; Flag: Boolean; X0, Y1, X1, Y0, S: Single;
begin
  if P1.F102 then Exit;
  FA0.dep_004EF810(P1);
  repeat
    if FB8 <> 1 then
      TF64(Integer(P1.F64) * 1).dep_0088F6E0($404, FB8);
    dep_004AFD74($1700);
    dep_004AFDCC;
    dep_004AFD54(F5C.F50 + $B0);
    if P1.F44 = 96 then
      S := 1
    else
      S := P1.F44 / 96;
    dep_004AFDEC(2 / P1.F3C, 2 / P1.F40, 1);
    dep_004AFE74(S * F44.F1C - P1.F3C * 0.5, P1.F40 * 0.5 - S * F44.F20, F44.F24);
    if FB0 <> 0 then
      dep_004AFDE4(FB0, 0, 0, 1);
    dep_004AFD74($1701);
    dep_004AFDCC;
    dep_004AFD4C;
    with P1.F64 do
    begin
      Flag := 5 in F8C;
      B := F114;
      dep_0088EFE8(5);
    end;
    TF64(Integer(P1.F64) * 1).dep_0088FAF8(0);
    X0 := -FA8 * 0.5 * S;
    X1 := FA8 * S + X0;
    Y1 := FAC * 0.5 * S;
    Y0 := Y1 - FAC * S;
    dep_004AFC6C(7);
    dep_004AFD94(dep_008F4A74);
    dep_00902E08(0, 0);
    dep_004AFE7C(X0, Y0);
    dep_00902E08(F180, 0);
    dep_004AFE7C(X1, Y0);
    dep_00902E08(F180, F184);
    dep_004AFE7C(X1, Y1);
    dep_00902E08(0, F184);
    dep_004AFE7C(X0, Y1);
    dep_004AFCD4;
    TF64(Integer(P1.F64) * 1).dep_0088FAF8(B);
    TF64(Integer(P1.F64) * 1).dep_0088F0E0(5, Flag);
    dep_004AFDBC;
    dep_004AFD74($1700);
    dep_004AFDBC;
  until not FA0.dep_004EFAFC(P1);
  if dep_004C9D90 > 0 then
    V9C(0, dep_004C9D90 - 1, P1);
end;

end.

unit GB00885CB0;
interface
{$G+}
uses GC00885CB0;
type
TPart = record
  Pos, Vel: TVec4;
  F20: Single;
  Life, F28: Single;
end;
TPartArr = array[0..1000] of TPart;
PPartArr = ^TPartArr;
TOb = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TVec4;
end;
TP = class(TObject)
  function dep_004CA428: TVec4;
end;
TX = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: PPartArr;
  F38, F3C: TOb;
  Pad1: array[$40..$43] of Byte;
  F44: Integer;
  Pad2: array[$48..$57] of Byte;
  F58: Single;
  Pad3: array[$5C..$5F] of Byte;
  F60: Single;
  F64: Integer;
  Pad4: array[$68..$73] of Byte;
  F74: Single;
  F78, F79, F7A: Boolean;
  procedure sub_00885CB0(P1: TP; Dt: Double; Rate, LifeK, A8: Single);
end;
function dep_004A2888(const A, B: TVec4; WA, WB: Single): TVec4;
function dep_004A69FC(S: Single): Single;
function dep_004A225C(X, Y, Z, W: Single): TVec4;
procedure dep_004A3B9C(var V: TVec4; A: Single);
procedure dep_004A2430(var V: TVec4; const O: TVec4);
implementation
function TP.dep_004CA428: TVec4; begin end;
function dep_004A2888(const A, B: TVec4; WA, WB: Single): TVec4; begin end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
function dep_004A225C(X, Y, Z, W: Single): TVec4; begin end;
procedure dep_004A3B9C(var V: TVec4; A: Single); begin end;
procedure dep_004A2430(var V: TVec4; const O: TVec4); begin end;
procedure TX.sub_00885CB0(P1: TP; Dt: Double; Rate, LifeK, A8: Single);
var I: Integer; LC: Single; V, Org: TVec4; J: Integer;
begin
  I := 0;
  J := 0;
  while I < F64 do
  begin
    F34[J].Life := F34[J].Life - Dt;
    if F34[J].Life <= 0 then
    begin
      Dec(F64);
      F34[J] := F34[F64];
    end
    else
    begin
      with F34[J] do
      begin
        Vel := dep_004A2888(Vel, F38.F1C, 1, Dt);
        Pos := dep_004A2888(Pos, Vel, 1, Dt);
      end;
      Inc(I);
      Inc(J);
    end;
  end;
  if F78 then Exit;
  if P1 <> nil then
    Org := P1.dep_004CA428
  else
    Org := dep_008F4B34;
  F60 := Dt / Rate + F60;
  if F7A then
    if F60 <= 1 then Exit;
  LC := dep_004A69FC(F60);
  while F64 < F44 do
  begin
    V := dep_004A225C((Random * 2 - 1) * F74, (Random * 2 - 1) * F74, (Random * 2 - 1) * F74 + F58, 0);
    dep_004A3B9C(V, Random * 2 * Pi);
    dep_004A2430(V, Org);
    with F34[F64] do
    begin
      Pos := V;
      Vel := F3C.F1C;
      Life := (Random * 0.5 + 0.5) * LifeK;
      F28 := Life;
      F20 := A8;
    end;
    Inc(F64);
    if F7A then Break;
  end;
  F60 := LC;
end;
end.

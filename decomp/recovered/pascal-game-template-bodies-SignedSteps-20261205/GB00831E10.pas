unit GB00831E10;
interface
type
TRec = record
  F0, F4: Integer;
  F8: Byte;
  F9: Boolean;
  FA: SmallInt;
  FC: Byte;
  Pad0: array[$D..$17] of Byte;
  F18: Byte;
  F19: Byte;
  F1A: SmallInt;
  F1C: SmallInt;
  F1E: SmallInt;
end;
TX = class(TObject)
  function dep_0082EB4C(X, Y: Integer): Boolean;
  procedure dep_008312D0(const M: TRec; var B: Byte);
  procedure dep_00830E78(X, Y: Integer; A, B: Byte);
  procedure sub_00831E10(const R: TRec; var B: Byte);
end;
const
  { signed steps -2..2 by step kind 0..4 (identifier not evidenced; value, type and placement proved by the compile,
    owner decision Q-DATA9-1). }
  SignedSteps: array[0..4] of ShortInt = (-2, -1, 0, 1, 2);
function dep_0082E02C(X: Integer): Single;
implementation
function TX.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
procedure TX.dep_008312D0(const M: TRec; var B: Byte); begin end;
procedure TX.dep_00830E78(X, Y: Integer; A, B: Byte); begin end;
function dep_0082E02C(X: Integer): Single; begin Result := 0; end;
procedure TX.sub_00831E10(const R: TRec; var B: Byte);
var X0, Y0, Rad2, D: Single; I, J: Integer; S: ShortInt; L, M: TRec; X, Y: Integer;
begin
  B := R.F8;
  if (R.F18 = 2) and (SignedSteps[R.FC] < 0) and (R.FA > -1) and (R.F1A > -1) then
  begin
    X0 := dep_0082E02C(R.F0);
    Y0 := dep_0082E02C(R.F4);
    Rad2 := Sqr(R.F8 * 2);
    L := R;
    S := L.F1C;
    if not dep_0082EB4C(R.F0, R.F4) then Exit;
    for I := -R.F8 to R.F8 do
      for J := -R.F8 to R.F8 do
      begin
        X := R.F0 + I * 2;
        Y := R.F4 + J * 2;
        D := Sqr(dep_0082E02C(X) - X0) + Sqr(dep_0082E02C(Y) - Y0);
        if (not R.F9) or (D <= Rad2) then
        begin
          L.F0 := X;
          L.F4 := Y;
          M := L;
          M.F18 := 1;
          M.F1A := S;
          dep_008312D0(M, B);
          case L.FC of
            1: L.F1C := S;
            0: L.F1C := S + 1;
          end;
          dep_00830E78(X, Y, L.F1A, L.F1C);
        end;
      end;
  end;
end;
end.

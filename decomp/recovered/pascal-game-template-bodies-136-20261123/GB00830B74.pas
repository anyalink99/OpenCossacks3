unit GB00830B74;
interface
type
TX = class(TObject)
  F4: Integer;
  function Outer(X, Y, A, B: Integer): Boolean;
end;
function dep_004A6AF8(V: Single): Integer;
implementation
function dep_004A6AF8(V: Single): Integer; begin Result := 0; end;
function TX.Outer(X, Y, A, B: Integer): Boolean;
var
  L8, LC: Integer;
  R1, R2: ShortInt;
  function dep_00830B48(PX, PY: Integer): ShortInt;
  begin
    Result := ShortInt(F4 + L8 + LC + PX + PY);
  end;
begin
  L8 := dep_004A6AF8(A - X);
  LC := dep_004A6AF8(B - Y);
  R1 := dep_00830B48(X, Y);
  R2 := dep_00830B48(X + L8 * 2, Y + LC * 2);
  Result := Abs(R1 - R2) <= 2;
end;
end.

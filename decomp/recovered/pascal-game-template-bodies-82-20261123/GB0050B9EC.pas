unit GB0050B9EC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Perm: array[0..255] of Integer;
  Grad: array[0..767] of Single;
  function sub_0050B9EC(A, B: Integer; X, Y: Single): Single;
end;
implementation
function TX.sub_0050B9EC(A, B: Integer; X, Y: Single): Single;
begin
  A := Perm[(A + Perm[(B + Perm[0]) and $FF]) and $FF] * 3;
  Result := Grad[A] * X + Grad[A + 1] * Y;
end;
end.

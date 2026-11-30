unit GB0074B74C_R2a;
interface
type
TAffineVector = array[0..2] of Single;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TAffineVector;
  F20: TAffineVector;
  function M: TAffineVector;
end;
function dep_00510528(const V1, V2: TAffineVector): TAffineVector;
implementation
function dep_00510528(const V1, V2: TAffineVector): TAffineVector; begin end;
function TX.M: TAffineVector;
begin
  Result := dep_00510528(F14, F20);
end;
end.

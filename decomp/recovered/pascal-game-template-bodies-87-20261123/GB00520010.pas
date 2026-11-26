unit GB00520010;
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
  function M(Other: TX): Boolean;
end;
implementation
function TX.M(Other: TX): Boolean;
begin
  Result := Other = Self;
  if not Result then
    case F2C of
      2..3: Result := Other.F2C in [2..3];
      4: Result := Other.F2C = 4;
      5: Result := Other.F2C = 5;
      1: Result := True;
    end;
end;
end.

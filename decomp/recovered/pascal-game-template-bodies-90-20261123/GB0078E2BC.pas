unit GB0078E2BC;
interface
type
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  function M: Single;
end;
implementation
function TX.M: Single;
begin
  Result := F4C / 233280;
end;
end.

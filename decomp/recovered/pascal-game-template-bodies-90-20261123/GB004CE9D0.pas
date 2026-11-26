unit GB004CE9D0;
interface
type
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Single;
  function M: Double;
end;
implementation
function TX.M: Double;
begin
  Result := FA8;
end;
end.

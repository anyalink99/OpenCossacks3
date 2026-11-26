unit GB0088F2B8;
interface
type
TX = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Integer;
  FA: array[1..32] of Pointer;
  function M: Pointer;
end;
implementation
function TX.M: Pointer;
begin
  if FC0 > 0 then Result := FA[FC0] else Result := nil;
end;
end.

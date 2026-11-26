unit GB0088F1A0;
interface
type
TX = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: Integer;
  FA: array[1..32] of Pointer;
  function M: Pointer;
end;
implementation
function TX.M: Pointer;
begin
  if FE4 > 0 then Result := FA[FE4] else Result := nil;
end;
end.

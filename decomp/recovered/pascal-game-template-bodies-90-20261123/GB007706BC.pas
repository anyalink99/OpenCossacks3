unit GB007706BC;
interface
type
TX = class(TObject)
  Pad0: array[0..$2A0-5] of Byte;
  F2A0: Pointer;
  function M(P: Pointer): Boolean;
end;
implementation
function TX.M(P: Pointer): Boolean;
begin
  if P = nil then Result := False else Result := P = F2A0;
end;
end.

unit GB0076B8A0;
interface
type
TY = class(TObject)
  function dep_0042E098: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$3A8-5] of Byte;
  F3A8: TY;
  function M: Byte;
end;
implementation
function TY.dep_0042E098: Byte; begin Result := 0; end;
function TX.M: Byte;
begin
  if F3A8 <> nil then Result := F3A8.dep_0042E098 else Result := 4;
end;
end.

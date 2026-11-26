unit GB0078FAD4;
interface
type
TY = class(TObject)
  function dep_0042E098: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TY;
  function M: Byte;
end;
implementation
function TY.dep_0042E098: Byte; begin Result := 0; end;
function TX.M: Byte;
begin
  if FA8 <> nil then Result := FA8.dep_0042E098 else Result := 4;
end;
end.

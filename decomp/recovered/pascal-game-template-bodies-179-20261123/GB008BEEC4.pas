unit GB008BEEC4;
interface
type
TP = class(TObject)
  function M: Byte;
end;
implementation
function TP.M: Byte;
begin
  Result := 2;
end;
end.

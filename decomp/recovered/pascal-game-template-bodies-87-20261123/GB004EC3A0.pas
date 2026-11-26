unit GB004EC3A0;
interface
type
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TObject;
  function M: Boolean;
end;
var dep_004E72F8: TClass;
implementation
function TX.M: Boolean;
begin
  Result := F24.ClassName <> dep_004E72F8.ClassName;
end;
end.

unit GB00866C7C;
interface
type
TY = class(TObject)
  F4: TY;
end;
TX = class(TObject)
  F4: TY;
  function M: TY;
end;
implementation
function TX.M: TY;
var P, Q: TY;
begin
  if F4 = nil then Result := nil
  else if F4.F4 = nil then Result := F4
  else Result := F4.F4;
end;
end.

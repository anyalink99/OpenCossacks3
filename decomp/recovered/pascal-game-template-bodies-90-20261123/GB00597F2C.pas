unit GB00597F2C;
interface
type
TX = class(TObject)
  function dep_00597FBC: Integer;
  function M: Integer;
end;
implementation
function TX.dep_00597FBC: Integer; begin Result := 0; end;
function TX.M: Integer;
begin
  Self := Self;
  if dep_00597FBC > 0 then Result := 0 else Result := -1;
end;
end.

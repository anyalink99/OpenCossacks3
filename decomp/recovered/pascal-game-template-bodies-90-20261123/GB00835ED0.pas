unit GB00835ED0;
interface
type
TY = class(TObject)
  function dep_00425A7C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TY;
  function M: Integer;
end;
implementation
function TY.dep_00425A7C: Integer; begin Result := 0; end;
function TX.M: Integer;
begin
  if F28 <> nil then Result := F28.dep_00425A7C else Result := -1;
end;
end.

unit GB0075E518;
interface
type
TV0075E518 = class;
TW0075E518_1 = class;
TV0075E518 = class(TObject)
  F4: TW0075E518_1;
  function sub_0075E518: Integer;
end;
TW0075E518_1 = class(TObject)
  function dep_00710248: Integer;
end;
implementation
function TW0075E518_1.dep_00710248: Integer;
begin Result := 0; end;
function TV0075E518.sub_0075E518: Integer;
begin
  if F4 <> nil then begin
Result := F4.dep_00710248;
Exit;
end;
  Result := 0;
end;
end.

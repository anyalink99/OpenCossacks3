unit GB00705D48;
interface
type
TW00705D48_0 = class;
TV00705D48 = class;
TW00705D48_0 = class(TObject)

end;
TV00705D48 = class(TObject)
  function dep_00705D38: TW00705D48_0;
  function sub_00705D48: Boolean;
end;
TC007C3160 = class(TW00705D48_0) end;
implementation
function TV00705D48.dep_00705D38: TW00705D48_0;
begin Result := nil; end;
function TV00705D48.sub_00705D48: Boolean;
begin
  if (dep_00705D38 is TC007C3160) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.

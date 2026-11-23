unit GB00705D90;
interface
type
TW00705D90_0 = class;
TV00705D90 = class;
TW00705D90_0 = class(TObject)

end;
TV00705D90 = class(TObject)
  function dep_00705D38: TW00705D90_0;
  function sub_00705D90: Boolean;
end;
TC00789980 = class(TW00705D90_0) end;
implementation
function TV00705D90.dep_00705D38: TW00705D90_0;
begin Result := nil; end;
function TV00705D90.sub_00705D90: Boolean;
begin
  if (dep_00705D38 is TC00789980) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.

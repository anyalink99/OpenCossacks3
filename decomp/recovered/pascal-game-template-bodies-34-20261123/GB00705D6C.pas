unit GB00705D6C;
interface
type
TW00705D6C_0 = class;
TV00705D6C = class;
TW00705D6C_0 = class(TObject)

end;
TV00705D6C = class(TObject)
  function dep_00705D38: TW00705D6C_0;
  function sub_00705D6C: Boolean;
end;
TC007AF5E8 = class(TW00705D6C_0) end;
implementation
function TV00705D6C.dep_00705D38: TW00705D6C_0;
begin Result := nil; end;
function TV00705D6C.sub_00705D6C: Boolean;
begin
  if (dep_00705D38 is TC007AF5E8) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.

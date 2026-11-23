unit GB00835280;
interface
type
TV00835280 = class;
TW00835280 = class;
TV00835280 = class(TObject)  procedure sub_00835280(V: Integer); end;
TW00835280 = class(TObject)  procedure dep_00515E0C(V: Integer); end;
function dep_00514920: TW00835280;
implementation
function dep_00514920: TW00835280;
begin Result := nil; end;
procedure TW00835280.dep_00515E0C(V: Integer);
begin end;
procedure TV00835280.sub_00835280(V: Integer);
begin if dep_00514920 <> nil then dep_00514920.dep_00515E0C(V); end;
end.

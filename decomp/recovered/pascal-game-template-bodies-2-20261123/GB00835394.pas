unit GB00835394;
interface
type
TV00835394 = class;
TW00835394 = class;
TV00835394 = class(TObject)  procedure sub_00835394(V: Single); end;
TW00835394 = class(TObject)  procedure dep_00515D8C(V: Single); end;
function dep_00514920: TW00835394;
implementation
function dep_00514920: TW00835394;
begin Result := nil; end;
procedure TW00835394.dep_00515D8C(V: Single);
begin end;
procedure TV00835394.sub_00835394(V: Single);
begin if dep_00514920 <> nil then dep_00514920.dep_00515D8C(V); end;
end.

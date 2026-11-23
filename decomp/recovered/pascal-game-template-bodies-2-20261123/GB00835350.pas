unit GB00835350;
interface
type
TV00835350 = class;
TW00835350 = class;
TV00835350 = class(TObject)  procedure sub_00835350(V: Single); end;
TW00835350 = class(TObject)  procedure dep_00515D58(V: Single); end;
function dep_00514920: TW00835350;
implementation
function dep_00514920: TW00835350;
begin Result := nil; end;
procedure TW00835350.dep_00515D58(V: Single);
begin end;
procedure TV00835350.sub_00835350(V: Single);
begin if dep_00514920 <> nil then dep_00514920.dep_00515D58(V); end;
end.

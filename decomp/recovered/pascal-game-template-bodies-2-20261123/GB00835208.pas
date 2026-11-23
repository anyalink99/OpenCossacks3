unit GB00835208;
interface
type
TV00835208 = class;
TW00835208 = class;
TV00835208 = class(TObject)  procedure sub_00835208(V: Single); end;
TW00835208 = class(TObject)  procedure dep_00515CB4(V: Single); end;
function dep_00514920: TW00835208;
implementation
function dep_00514920: TW00835208;
begin Result := nil; end;
procedure TW00835208.dep_00515CB4(V: Single);
begin end;
procedure TV00835208.sub_00835208(V: Single);
begin if dep_00514920 <> nil then dep_00514920.dep_00515CB4(V); end;
end.

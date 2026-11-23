unit GB008353D8;
interface
type
TV008353D8 = class;
TW008353D8 = class;
TV008353D8 = class(TObject)  procedure sub_008353D8(V: Single); end;
TW008353D8 = class(TObject)  procedure dep_00515DC0(V: Single); end;
function dep_00514920: TW008353D8;
implementation
function dep_00514920: TW008353D8;
begin Result := nil; end;
procedure TW008353D8.dep_00515DC0(V: Single);
begin end;
procedure TV008353D8.sub_008353D8(V: Single);
begin if dep_00514920 <> nil then dep_00514920.dep_00515DC0(V); end;
end.

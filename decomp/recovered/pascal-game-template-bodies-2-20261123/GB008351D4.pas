unit GB008351D4;
interface
type
TV008351D4 = class;
TW008351D4 = class;
TV008351D4 = class(TObject)  procedure sub_008351D4(V: Integer); end;
TW008351D4 = class(TObject)  procedure dep_00515D00(V: Integer); end;
function dep_00514920: TW008351D4;
implementation
function dep_00514920: TW008351D4;
begin Result := nil; end;
procedure TW008351D4.dep_00515D00(V: Integer);
begin end;
procedure TV008351D4.sub_008351D4(V: Integer);
begin if dep_00514920 <> nil then dep_00514920.dep_00515D00(V); end;
end.

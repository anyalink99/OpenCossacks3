unit GB008352CC;
interface
type
TV008352CC = class;
TW008352CC = class;
TV008352CC = class(TObject)  procedure sub_008352CC(V: Integer); end;
TW008352CC = class(TObject)  procedure dep_00515D18(V: Integer); end;
function dep_00514920: TW008352CC;
implementation
function dep_00514920: TW008352CC;
begin Result := nil; end;
procedure TW008352CC.dep_00515D18(V: Integer);
begin end;
procedure TV008352CC.sub_008352CC(V: Integer);
begin if dep_00514920 <> nil then dep_00514920.dep_00515D18(V); end;
end.

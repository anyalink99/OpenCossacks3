unit GB0060FD7C;
interface
type
TG = class(TObject)
  function dep_007064CC(A: Integer): TClass;
end;
function dep_00705944: TG;
procedure sub_0060FD7C(A: Integer; var S: AnsiString); pascal;
implementation
function TG.dep_007064CC(A: Integer): TClass; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_0060FD7C(A: Integer; var S: AnsiString); pascal;
var T: TClass;
begin
  T := dep_00705944.dep_007064CC(A);
  if T <> nil then S := T.ClassName else S := '';
end;
end.

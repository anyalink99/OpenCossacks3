unit GB00703C74;
interface
type
TG = class(TObject)
  procedure dep_00703CA8(O: TObject);
end;
var dep_0090512C: TG;
procedure sub_00703C74(O: TObject);
implementation
procedure TG.dep_00703CA8(O: TObject); begin end;
procedure sub_00703C74(O: TObject);
begin
  if dep_0090512C <> nil then repeat dep_0090512C.dep_00703CA8(O); until True;
end;
end.

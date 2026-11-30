unit GB00703C74_R2a;
interface
type
TG = class(TObject)
  function dep_00703CA8: string;
end;
var dep_0090512C: TG;
function sub_00703C74: string;
implementation
function TG.dep_00703CA8: string; begin end;
function sub_00703C74: string;
begin
  if dep_0090512C <> nil then Result := dep_0090512C.dep_00703CA8;
end;
end.

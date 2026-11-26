//@sub_006F8DEC
unit GB006F8DEC;
interface
type
TG = class(TObject)
  function dep_00703CA8: AnsiString;
end;
var dep_0090512C: TG;
function dep_006F415C: Boolean;
function sub_006F8DEC(A, B, C: Integer): AnsiString;
implementation
function TG.dep_00703CA8: AnsiString; begin end;
function dep_006F415C: Boolean; begin Result := False; end;
function sub_006F8DEC(A, B, C: Integer): AnsiString;
begin
  if dep_006F415C and (dep_0090512C <> nil) then
    Result := dep_0090512C.dep_00703CA8
  else
    Result := '';
end;
end.

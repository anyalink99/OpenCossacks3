unit GB006DE470;
interface
function dep_006D87EC(A: Integer): TObject;
function sub_006DE470(A1: Integer): AnsiString; pascal;
implementation
function dep_006D87EC(A: Integer): TObject; begin Result := nil; end;
function sub_006DE470(A1: Integer): AnsiString; pascal;
var O: TObject;
begin
  O := dep_006D87EC(A1);
  if O <> nil then Result := O.ClassName
  else Result := '';
end;
end.

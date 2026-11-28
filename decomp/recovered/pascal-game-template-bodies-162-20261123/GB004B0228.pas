unit GB004B0228;
interface
function M(C: Char): Boolean;
implementation
function M(C: Char): Boolean;
begin
  if C in ['0'..'9'] then
    Result := True
  else
    Result := False;
end;
end.

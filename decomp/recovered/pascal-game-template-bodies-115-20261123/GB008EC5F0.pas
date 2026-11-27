unit GB008EC5F0;
interface
function sub_008EC5F0(C: Char): Boolean;
implementation
function sub_008EC5F0(C: Char): Boolean;
begin
  if C in ['0'..'9'] then Result := True else Result := False;
end;
end.

unit GB0084F074;
interface
function sub_0084F074(A, B, C: Integer): Boolean;
implementation
function sub_0084F074(A, B, C: Integer): Boolean;
begin
  if (B > C) or (B > A) or (A > C) then Result := False else Result := True;
end;
end.

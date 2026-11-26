unit GB00576C90;
interface
function sub_00576C90(A, B, C: Integer): Boolean;
implementation
function sub_00576C90(A, B, C: Integer): Boolean;
begin
  if B <= C then begin
    if (B > A) or (A > C) then Result := False else Result := True;
  end else Result := False;
end;
end.

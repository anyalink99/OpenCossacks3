unit GB0053E120;
interface
function sub_0053E120(C: Word): Boolean;
implementation
function sub_0053E120(C: Word): Boolean;
begin
  if not ((C = 0) or (C = 9) or (C = $20)) then Result := False else Result := True;
end;
end.

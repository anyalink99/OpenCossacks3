unit GB00607474;
interface
function sub_00607474(I: Integer): Byte;
implementation
function sub_00607474(I: Integer): Byte;
begin
  if I = 1 then Result := 1
  else if I = 2 then Result := 2
  else if I = 4 then Result := 3
  else if I = 3 then Result := 4
  else Result := 0;
end;
end.

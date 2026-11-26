unit GB0084B0DC;
interface
function sub_0084B0DC(V: Single): Single;
implementation
function sub_0084B0DC(V: Single): Single;
begin
  if V < 0 then Result := -1
  else Result := 1;
end;
end.

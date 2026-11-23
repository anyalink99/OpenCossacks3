unit GB00617404;
interface
type
TW00617404_0 = ^TW00617404_0R;
TV00617404 = class;
TW00617404_0R = record
  F0: Integer;
end;
TV00617404 = class(TObject)
  function dep_00617E80: Integer;
  procedure dep_00617E38;
  procedure sub_00617404(A: TW00617404_0);
end;
implementation
function TV00617404.dep_00617E80: Integer;
begin Result := 0; end;
procedure TV00617404.dep_00617E38;
begin end;
procedure TV00617404.sub_00617404(A: TW00617404_0);
begin
  if A.F0 < 0 then begin
A.F0 := 0;
end;
  if dep_00617E80 > A.F0 then Exit;
  A.F0 := dep_00617E80;
  dep_00617E38;
end;
end.

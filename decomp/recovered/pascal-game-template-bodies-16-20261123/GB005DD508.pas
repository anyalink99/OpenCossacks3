unit GB005DD508;
interface
type
TV005DD508 = class;
TV005DD508 = class(TObject)
  function dep_00425DDC: Integer;
  procedure dep_004260DC(P0: Integer);
  procedure sub_005DD508(A: Integer);
end;
implementation
function TV005DD508.dep_00425DDC: Integer;
begin Result := 0; end;
procedure TV005DD508.dep_004260DC(P0: Integer);
begin end;
procedure TV005DD508.sub_005DD508(A: Integer);
begin
  if A < 0 then Exit;
  if A >= dep_00425DDC then Exit;
  dep_004260DC(A);
end;
end.

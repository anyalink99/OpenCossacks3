unit GB00571F38;
interface
type
TV00571F38 = class;
TV00571F38 = class(TObject)
  function dep_0057208C(P0: Integer): Boolean;
  procedure dep_00572184(P0: Integer);
  procedure sub_00571F38(A: Integer);
end;
implementation
function TV00571F38.dep_0057208C(P0: Integer): Boolean;
begin Result := False; end;
procedure TV00571F38.dep_00572184(P0: Integer);
begin end;
procedure TV00571F38.sub_00571F38(A: Integer);
begin
  if not dep_0057208C(A) then Exit;
  dep_00572184(0);
end;
end.

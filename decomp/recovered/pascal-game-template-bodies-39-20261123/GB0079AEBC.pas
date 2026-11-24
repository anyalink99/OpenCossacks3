unit GB0079AEBC;
interface
type
TV0079AEBC = class;
TW0079AEBC_1 = class;
TV0079AEBC = class(TObject)
  F4: TW0079AEBC_1;
  function dep_0079AF6C: Integer;
  procedure sub_0079AEBC(A: Integer);
end;
TW0079AEBC_1 = class(TObject)
  procedure dep_0089E128(P0: Integer);
end;
implementation
function TV0079AEBC.dep_0079AF6C: Integer;
begin Result := 0; end;
procedure TW0079AEBC_1.dep_0089E128(P0: Integer);
begin end;
procedure TV0079AEBC.sub_0079AEBC(A: Integer);
begin
  if dep_0079AF6C <= 0 then Exit;
  if A >= dep_0079AF6C then Exit;
  F4.dep_0089E128(A);
end;
end.

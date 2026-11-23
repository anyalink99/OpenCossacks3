unit GB005E044C;
interface
type
TW005E044C_0 = class;
TW005E044C_1 = class;
TV005E044C = class;
TW005E044C_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005E044C_1;
end;
TW005E044C_1 = class(TObject)

end;
TV005E044C = class(TObject)
  procedure dep_005E04AC(P0: TObject);
  procedure sub_005E044C(A: TW005E044C_0; B: Integer);
end;
implementation
function TW005E044C_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW005E044C_0.dep_004C32FC(P0: Word; P1: Integer): TW005E044C_1;
begin Result := nil; end;
procedure TV005E044C.dep_005E04AC(P0: TObject);
begin end;
procedure TV005E044C.sub_005E044C(A: TW005E044C_0; B: Integer);
var L4: TW005E044C_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_005E04AC(L4);
finally
L4.Free;
end;
end;
end.

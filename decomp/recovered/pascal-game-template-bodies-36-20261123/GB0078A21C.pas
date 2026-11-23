unit GB0078A21C;
interface
type
TW0078A21C_0 = class;
TW0078A21C_1 = class;
TV0078A21C = class;
TW0078A21C_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0078A21C_1;
end;
TW0078A21C_1 = class(TObject)

end;
TV0078A21C = class(TObject)
  procedure dep_0078A16C(P0: TObject);
  procedure sub_0078A21C(A: TW0078A21C_0; B: Integer);
end;
implementation
function TW0078A21C_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0078A21C_0.dep_004C32FC(P0: Word; P1: Integer): TW0078A21C_1;
begin Result := nil; end;
procedure TV0078A21C.dep_0078A16C(P0: TObject);
begin end;
procedure TV0078A21C.sub_0078A21C(A: TW0078A21C_0; B: Integer);
var L4: TW0078A21C_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_0078A16C(L4);
finally
L4.Free;
end;
end;
end.

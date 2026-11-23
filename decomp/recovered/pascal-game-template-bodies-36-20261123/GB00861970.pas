unit GB00861970;
interface
type
TW00861970_0 = class;
TW00861970_1 = class;
TV00861970 = class;
TW00861970_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00861970_1;
end;
TW00861970_1 = class(TObject)

end;
TV00861970 = class(TObject)
  procedure dep_008619D0(P0: TObject);
  procedure sub_00861970(A: TW00861970_0; B: Integer);
end;
implementation
function TW00861970_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00861970_0.dep_004C32FC(P0: Word; P1: Integer): TW00861970_1;
begin Result := nil; end;
procedure TV00861970.dep_008619D0(P0: TObject);
begin end;
procedure TV00861970.sub_00861970(A: TW00861970_0; B: Integer);
var L4: TW00861970_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_008619D0(L4);
finally
L4.Free;
end;
end;
end.

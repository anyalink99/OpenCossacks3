unit GB00834A90;
interface
type
TW00834A90_0 = class;
TW00834A90_1 = class;
TV00834A90 = class;
TW00834A90_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00834A90_1;
end;
TW00834A90_1 = class(TObject)

end;
TV00834A90 = class(TObject)
  procedure dep_008349BC(P0: TObject);
  procedure sub_00834A90(A: TW00834A90_0; B: Integer);
end;
implementation
function TW00834A90_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00834A90_0.dep_004C32FC(P0: Word; P1: Integer): TW00834A90_1;
begin Result := nil; end;
procedure TV00834A90.dep_008349BC(P0: TObject);
begin end;
procedure TV00834A90.sub_00834A90(A: TW00834A90_0; B: Integer);
var L4: TW00834A90_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_008349BC(L4);
finally
L4.Free;
end;
end;
end.

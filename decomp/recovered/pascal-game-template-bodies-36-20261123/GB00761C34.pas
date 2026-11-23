unit GB00761C34;
interface
type
TW00761C34_0 = class;
TW00761C34_1 = class;
TV00761C34 = class;
TW00761C34_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00761C34_1;
end;
TW00761C34_1 = class(TObject)

end;
TV00761C34 = class(TObject)
  procedure dep_00761C94(P0: TObject);
  procedure sub_00761C34(A: TW00761C34_0; B: Integer);
end;
implementation
function TW00761C34_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00761C34_0.dep_004C32FC(P0: Word; P1: Integer): TW00761C34_1;
begin Result := nil; end;
procedure TV00761C34.dep_00761C94(P0: TObject);
begin end;
procedure TV00761C34.sub_00761C34(A: TW00761C34_0; B: Integer);
var L4: TW00761C34_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00761C94(L4);
finally
L4.Free;
end;
end;
end.

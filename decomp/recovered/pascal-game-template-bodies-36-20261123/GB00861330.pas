unit GB00861330;
interface
type
TW00861330_0 = class;
TW00861330_1 = class;
TV00861330 = class;
TW00861330_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00861330_1;
end;
TW00861330_1 = class(TObject)

end;
TV00861330 = class(TObject)
  procedure dep_00861290(P0: TObject);
  procedure sub_00861330(A: TW00861330_0; B: Integer);
end;
implementation
function TW00861330_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00861330_0.dep_004C32FC(P0: Word; P1: Integer): TW00861330_1;
begin Result := nil; end;
procedure TV00861330.dep_00861290(P0: TObject);
begin end;
procedure TV00861330.sub_00861330(A: TW00861330_0; B: Integer);
var L4: TW00861330_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00861290(L4);
finally
L4.Free;
end;
end;
end.

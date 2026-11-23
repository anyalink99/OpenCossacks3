unit GB0071A6CC;
interface
type
TW0071A6CC_0 = class;
TW0071A6CC_1 = class;
TV0071A6CC = class;
TW0071A6CC_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0071A6CC_1;
end;
TW0071A6CC_1 = class(TObject)

end;
TV0071A6CC = class(TObject)
  procedure dep_0071A72C(P0: TObject);
  procedure sub_0071A6CC(A: TW0071A6CC_0; B: Integer);
end;
implementation
function TW0071A6CC_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0071A6CC_0.dep_004C32FC(P0: Word; P1: Integer): TW0071A6CC_1;
begin Result := nil; end;
procedure TV0071A6CC.dep_0071A72C(P0: TObject);
begin end;
procedure TV0071A6CC.sub_0071A6CC(A: TW0071A6CC_0; B: Integer);
var L4: TW0071A6CC_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_0071A72C(L4);
finally
L4.Free;
end;
end;
end.

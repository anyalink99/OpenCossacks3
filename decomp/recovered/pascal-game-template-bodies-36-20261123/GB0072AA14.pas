unit GB0072AA14;
interface
type
TW0072AA14_0 = class;
TW0072AA14_1 = class;
TV0072AA14 = class;
TW0072AA14_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0072AA14_1;
end;
TW0072AA14_1 = class(TObject)

end;
TV0072AA14 = class(TObject)
  procedure dep_0072AA74(P0: TObject);
  procedure sub_0072AA14(A: TW0072AA14_0; B: Integer);
end;
implementation
function TW0072AA14_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0072AA14_0.dep_004C32FC(P0: Word; P1: Integer): TW0072AA14_1;
begin Result := nil; end;
procedure TV0072AA14.dep_0072AA74(P0: TObject);
begin end;
procedure TV0072AA14.sub_0072AA14(A: TW0072AA14_0; B: Integer);
var L4: TW0072AA14_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_0072AA74(L4);
finally
L4.Free;
end;
end;
end.

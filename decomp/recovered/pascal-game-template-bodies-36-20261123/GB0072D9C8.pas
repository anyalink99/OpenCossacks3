unit GB0072D9C8;
interface
type
TW0072D9C8_0 = class;
TW0072D9C8_1 = class;
TV0072D9C8 = class;
TW0072D9C8_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0072D9C8_1;
end;
TW0072D9C8_1 = class(TObject)

end;
TV0072D9C8 = class(TObject)
  procedure dep_0072DA28(P0: TObject);
  procedure sub_0072D9C8(A: TW0072D9C8_0; B: Integer);
end;
implementation
function TW0072D9C8_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0072D9C8_0.dep_004C32FC(P0: Word; P1: Integer): TW0072D9C8_1;
begin Result := nil; end;
procedure TV0072D9C8.dep_0072DA28(P0: TObject);
begin end;
procedure TV0072D9C8.sub_0072D9C8(A: TW0072D9C8_0; B: Integer);
var L4: TW0072D9C8_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_0072DA28(L4);
finally
L4.Free;
end;
end;
end.

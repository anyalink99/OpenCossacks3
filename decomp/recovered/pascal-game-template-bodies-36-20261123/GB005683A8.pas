unit GB005683A8;
interface
type
TW005683A8_0 = class;
TW005683A8_1 = class;
TV005683A8 = class;
TW005683A8_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005683A8_1;
end;
TW005683A8_1 = class(TObject)

end;
TV005683A8 = class(TObject)
  procedure dep_00568408(P0: TObject);
  procedure sub_005683A8(A: TW005683A8_0; B: Integer);
end;
implementation
function TW005683A8_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW005683A8_0.dep_004C32FC(P0: Word; P1: Integer): TW005683A8_1;
begin Result := nil; end;
procedure TV005683A8.dep_00568408(P0: TObject);
begin end;
procedure TV005683A8.sub_005683A8(A: TW005683A8_0; B: Integer);
var L4: TW005683A8_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00568408(L4);
finally
L4.Free;
end;
end;
end.

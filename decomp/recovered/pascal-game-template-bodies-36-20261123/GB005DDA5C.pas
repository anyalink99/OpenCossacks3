unit GB005DDA5C;
interface
type
TV005DDA5C = class;
TW005DDA5C_1 = class;
TW005DDA5C_2 = class;
TW005DDA5C_4 = class;
TV005DDA5C = class(TObject)
  F4: TW005DDA5C_4;
  procedure dep_005DDA50;
  procedure sub_005DDA5C(A: TW005DDA5C_1; B: Integer);
end;
TW005DDA5C_1 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005DDA5C_2;
end;
TW005DDA5C_2 = class(TObject)

end;
TW005DDA5C_4 = class(TObject)
  procedure dep_00865A2C(P0: TObject; P1: Integer);
end;
implementation
procedure TV005DDA5C.dep_005DDA50;
begin end;
function TW005DDA5C_1.dep_004C3618: Boolean;
begin Result := False; end;
function TW005DDA5C_1.dep_004C32FC(P0: Word; P1: Integer): TW005DDA5C_2;
begin Result := nil; end;
procedure TW005DDA5C_4.dep_00865A2C(P0: TObject; P1: Integer);
begin end;
procedure TV005DDA5C.sub_005DDA5C(A: TW005DDA5C_1; B: Integer);
var L4: TW005DDA5C_2;
begin
  dep_005DDA50;
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
F4.dep_00865A2C(L4, 0);
finally
L4.Free;
end;
end;
end.

unit GB0072B0B0;
interface
type
TW0072B0B0_0 = class;
TW0072B0B0_1 = class;
TV0072B0B0 = class;
TW0072B0B0_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0072B0B0_1;
end;
TW0072B0B0_1 = class(TObject)

end;
TV0072B0B0 = class(TObject)
  procedure dep_0072B110(P0: TObject);
  procedure sub_0072B0B0(A: TW0072B0B0_0; B: Integer);
end;
implementation
function TW0072B0B0_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0072B0B0_0.dep_004C32FC(P0: Word; P1: Integer): TW0072B0B0_1;
begin Result := nil; end;
procedure TV0072B0B0.dep_0072B110(P0: TObject);
begin end;
procedure TV0072B0B0.sub_0072B0B0(A: TW0072B0B0_0; B: Integer);
var L4: TW0072B0B0_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_0072B110(L4);
finally
L4.Free;
end;
end;
end.

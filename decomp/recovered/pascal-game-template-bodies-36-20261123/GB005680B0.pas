unit GB005680B0;
interface
type
TW005680B0_0 = class;
TW005680B0_1 = class;
TV005680B0 = class;
TW005680B0_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005680B0_1;
end;
TW005680B0_1 = class(TObject)

end;
TV005680B0 = class(TObject)
  procedure dep_00568110(P0: TObject);
  procedure sub_005680B0(A: TW005680B0_0; B: Integer);
end;
implementation
function TW005680B0_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW005680B0_0.dep_004C32FC(P0: Word; P1: Integer): TW005680B0_1;
begin Result := nil; end;
procedure TV005680B0.dep_00568110(P0: TObject);
begin end;
procedure TV005680B0.sub_005680B0(A: TW005680B0_0; B: Integer);
var L4: TW005680B0_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00568110(L4);
finally
L4.Free;
end;
end;
end.

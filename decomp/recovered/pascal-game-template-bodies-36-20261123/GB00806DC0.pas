unit GB00806DC0;
interface
type
TW00806DC0_0 = class;
TW00806DC0_1 = class;
TV00806DC0 = class;
TW00806DC0_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00806DC0_1;
end;
TW00806DC0_1 = class(TObject)

end;
TV00806DC0 = class(TObject)
  procedure dep_00806E20(P0: TObject);
  procedure sub_00806DC0(A: TW00806DC0_0; B: Integer);
end;
implementation
function TW00806DC0_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00806DC0_0.dep_004C32FC(P0: Word; P1: Integer): TW00806DC0_1;
begin Result := nil; end;
procedure TV00806DC0.dep_00806E20(P0: TObject);
begin end;
procedure TV00806DC0.sub_00806DC0(A: TW00806DC0_0; B: Integer);
var L4: TW00806DC0_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_00806E20(L4);
finally
L4.Free;
end;
end;
end.

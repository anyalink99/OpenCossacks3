unit GB00807980;
interface
type
TW00807980_0 = class;
TW00807980_1 = class;
TV00807980 = class;
TW00807980_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00807980_1;
end;
TW00807980_1 = class(TObject)

end;
TV00807980 = class(TObject)
  procedure dep_008079E0(P0: TObject);
  procedure sub_00807980(A: TW00807980_0; B: Integer);
end;
implementation
function TW00807980_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00807980_0.dep_004C32FC(P0: Word; P1: Integer): TW00807980_1;
begin Result := nil; end;
procedure TV00807980.dep_008079E0(P0: TObject);
begin end;
procedure TV00807980.sub_00807980(A: TW00807980_0; B: Integer);
var L4: TW00807980_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_008079E0(L4);
finally
L4.Free;
end;
end;
end.

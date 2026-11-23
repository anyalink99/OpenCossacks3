unit GB00729D80;
interface
type
TW00729D80_0 = class;
TW00729D80_1 = class;
TV00729D80 = class;
TW00729D80_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00729D80_1;
end;
TW00729D80_1 = class(TObject)

end;
TV00729D80 = class(TObject)
  procedure dep_00729DE0(P0: TObject);
  procedure sub_00729D80(A: TW00729D80_0; B: Integer);
end;
implementation
function TW00729D80_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00729D80_0.dep_004C32FC(P0: Word; P1: Integer): TW00729D80_1;
begin Result := nil; end;
procedure TV00729D80.dep_00729DE0(P0: TObject);
begin end;
procedure TV00729D80.sub_00729D80(A: TW00729D80_0; B: Integer);
var L4: TW00729D80_1;
begin
  if not A.dep_004C3618 then Exit;
  try
L4 := A.dep_004C32FC(32, 0);
dep_00729DE0(L4);
finally
L4.Free;
end;
end;
end.

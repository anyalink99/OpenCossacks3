unit GB00572F30;
interface
type
TW00572F30_0 = class;
TW00572F30_1 = class;
TV00572F30 = class;
TW00572F30_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00572F30_1;
end;
TW00572F30_1 = class(TObject)

end;
TV00572F30 = class(TObject)
  procedure dep_00573038(P0: TObject);
  procedure sub_00572F30(A: TW00572F30_0; B: Integer);
end;
implementation
function TW00572F30_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00572F30_0.dep_004C32FC(P0: Word; P1: Integer): TW00572F30_1;
begin Result := nil; end;
procedure TV00572F30.dep_00573038(P0: TObject);
begin end;
procedure TV00572F30.sub_00572F30(A: TW00572F30_0; B: Integer);
var L4: TW00572F30_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00573038(L4);
finally
L4.Free;
end;
end;
end.

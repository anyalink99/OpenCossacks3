unit GB005DDAC8;
interface
type
TW005DDAC8_0 = class;
TW005DDAC8_2 = class;
TV005DDAC8 = class;
TW005DDAC8_4 = class;
TW005DDAC8_0 = class(TObject)

end;
TW005DDAC8_2 = class(TObject)
  function dep_004C32FC(P0: Word; P1: Integer): TW005DDAC8_0;
end;
TV005DDAC8 = class(TObject)
  F4: TW005DDAC8_4;
  procedure sub_005DDAC8(A: TW005DDAC8_2; B: Integer);
end;
TW005DDAC8_4 = class(TObject)
  procedure dep_008658DC(P0: TObject; P1: Integer);
end;
implementation
function TW005DDAC8_2.dep_004C32FC(P0: Word; P1: Integer): TW005DDAC8_0;
begin Result := nil; end;
procedure TW005DDAC8_4.dep_008658DC(P0: TObject; P1: Integer);
begin end;
procedure TV005DDAC8.sub_005DDAC8(A: TW005DDAC8_2; B: Integer);
var L4: TW005DDAC8_0;
begin
  L4 := nil;
  try
L4 := A.dep_004C32FC(65535, 0);
F4.dep_008658DC(L4, 0);
finally
L4.Free;
end;
end;
end.

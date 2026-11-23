unit GB005A4874;
interface
type
TW005A4874_0 = class;
TW005A4874_1 = class;
TV005A4874 = class;
TW005A4874_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005A4874_1;
end;
TW005A4874_1 = class(TObject)

end;
TV005A4874 = class(TObject)
  procedure dep_005A48D4(P0: TObject);
  procedure sub_005A4874(A: TW005A4874_0; B: Integer);
end;
implementation
function TW005A4874_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW005A4874_0.dep_004C32FC(P0: Word; P1: Integer): TW005A4874_1;
begin Result := nil; end;
procedure TV005A4874.dep_005A48D4(P0: TObject);
begin end;
procedure TV005A4874.sub_005A4874(A: TW005A4874_0; B: Integer);
var L4: TW005A4874_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_005A48D4(L4);
finally
L4.Free;
end;
end;
end.

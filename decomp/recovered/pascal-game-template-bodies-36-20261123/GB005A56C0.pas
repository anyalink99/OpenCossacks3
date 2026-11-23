unit GB005A56C0;
interface
type
TW005A56C0_0 = class;
TW005A56C0_1 = class;
TV005A56C0 = class;
TW005A56C0_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005A56C0_1;
end;
TW005A56C0_1 = class(TObject)

end;
TV005A56C0 = class(TObject)
  procedure dep_005A5720(P0: TObject);
  procedure sub_005A56C0(A: TW005A56C0_0; B: Integer);
end;
implementation
function TW005A56C0_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW005A56C0_0.dep_004C32FC(P0: Word; P1: Integer): TW005A56C0_1;
begin Result := nil; end;
procedure TV005A56C0.dep_005A5720(P0: TObject);
begin end;
procedure TV005A56C0.sub_005A56C0(A: TW005A56C0_0; B: Integer);
var L4: TW005A56C0_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_005A5720(L4);
finally
L4.Free;
end;
end;
end.

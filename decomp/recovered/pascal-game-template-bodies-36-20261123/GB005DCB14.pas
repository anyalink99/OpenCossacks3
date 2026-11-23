unit GB005DCB14;
interface
type
TW005DCB14_0 = class;
TW005DCB14_1 = class;
TV005DCB14 = class;
TW005DCB14_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW005DCB14_1;
end;
TW005DCB14_1 = class(TObject)

end;
TV005DCB14 = class(TObject)
  procedure dep_005DCB74(P0: TObject);
  procedure sub_005DCB14(A: TW005DCB14_0; B: Integer);
end;
implementation
function TW005DCB14_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW005DCB14_0.dep_004C32FC(P0: Word; P1: Integer): TW005DCB14_1;
begin Result := nil; end;
procedure TV005DCB14.dep_005DCB74(P0: TObject);
begin end;
procedure TV005DCB14.sub_005DCB14(A: TW005DCB14_0; B: Integer);
var L4: TW005DCB14_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_005DCB74(L4);
finally
L4.Free;
end;
end;
end.

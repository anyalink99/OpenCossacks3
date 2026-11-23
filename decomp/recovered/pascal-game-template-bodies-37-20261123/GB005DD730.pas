unit GB005DD730;
interface
type
TW005DD730_0 = class;
TW005DD730_2 = class;
TV005DD730 = class;
TW005DD730_0 = class(TObject)

end;
TW005DD730_2 = class(TObject)
  function dep_004C32FC(P0: Word; P1: Integer): TW005DD730_0;
end;
TV005DD730 = class(TObject)
  procedure dep_005DD780(P0: TObject);
  procedure sub_005DD730(A: TW005DD730_2; B: Integer);
end;
implementation
function TW005DD730_2.dep_004C32FC(P0: Word; P1: Integer): TW005DD730_0;
begin Result := nil; end;
procedure TV005DD730.dep_005DD780(P0: TObject);
begin end;
procedure TV005DD730.sub_005DD730(A: TW005DD730_2; B: Integer);
var L4: TW005DD730_0;
begin
  L4 := A.dep_004C32FC(65535, 0);
  try
dep_005DD780(L4);
finally
L4.Free;
end;
end;
end.

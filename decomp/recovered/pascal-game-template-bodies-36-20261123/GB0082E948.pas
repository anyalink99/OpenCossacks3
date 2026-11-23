unit GB0082E948;
interface
type
TW0082E948_0 = class;
TW0082E948_2 = class;
TV0082E948 = class;
TW0082E948_0 = class(TObject)

end;
TW0082E948_2 = class(TObject)
  function dep_004C32FC(P0: Integer; P1: Integer): TW0082E948_0;
end;
TV0082E948 = class(TObject)
  procedure dep_0082E6E0(P0: TObject);
  procedure sub_0082E948(A: TW0082E948_2; B: Integer);
end;
implementation
function TW0082E948_2.dep_004C32FC(P0: Integer; P1: Integer): TW0082E948_0;
begin Result := nil; end;
procedure TV0082E948.dep_0082E6E0(P0: TObject);
begin end;
procedure TV0082E948.sub_0082E948(A: TW0082E948_2; B: Integer);
var L4: TW0082E948_0;
begin
  try
L4 := A.dep_004C32FC(0, 0);
dep_0082E6E0(L4);
finally
L4.Free;
end;
end;
end.

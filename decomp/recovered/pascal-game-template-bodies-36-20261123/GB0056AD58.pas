unit GB0056AD58;
interface
type
TW0056AD58_0 = class;
TW0056AD58_2 = class;
TV0056AD58 = class;
TW0056AD58_0 = class(TObject)

end;
TW0056AD58_2 = class(TObject)
  function dep_004C32FC(P0: Word; P1: Integer): TW0056AD58_0;
end;
TV0056AD58 = class(TObject)
  procedure dep_0056AD00(P0: TObject; P1: Integer);
  procedure sub_0056AD58(A: TW0056AD58_2; B: Integer);
end;
implementation
function TW0056AD58_2.dep_004C32FC(P0: Word; P1: Integer): TW0056AD58_0;
begin Result := nil; end;
procedure TV0056AD58.dep_0056AD00(P0: TObject; P1: Integer);
begin end;
procedure TV0056AD58.sub_0056AD58(A: TW0056AD58_2; B: Integer);
var L4: TW0056AD58_0;
begin
  L4 := A.dep_004C32FC(65535, 0);
  try
dep_0056AD00(L4, 0);
finally
L4.Free;
end;
end;
end.

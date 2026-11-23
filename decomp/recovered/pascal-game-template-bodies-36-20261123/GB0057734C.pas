unit GB0057734C;
interface
type
TW0057734C_0 = class;
TW0057734C_2 = class;
TV0057734C = class;
TW0057734C_0 = class(TObject)

end;
TW0057734C_2 = class(TObject)
  function dep_004C32FC(P0: Integer; P1: Integer): TW0057734C_0;
end;
TV0057734C = class(TObject)
  procedure dep_005770B0(P0: TObject);
  procedure sub_0057734C(A: TW0057734C_2; B: Integer);
end;
implementation
function TW0057734C_2.dep_004C32FC(P0: Integer; P1: Integer): TW0057734C_0;
begin Result := nil; end;
procedure TV0057734C.dep_005770B0(P0: TObject);
begin end;
procedure TV0057734C.sub_0057734C(A: TW0057734C_2; B: Integer);
var L4: TW0057734C_0;
begin
  try
L4 := A.dep_004C32FC(0, 0);
dep_005770B0(L4);
finally
L4.Free;
end;
end;
end.

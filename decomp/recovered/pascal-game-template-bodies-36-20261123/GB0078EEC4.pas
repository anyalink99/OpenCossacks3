unit GB0078EEC4;
interface
type
TW0078EEC4_0 = class;
TW0078EEC4_2 = class;
TV0078EEC4 = class;
TW0078EEC4_0 = class(TObject)

end;
TW0078EEC4_2 = class(TObject)
  function dep_004C32FC(P0: Word; P1: Integer): TW0078EEC4_0;
end;
TV0078EEC4 = class(TObject)
  procedure dep_0078F2F0(P0: TObject);
  procedure sub_0078EEC4(A: TW0078EEC4_2; B: Integer);
end;
implementation
function TW0078EEC4_2.dep_004C32FC(P0: Word; P1: Integer): TW0078EEC4_0;
begin Result := nil; end;
procedure TV0078EEC4.dep_0078F2F0(P0: TObject);
begin end;
procedure TV0078EEC4.sub_0078EEC4(A: TW0078EEC4_2; B: Integer);
var L4: TW0078EEC4_0;
begin
  L4 := A.dep_004C32FC(65535, 0);
  try
dep_0078F2F0(L4);
finally
L4.Free;
end;
end;
end.

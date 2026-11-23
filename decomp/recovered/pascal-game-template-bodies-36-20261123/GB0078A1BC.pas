unit GB0078A1BC;
interface
type
TW0078A1BC_0 = class;
TW0078A1BC_1 = class;
TV0078A1BC = class;
TW0078A1BC_0 = class(TObject)
  function dep_008469A4: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0078A1BC_1;
end;
TW0078A1BC_1 = class(TObject)

end;
TV0078A1BC = class(TObject)
  procedure dep_0078A10C(P0: TObject);
  procedure sub_0078A1BC(A: TW0078A1BC_0; B: Integer);
end;
implementation
function TW0078A1BC_0.dep_008469A4: Boolean;
begin Result := False; end;
function TW0078A1BC_0.dep_004C32FC(P0: Word; P1: Integer): TW0078A1BC_1;
begin Result := nil; end;
procedure TV0078A1BC.dep_0078A10C(P0: TObject);
begin end;
procedure TV0078A1BC.sub_0078A1BC(A: TW0078A1BC_0; B: Integer);
var L4: TW0078A1BC_1;
begin
  if not A.dep_008469A4 then Exit;
  L4 := A.dep_004C32FC(65535, 0);
  try
dep_0078A10C(L4);
finally
L4.Free;
end;
end;
end.

unit GB0072FC00;
interface
type
TW0072FC00_0 = class;
TW0072FC00_1 = class;
TV0072FC00 = class;
TW0072FC00_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TW0072FC00_1 = class(TObject)

end;
TV0072FC00 = class(TObject)
  function dep_0072FBCC: Integer;
  procedure sub_0072FC00(A: TW0072FC00_0);
end;
procedure dep_0072FACC(P0: TObject; P1: Integer);
implementation
function TW0072FC00_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW0072FC00_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
function TV0072FC00.dep_0072FBCC: Integer;
begin Result := 0; end;
procedure dep_0072FACC(P0: TObject; P1: Integer);
begin end;
procedure TV0072FC00.sub_0072FC00(A: TW0072FC00_0);
var L0: Integer; I1: Integer; L2: TW0072FC00_1;
begin
  if A = nil then Exit;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW0072FC00_1(dep_0072FBCC);
dep_0072FACC(L2, A.dep_00895D5C(I1));
end;
end;
end.

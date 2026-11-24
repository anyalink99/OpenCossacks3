unit GB007300C4P1;
interface
type
TW007300C4_0 = class;
TV007300C4 = class;
TW007300C4_2 = class;
TW007300C4_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV007300C4 = class(TObject)
  procedure dep_00425D38;
  function dep_007300B8: Integer;
  procedure sub_007300C4(A: TW007300C4_0);
end;
TW007300C4_2 = class(TObject)

end;
procedure dep_0072FF44(P0: TObject; P1: Integer);
implementation
function TW007300C4_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW007300C4_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV007300C4.dep_00425D38;
begin end;
function TV007300C4.dep_007300B8: Integer;
begin Result := 0; end;
procedure dep_0072FF44(P0: TObject; P1: Integer);
begin end;
procedure TV007300C4.sub_007300C4(A: TW007300C4_0);
var L0: Integer; L2: TW007300C4_2; I1: Integer;
begin
  if A = nil then Exit;
  dep_00425D38;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW007300C4_2(dep_007300B8);
dep_0072FF44(L2, A.dep_00895D5C(I1));
end;
end;
end.

unit GB0072F8C4;
interface
type
TV0072F8C4 = class;
TV0072F8C4 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072F7F4(P0: Integer): Integer;
  function sub_0072F8C4(A: Integer): Integer;
end;
implementation
function TV0072F8C4.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0072F8C4.dep_0072F7F4(P0: Integer): Integer;
begin Result := 0; end;
function TV0072F8C4.sub_0072F8C4(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if A = dep_0072F7F4(I1) then begin
Result := I1;
Break;
end;
end;
end;
end.

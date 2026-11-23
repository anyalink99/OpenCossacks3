unit GB004EE790;
{$G+}
interface
uses GC004EE790;
type
TV004EE790 = class;
TV004EE790 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004EE808(P0: Integer): Integer;
  procedure sub_004EE790(A: Integer);
end;
procedure dep_004EE52C(P0: Integer; P1: Integer);
implementation
function TV004EE790.dep_00425DDC: Integer;
begin Result := 0; end;
function TV004EE790.dep_004EE808(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_004EE52C(P0: Integer; P1: Integer);
begin end;
procedure TV004EE790.sub_004EE790(A: Integer);
var L0: Integer; I1: Integer;
begin
  if dep_00901B35 = 0 then Exit;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_004EE52C(dep_004EE808(I1), A);
end;
end;
end.

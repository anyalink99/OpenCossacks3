unit GB006FAD7C;
{$G+}
interface
uses GC006FAD7C;
type
TV006FAD7C = class(TObject) function sub_006FAD7C(A: Integer; B: Integer; S0: Integer; S1: Integer): Integer; end;
implementation
function TV006FAD7C.sub_006FAD7C(A: Integer; B: Integer; S0: Integer; S1: Integer): Integer;
begin
  if Integer(@dep_00905110) <> 0 then begin
Result := dep_00905110(S1, S0);
end else begin
Result := 0;
end;
end;
end.

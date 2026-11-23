unit GB006FAC48;
{$G+}
interface
uses GC006FAC48;
type
TV006FAC48 = class(TObject) function sub_006FAC48(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Integer; end;
implementation
function TV006FAC48.sub_006FAC48(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Integer;
begin
  if Integer(@dep_009050F8) <> 0 then begin
Result := dep_009050F8(S2, S1, S0);
end else begin
Result := 0;
end;
end;
end.

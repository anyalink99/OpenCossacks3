unit GB006F9004;
{$G+}
interface
uses GC006F9004;
type
TV006F9004 = class(TObject) function sub_006F9004(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Integer; end;
implementation
function TV006F9004.sub_006F9004(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Integer;
begin
  if Integer(@dep_00904A2C) <> 0 then begin
Result := dep_00904A2C(S2, S1, S0);
end else begin
Result := 0;
end;
end;
end.

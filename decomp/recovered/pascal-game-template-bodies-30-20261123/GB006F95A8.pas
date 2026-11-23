unit GB006F95A8;
{$G+}
interface
uses GC006F95A8;
type
TV006F95A8 = class(TObject) function sub_006F95A8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Integer; end;
implementation
function TV006F95A8.sub_006F95A8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Integer;
begin
  if Integer(@dep_00904A98) <> 0 then begin
Result := (dep_00904A98(S2, S1, S0) and 127);
end else begin
Result := 0;
end;
end;
end.

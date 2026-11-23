unit GB006F9814;
{$G+}
interface
uses GC006F9814;
type
TV006F9814 = class(TObject) function sub_006F9814(A: Integer; B: Integer; S0: Byte; S1: Integer): Integer; end;
implementation
function TV006F9814.sub_006F9814(A: Integer; B: Integer; S0: Byte; S1: Integer): Integer;
begin
  if Integer(@dep_00904ACC) <> 0 then begin
Result := dep_00904ACC(S1, S0);
end else begin
Result := 0;
end;
end;
end.

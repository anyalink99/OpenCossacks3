unit GB006F9034;
{$G+}
interface
uses GC006F9034;
type
TW006F9034_0 = ^TW006F9034_0R;
TW006F9034_0R = record
  F0: Integer;
end;
TV006F9034 = class(TObject) function sub_006F9034(A: Integer; B: Integer; S0: Integer; S1: TW006F9034_0; S2: Integer): Integer; end;
implementation
function TV006F9034.sub_006F9034(A: Integer; B: Integer; S0: Integer; S1: TW006F9034_0; S2: Integer): Integer;
begin
  if Integer(@dep_00904A30) <> 0 then begin
Result := dep_00904A30(S2, S1.F0, S0);
end else begin
Result := 0;
end;
end;
end.

unit GB006F97E4;
{$G+}
interface
uses GC006F97E4;
type
TW006F97E4_0 = ^TW006F97E4_0R;
TW006F97E4_0R = record
  F0: Integer;
end;
TV006F97E4 = class(TObject) function sub_006F97E4(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: TW006F97E4_0): Integer; end;
implementation
function TV006F97E4.sub_006F97E4(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: TW006F97E4_0): Integer;
begin
  if Integer(@dep_00904AC8) <> 0 then begin
Result := dep_00904AC8(S2.F0, S1, S0);
end else begin
Result := 0;
end;
end;
end.

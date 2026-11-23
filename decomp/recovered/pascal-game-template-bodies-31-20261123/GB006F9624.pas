unit GB006F9624;
{$G+}
interface
uses GC006F9624;
type
TW006F9624_0 = ^TW006F9624_0R;
TW006F9624_0R = record
  F0: Integer;
end;
TV006F9624 = class(TObject) function sub_006F9624(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: TW006F9624_0; S4: Integer; S5: Integer): Integer; end;
implementation
function TV006F9624.sub_006F9624(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: TW006F9624_0; S4: Integer; S5: Integer): Integer;
begin
  if Integer(@dep_00904AA0) <> 0 then begin
Result := (dep_00904AA0(S5, S4, S3.F0, S2, S1, S0) and 127);
end else begin
Result := 0;
end;
end;
end.

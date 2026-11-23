unit GB006865D4;
interface
type
TW006865D4_0 = ^TW006865D4_0R;
TW006865D4_1 = ^TW006865D4_1R;
TW006865D4_0R = record
  F0: Integer;
end;
TW006865D4_1R = record
  F0: Integer;
end;
TV006865D4 = class(TObject) function sub_006865D4(A: Integer; B: Integer; S0: Integer; S1: Integer): Integer; end;
var dep_008FC53C: TW006865D4_0;
var dep_008FC490: TW006865D4_1;
implementation
function TV006865D4.sub_006865D4(A: Integer; B: Integer; S0: Integer; S1: Integer): Integer;
var T0: TW006865D4_1;
begin
  dep_008FC53C.F0 := S1;
  T0 := dep_008FC490;
  T0.F0 := S0;
  Result := Integer(T0);
end;
end.

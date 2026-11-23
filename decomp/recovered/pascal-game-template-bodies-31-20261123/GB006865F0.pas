unit GB006865F0;
{$G+}
interface
uses GC006865F0;
type
TW006865F0_0 = ^TW006865F0_0R;
TW006865F0_1 = ^TW006865F0_1R;
TW006865F0_0R = record
  F0: Integer;
end;
TW006865F0_1R = record
  F0: Integer;
end;
TV006865F0 = class(TObject) function sub_006865F0(A: Integer; B: Integer; S0: TW006865F0_1; S1: TW006865F0_0): Integer; end;
implementation
function TV006865F0.sub_006865F0(A: Integer; B: Integer; S0: TW006865F0_1; S1: TW006865F0_0): Integer;
var T0: Integer;
begin
  S1.F0 := dep_008FA518;
  T0 := dep_008FA51C;
  S0.F0 := T0;
  Result := T0;
end;
end.

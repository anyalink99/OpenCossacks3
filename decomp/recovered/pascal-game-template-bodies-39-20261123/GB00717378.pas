unit GB00717378;
{$G+}
interface
uses GC00717378;
type
TW00717378_0 = ^TW00717378_0R;
TW00717378_0R = record
  F0: Byte;
end;
TV00717378 = class(TObject) function sub_00717378(A: Integer; B: TW00717378_0): Byte; end;
implementation
function TV00717378.sub_00717378(A: Integer; B: TW00717378_0): Byte;
var T0: Byte;
begin
  T0 := B.F0;
  dep_009038C4 := T0;
  Result := T0;
end;
end.

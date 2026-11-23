unit GB00518810;
interface
type
TW00518810_0 = class;
TV00518810 = class;
TW00518810_0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Byte;
end;
TV00518810 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Byte;
  procedure dep_0051732C(P0: TObject; P1: Byte);
  procedure sub_00518810(A: TW00518810_0);
end;
implementation
procedure TV00518810.dep_0051732C(P0: TObject; P1: Byte);
begin end;
procedure TV00518810.sub_00518810(A: TW00518810_0);
var T0: Byte;
begin
  T0 := A.F20;
  F20 := T0;
  dep_0051732C(A, T0);
end;
end.

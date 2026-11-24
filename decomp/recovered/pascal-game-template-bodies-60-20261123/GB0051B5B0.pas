unit GB0051B5B0;
interface
type
TW0051B5B0_0 = ^TW0051B5B0_0R;
TW0051B5B0_0R = record
  F0: Byte;
  F1: Byte;
  F2: Byte;
  Pad0: array[0..0] of Byte;
  F4: Byte;
  F5: Byte;
end;
const dep_0051B5CC: Byte = 0;
procedure sub_0051B5B0(A: TW0051B5B0_0);
implementation
procedure sub_0051B5B0(A: TW0051B5B0_0);
begin
  A.F0 := 0;
  A.F1 := 0;
  A.F2 := 0;
  A.F4 := 0;
  A.F5 := dep_0051B5CC;
end;
end.

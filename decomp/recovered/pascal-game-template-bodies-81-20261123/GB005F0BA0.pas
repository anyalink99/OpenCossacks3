unit GB005F0BA0;
//SYM TX.sub_005F0BA0
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Cardinal;
  Pad1: array[0..3] of Byte;
  F20: Int64;
  F28: Int64;
  F30: Int64;
  F38: Double;
  F40: Double;
  F48: Double;
  F50: Double;
  F58: Double;
  procedure sub_005F0BA0(P1, P2: Int64);
end;
implementation
procedure TX.sub_005F0BA0(P1, P2: Int64);
var C: Cardinal;
begin
  F38 := F20 / P2;
  F40 := F28 / P2;
  F48 := F30 / P2;
  C := F18;
  if C = 0 then
    F50 := 0
  else
    F50 := F20 / C;
  F50 := F50 / P2;
  F58 := F20 / P1;
end;
end.

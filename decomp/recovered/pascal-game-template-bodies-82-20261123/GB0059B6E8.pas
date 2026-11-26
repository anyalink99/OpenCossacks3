unit GB0059B6E8;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Double;
  F20: Double;
  constructor sub_0059B6E8;
end;
implementation
constructor TX.sub_0059B6E8;
begin
  F4 := 0;
  F8 := 0;
  F18 := 0;
  F20 := 0;
end;
end.

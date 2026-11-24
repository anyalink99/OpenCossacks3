unit GB007A4A74;
interface
type
TV007A4A74 = class;
TV007A4A74 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Double;
  F20: Byte;
  Pad1: array[0..2] of Byte;
  F24: Integer;
  procedure sub_007A4A74;
end;
implementation
procedure TV007A4A74.sub_007A4A74;
begin
  F20 := 2;
  F18 := 0;
  F24 := 0;
end;
end.

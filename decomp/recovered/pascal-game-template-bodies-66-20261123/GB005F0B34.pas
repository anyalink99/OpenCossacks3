unit GB005F0B34;
interface
type
TV005F0B34 = class;
TV005F0B34 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Int64;
  F10: Integer;
  Pad1: array[0..3] of Byte;
  F18: Integer;
  Pad2: array[0..3] of Byte;
  F20: Int64;
  F28: Int64;
  F30: Int64;
  F38: Double;
  F40: Double;
  F48: Double;
  F50: Double;
  F58: Double;
  procedure sub_005F0B34;
end;
implementation
procedure TV005F0B34.sub_005F0B34;
begin
  F18 := 0;
  F8 := 0;
  F20 := 0;
  F28 := 0;
  F30 := 0;
  F10 := 0;
  F38 := 0;
  F40 := 0;
  F48 := 0;
  F50 := 0;
  F58 := 0;
end;
end.

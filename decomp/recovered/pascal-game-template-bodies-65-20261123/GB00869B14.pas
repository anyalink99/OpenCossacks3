unit GB00869B14;
interface
type
TV00869B14 = class;
TP00869B14 = class(TObject) constructor Create; end;
TV00869B14 = class(TP00869B14)
  Pad0: array[0..275] of Byte;
  F118: Double;
  F120: Double;
  F128: Double;
  F130: Double;
  F138: Double;
  F140: Double;
  F148: Double;
  F150: Double;
  Pad1: array[0..23] of Byte;
  F170: Byte;
  F171: Byte;
  Pad2: array[0..1] of Byte;
  F174: AnsiString;
  Pad3: array[0..7] of Byte;
  F180: Integer;
  constructor Create;
end;
const dep_00869BE4: Byte = 7;
const dep_00869BE8: Byte = 0;
implementation
constructor TP00869B14.Create;
begin end;
constructor TV00869B14.Create;
begin
  inherited Create;
  F171 := dep_00869BE4;
  F180 := -1;
  F174 := '';
  F118 := 0;
  F120 := 0;
  F128 := 0;
  F130 := 0;
  F138 := 0;
  F140 := 0;
  F148 := 0;
  F150 := 0;
  F170 := dep_00869BE8;
end;
end.

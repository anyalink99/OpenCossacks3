unit GB005A6ADC;
interface
type TS8 = set of 0..7;
type
TV005A6ADC = class;
TP005A6ADC = class(TObject) constructor Create; end;
TV005A6ADC = class(TP005A6ADC)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..330] of Byte;
  F188: Integer;
  F18C: Integer;
  F190: Byte;
  Pad2: array[0..2] of Byte;
  F194: Integer;
  constructor Create;
end;
const dep_005A6B40: Byte = 9;
implementation
constructor TP005A6ADC.Create;
begin end;
constructor TV005A6ADC.Create;
begin
  inherited Create;
  F188 := -1;
  F194 := 0;
  F18C := 0;
  F190 := 1;
  F3C := Byte(TS8(F3C) + TS8(dep_005A6B40));
end;
end.

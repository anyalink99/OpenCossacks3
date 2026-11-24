unit GB007646F8;
interface
type TD004A9B84 = class(TObject) constructor dep_004A9B84; end; TD004A9B84C = class of TD004A9B84;
type TS8 = set of 0..7;
type
TV007646F8 = class;
TP007646F8 = class(TObject) constructor Create; end;
TV007646F8 = class(TP007646F8)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..98] of Byte;
  FA0: TD004A9B84;
  FA4: TD004A9B84;
  FA8: TD004A9B84;
  constructor Create;
end;
var dep_004A89AC: TD004A9B84C;
const dep_00764770: Byte = 8;
implementation
constructor TD004A9B84.dep_004A9B84;
begin end;
constructor TP007646F8.Create;
begin end;
constructor TV007646F8.Create;
begin
  inherited Create;
  FA0 := dep_004A89AC.dep_004A9B84;
  FA4 := dep_004A89AC.dep_004A9B84;
  FA8 := dep_004A89AC.dep_004A9B84;
  F3C := Byte(TS8(F3C) + TS8(dep_00764770));
end;
end.

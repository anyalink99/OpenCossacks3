unit GB005A6ECC;
interface
type TS8 = set of 0..7;
type
TV005A6ECC = class;
TP005A6ECC = class(TObject) constructor Create; end;
TV005A6ECC = class(TP005A6ECC)
  Pad0: array[0..363] of Byte;
  F170: Byte;
  Pad1: array[0..266] of Byte;
  F27C: Byte;
  Pad2: array[0..6] of Byte;
  F284: AnsiString;
  Pad3: array[0..3] of Byte;
  F28C: Byte;
  constructor Create;
end;
const dep_005A6F2C: Byte = 7;
implementation
constructor TP005A6ECC.Create;
begin end;
constructor TV005A6ECC.Create;
begin
  inherited Create;
  F170 := Byte(TS8(F170) + TS8(dep_005A6F2C));
  F27C := 124;
  F284 := '';
  F28C := 0;
end;
end.

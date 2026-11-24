unit GB004CED54;
interface
type TS8 = set of 0..7;
type
TV004CED54 = class;
TP004CED54 = class(TObject) constructor Create; end;
TV004CED54 = class(TP004CED54)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..122] of Byte;
  FB8: Boolean;
  constructor Create;
end;
const dep_004CED9C: Byte = 3;
implementation
constructor TP004CED54.Create;
begin end;
constructor TV004CED54.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_004CED9C));
  FB8 := False;
end;
end.

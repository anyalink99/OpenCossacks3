unit GB008893A8;
interface
type TS8 = set of 0..7;
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV008893A8 = class;
TP008893A8 = class(TObject) constructor Create; end;
TV008893A8 = class(TP008893A8)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..98] of Byte;
  FA0: TD00404544;
  Pad2: array[0..16] of Byte;
  FB5: Boolean;
  FB6: Boolean;
  FB7: Byte;
  Pad3: array[0..3] of Byte;
  FBC: Byte;
  constructor Create;
end;
const dep_00889418: Byte = 9;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP008893A8.Create;
begin end;
constructor TV008893A8.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_00889418));
  FB5 := True;
  FB6 := True;
  FB7 := 4;
  FA0 := dep_00422354.dep_00404544;
  FBC := 2;
end;
end.

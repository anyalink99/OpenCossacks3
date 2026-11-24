unit GB0087DBCC;
interface
type TS8 = set of 0..7;
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV0087DBCC = class;
TP0087DBCC = class(TObject) constructor Create; end;
TV0087DBCC = class(TP0087DBCC)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..98] of Byte;
  FA0: TD0089DD0C;
  constructor Create;
end;
const dep_0087DC20: Byte = 9;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0087DBCC.Create;
begin end;
constructor TV0087DBCC.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_0087DC20));
  FA0 := dep_0089D1DC.dep_0089DD0C;
end;
end.

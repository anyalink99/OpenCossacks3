unit GB0062891C;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV0062891C = class;
TP0062891C = class(TObject) constructor Create; end;
TV0062891C = class(TP0062891C)
  Pad0: array[0..7] of Byte;
  FC: TD0089DD0C;
  F10: Byte;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0062891C.Create;
begin end;
constructor TV0062891C.Create;
begin
  inherited Create;
  FC := dep_0089D1DC.dep_0089DD0C;
  F10 := 1;
end;
end.

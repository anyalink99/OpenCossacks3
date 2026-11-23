unit GB0089DD0C;
interface
type
TP0089DD0C = class(TObject) constructor Create; end;
TV0089DD0C = class(TP0089DD0C) Pad0: array[0..15] of Byte; F14: Integer; F18: Byte;  constructor Create; end;
implementation
constructor TP0089DD0C.Create;
begin end;
constructor TV0089DD0C.Create;
begin F18 := 1; inherited Create; F14 := 16; end;
end.

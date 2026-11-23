unit GB006148F0;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP006148F0 = class(TObject) constructor Create; end;
TV006148F0 = class(TP006148F0) Pad0: array[0..7] of Byte; FC: Byte; Pad1: array[0..2] of Byte; F10: TD0089DD0C;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP006148F0.Create;
begin end;
constructor TV006148F0.Create;
begin inherited Create; F10 := dep_0089D1DC.dep_0089DD0C; FC := 1; end;
end.

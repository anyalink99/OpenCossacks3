unit GB00729B7C;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00729B7C = class(TObject) constructor Create; end;
TV00729B7C = class(TP00729B7C) Pad0: array[0..7] of Byte; FC: AnsiString; F10: TD0089DD0C;  constructor Create; end;
var dep_00728680: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00729B7C.Create;
begin end;
constructor TV00729B7C.Create;
begin inherited Create; FC := ''; F10 := dep_00728680.dep_0089DD0C; end;
end.

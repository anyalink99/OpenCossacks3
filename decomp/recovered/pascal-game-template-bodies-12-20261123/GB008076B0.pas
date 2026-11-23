unit GB008076B0;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP008076B0 = class(TObject) constructor Create; end;
TV008076B0 = class(TP008076B0) Pad0: array[0..23] of Byte; F1C: AnsiString; F20: TD0089DD0C;  constructor Create; end;
var dep_00805F48: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP008076B0.Create;
begin end;
constructor TV008076B0.Create;
begin inherited Create; F1C := ''; F20 := dep_00805F48.dep_0089DD0C; end;
end.

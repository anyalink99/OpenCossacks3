unit GB005E0254;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP005E0254 = class(TObject) constructor Create; end;
TV005E0254 = class(TP005E0254) Pad0: array[0..7] of Byte; FC: AnsiString; F10: TD0089DD0C;  constructor Create; end;
var dep_005DFD8C: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP005E0254.Create;
begin end;
constructor TV005E0254.Create;
begin inherited Create; FC := ''; F10 := dep_005DFD8C.dep_0089DD0C; end;
end.

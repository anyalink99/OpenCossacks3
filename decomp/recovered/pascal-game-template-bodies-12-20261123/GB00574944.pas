unit GB00574944;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00574944 = class(TObject) constructor Create; end;
TV00574944 = class(TP00574944) F4: TD0089DD0C;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00574944.Create;
begin end;
constructor TV00574944.Create;
begin inherited Create; F4 := dep_0089D1DC.dep_0089DD0C; end;
end.

unit GB005DEE54;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP005DEE54 = class(TObject) constructor Create; end;
TV005DEE54 = class(TP005DEE54) F4: TD0089DD0C; F8: AnsiString;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP005DEE54.Create;
begin end;
constructor TV005DEE54.Create;
begin inherited Create; F4 := dep_0089D1DC.dep_0089DD0C; F8 := ''; end;
end.

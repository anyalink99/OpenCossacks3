unit GB005DDECC;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP005DDECC = class(TObject) constructor Create; end;
TV005DDECC = class(TP005DDECC) F4: TD0089DD0C; F8: AnsiString; FC: Integer; F10: Byte;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP005DDECC.Create;
begin end;
constructor TV005DDECC.Create;
begin inherited Create; F4 := dep_0089D1DC.dep_0089DD0C; F8 := ''; FC := 0; F10 := 0; end;
end.

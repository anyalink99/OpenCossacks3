unit GB005A1EDC;
interface
type
TD004EED98 = class(TObject) constructor dep_004EED98(A: TObject); end;
TD004EED98C = class of TD004EED98;
TP005A1EDC = class(TObject) constructor Create(C: TClass); end;
TV005A1EDC = class(TP005A1EDC) Pad0: array[0..19] of Byte; F18: TD004EED98; F1C: AnsiString;  constructor Create; end;
var dep_005A1ACC: TClass;
var dep_004E8A78: TD004EED98C;
implementation
constructor TD004EED98.dep_004EED98(A: TObject);
begin end;
constructor TP005A1EDC.Create(C: TClass);
begin end;
constructor TV005A1EDC.Create;
begin inherited Create(dep_005A1ACC); F18 := dep_004E8A78.dep_004EED98(nil); F1C := ''; end;
end.

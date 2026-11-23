unit GB005A4620;
interface
type
TP005A4620 = class(TObject) constructor Create(C: TClass); end;
TV005A4620 = class(TP005A4620) constructor Create; end;
var dep_005A3F10: TClass;
implementation
constructor TP005A4620.Create(C: TClass);
begin end;
constructor TV005A4620.Create;
begin inherited Create(dep_005A3F10); end;
end.

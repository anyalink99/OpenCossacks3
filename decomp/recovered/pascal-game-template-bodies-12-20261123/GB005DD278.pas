unit GB005DD278;
interface
type
TP005DD278 = class(TObject) constructor Create(C: TClass); end;
TV005DD278 = class(TP005DD278) Pad0: array[0..19] of Byte; F18: AnsiString;  constructor Create; end;
var dep_005DCD0C: TClass;
implementation
constructor TP005DD278.Create(C: TClass);
begin end;
constructor TV005DD278.Create;
begin inherited Create(dep_005DCD0C); F18 := ''; end;
end.

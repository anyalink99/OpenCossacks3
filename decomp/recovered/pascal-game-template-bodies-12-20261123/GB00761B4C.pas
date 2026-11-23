unit GB00761B4C;
interface
type
TP00761B4C = class(TObject) constructor Create(C: TClass); end;
TV00761B4C = class(TP00761B4C) Pad0: array[0..19] of Byte; F18: Integer;  constructor Create; end;
var dep_0075F000: TClass;
implementation
constructor TP00761B4C.Create(C: TClass);
begin end;
constructor TV00761B4C.Create;
begin inherited Create(dep_0075F000); F18 := 0; end;
end.

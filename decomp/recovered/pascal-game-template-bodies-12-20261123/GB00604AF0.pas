unit GB00604AF0;
interface
type
TP00604AF0 = class(TObject) constructor Create(C: TClass); end;
TV00604AF0 = class(TP00604AF0) Pad0: array[0..19] of Byte; F18: Pointer;  constructor Create(A: TObject); end;
var dep_006040E8: TClass;
implementation
constructor TP00604AF0.Create(C: TClass);
begin end;
constructor TV00604AF0.Create(A: TObject);
begin F18 := A; inherited Create(dep_006040E8); end;
end.

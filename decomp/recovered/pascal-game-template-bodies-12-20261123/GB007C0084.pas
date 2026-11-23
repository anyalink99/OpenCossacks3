unit GB007C0084;
interface
type
TP007C0084 = class(TObject) constructor Create(C: TClass); end;
TV007C0084 = class(TP007C0084) Pad0: array[0..19] of Byte; F18: Pointer;  constructor Create(A: TObject); end;
var dep_007AF5E8: TClass;
implementation
constructor TP007C0084.Create(C: TClass);
begin end;
constructor TV007C0084.Create(A: TObject);
begin inherited Create(dep_007AF5E8); F18 := A; end;
end.

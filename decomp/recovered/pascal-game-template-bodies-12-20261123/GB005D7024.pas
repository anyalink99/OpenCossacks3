unit GB005D7024;
interface
type
TP005D7024 = class(TObject) constructor Create(C: TClass); end;
TV005D7024 = class(TP005D7024) Pad0: array[0..19] of Byte; F18: Pointer;  constructor Create(A: TObject); end;
var dep_005D6388: TClass;
implementation
constructor TP005D7024.Create(C: TClass);
begin end;
constructor TV005D7024.Create(A: TObject);
begin F18 := A; inherited Create(dep_005D6388); end;
end.

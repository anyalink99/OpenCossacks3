unit GB005D901C;
interface
type
TP005D901C = class(TObject) constructor Create(C: TClass); end;
TV005D901C = class(TP005D901C) Pad0: array[0..19] of Byte; F18: Pointer; F1C: Byte; Pad1: array[0..2] of Byte; F20: Single; F24: Integer; F28: Single;  constructor Create(A: TObject); end;
var dep_005D6D98: TClass;
implementation
constructor TP005D901C.Create(C: TClass);
begin end;
constructor TV005D901C.Create(A: TObject);
begin F18 := A; inherited Create(dep_005D6D98); F1C := 1; F20 := 0.5; F24 := 0; F28 := 1.0; end;
end.

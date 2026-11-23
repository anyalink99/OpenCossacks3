unit GB006058C8;
interface
type
TP006058C8 = class(TObject) constructor Create(C: TClass); end;
TV006058C8 = class(TP006058C8) Pad0: array[0..19] of Byte; F18: Pointer;  constructor Create(A: TObject); end;
var dep_00604390: TClass;
implementation
constructor TP006058C8.Create(C: TClass);
begin end;
constructor TV006058C8.Create(A: TObject);
begin F18 := A; inherited Create(dep_00604390); end;
end.

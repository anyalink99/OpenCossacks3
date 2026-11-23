unit GB008602EC;
interface
type
TP008602EC = class(TObject) constructor Create(C: TClass); end;
TV008602EC = class(TP008602EC) Pad0: array[0..19] of Byte; F18: Pointer;  constructor Create(A: TObject); end;
var dep_0085FAC4: TClass;
implementation
constructor TP008602EC.Create(C: TClass);
begin end;
constructor TV008602EC.Create(A: TObject);
begin F18 := A; inherited Create(dep_0085FAC4); end;
end.

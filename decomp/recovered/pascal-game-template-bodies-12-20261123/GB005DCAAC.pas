unit GB005DCAAC;
interface
type
TP005DCAAC = class(TObject) constructor Create(C: TClass); end;
TV005DCAAC = class(TP005DCAAC) Pad0: array[0..19] of Byte; F18: Integer;  constructor Create; end;
var dep_005DC7D4: TClass;
implementation
constructor TP005DCAAC.Create(C: TClass);
begin end;
constructor TV005DCAAC.Create;
begin inherited Create(dep_005DC7D4); F18 := 0; end;
end.

unit GB00768D58;
interface
type
TP00768D58 = class(TObject) constructor Create(C: TClass); end;
TV00768D58 = class(TP00768D58) Pad0: array[0..19] of Byte; F18: Integer;  constructor Create; end;
var dep_007664A0: TClass;
implementation
constructor TP00768D58.Create(C: TClass);
begin end;
constructor TV00768D58.Create;
begin inherited Create(dep_007664A0); F18 := 0; end;
end.

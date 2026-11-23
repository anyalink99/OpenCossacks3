unit GB0084929C;
interface
type
TP0084929C = class(TObject) constructor Create(C: TClass); end;
TV0084929C = class(TP0084929C) Pad0: array[0..19] of Byte; F18: Integer;  constructor Create; end;
var dep_00848588: TClass;
implementation
constructor TP0084929C.Create(C: TClass);
begin end;
constructor TV0084929C.Create;
begin inherited Create(dep_00848588); F18 := 0; end;
end.

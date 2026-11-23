unit GB0071BF28;
interface
type
TP0071BF28 = class(TObject) constructor Create(C: TClass); end;
TV0071BF28 = class(TP0071BF28) Pad0: array[0..19] of Byte; F18: Integer;  constructor Create; end;
var dep_0071B990: TClass;
implementation
constructor TP0071BF28.Create(C: TClass);
begin end;
constructor TV0071BF28.Create;
begin inherited Create(dep_0071B990); F18 := 0; end;
end.

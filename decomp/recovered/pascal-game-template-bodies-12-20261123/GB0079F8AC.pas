unit GB0079F8AC;
interface
type
TD0079AD10 = class(TObject) constructor dep_0079AD10(A: TObject); end;
TD0079AD10C = class of TD0079AD10;
TP0079F8AC = class(TObject) constructor Create; end;
TV0079F8AC = class(TP0079F8AC) Pad0: array[0..67] of Byte; F48: TD0079AD10; F4C: Integer; F50: Integer; F54: Integer; F58: Integer; F5C: Integer;  constructor Create; end;
var dep_0079135C: TD0079AD10C;
implementation
constructor TD0079AD10.dep_0079AD10(A: TObject);
begin end;
constructor TP0079F8AC.Create;
begin end;
constructor TV0079F8AC.Create;
begin inherited Create; F48 := dep_0079135C.dep_0079AD10(nil); F4C := 2147483647; F54 := 2147483647; F50 := -2147483647; F58 := -2147483647; F5C := 1; end;
end.

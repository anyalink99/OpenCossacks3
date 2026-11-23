unit GB0058B2D8;
interface
type
TP0058B2D8 = class(TObject) constructor Create(C: TClass); end;
TV0058B2D8 = class(TP0058B2D8) Pad0: array[0..19] of Byte; F18: Byte; F19: Byte; F1A: Byte; Pad1: array[0..0] of Byte; F1C: Single; F20: Integer; F24: Integer; F28: Integer; F2C: Integer; F30: AnsiString;  constructor Create; end;
var dep_0058ADA0: TClass;
implementation
constructor TP0058B2D8.Create(C: TClass);
begin end;
constructor TV0058B2D8.Create;
begin inherited Create(dep_0058ADA0); F18 := 0; F19 := 0; F1A := 1; F1C := 1.0; F20 := 1000; F24 := 21; F28 := 7; F2C := 0; F30 := ''; end;
end.

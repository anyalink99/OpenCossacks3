unit GB007E9C98;
interface
type
TD007E8958 = class(TObject) constructor dep_007E8958; end;
TD007E8958C = class of TD007E8958;
TD007E6D5C = class(TObject) constructor dep_007E6D5C(A: TObject); end;
TD007E6D5CC = class of TD007E6D5C;
TP007E9C98 = class(TObject) constructor Create(C: TClass); end;
TV007E9C98 = class(TP007E9C98) Pad0: array[0..19] of Byte; F18: AnsiString; F1C: Integer; F20: Integer; F24: Integer; F28: Single; Pad1: array[0..271] of Byte; F13C: TD007E8958; F140: TD007E6D5C;  constructor Create; end;
var dep_007E63A4: TClass;
var dep_007E6310: TD007E8958C;
var dep_007E6204: TD007E6D5CC;
implementation
constructor TD007E8958.dep_007E8958;
begin end;
constructor TD007E6D5C.dep_007E6D5C(A: TObject);
begin end;
constructor TP007E9C98.Create(C: TClass);
begin end;
constructor TV007E9C98.Create;
begin inherited Create(dep_007E63A4); F18 := ''; F1C := 0; F20 := -1; F24 := 10000; F28 := 0; F13C := dep_007E6310.dep_007E8958; F140 := dep_007E6204.dep_007E6D5C(Self); end;
end.

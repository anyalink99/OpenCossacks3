unit GB0088CE30;
interface
type
TD004C05A4 = class(TObject) constructor dep_004C05A4; end;
TD004C05A4C = class of TD004C05A4;
TP0088CE30 = class(TObject) constructor Create; end;
TV0088CE30 = class(TP0088CE30) Pad0: array[0..87] of Byte; F5C: Byte; Pad1: array[0..90] of Byte; FB8: TD004C05A4; Pad2: array[0..43] of Byte; FE8: Single; Pad3: array[0..7] of Byte; FF4: Integer; FF8: AnsiString; FFC: Integer; F100: Byte;  constructor Create; end;
var dep_004BF3A8: TD004C05A4C;
implementation
constructor TD004C05A4.dep_004C05A4;
begin end;
constructor TP0088CE30.Create;
begin end;
constructor TV0088CE30.Create;
begin inherited Create; FB8 := dep_004BF3A8.dep_004C05A4; F100 := 0; FE8 := 1.0; FF4 := 0; FF8 := ''; FFC := 0; F5C := 1; end;
end.

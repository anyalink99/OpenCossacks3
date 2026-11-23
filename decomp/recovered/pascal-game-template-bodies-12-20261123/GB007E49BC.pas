unit GB007E49BC;
interface
type
TD004A9B84 = class(TObject) constructor dep_004A9B84; end;
TD004A9B84C = class of TD004A9B84;
TP007E49BC = class(TObject) constructor Create; end;
TV007E49BC = class(TP007E49BC) Pad0: array[0..23] of Byte; F1C: TD004A9B84; F20: Single; F24: Single;  constructor Create; end;
var dep_004A89AC: TD004A9B84C;
implementation
constructor TD004A9B84.dep_004A9B84;
begin end;
constructor TP007E49BC.Create;
begin end;
constructor TV007E49BC.Create;
begin inherited Create; F1C := dep_004A89AC.dep_004A9B84; F20 := 0; F24 := 0; end;
end.

unit GB0082AAB4;
interface
type
TD004A9B84 = class(TObject) constructor dep_004A9B84; end;
TD004A9B84C = class of TD004A9B84;
TP0082AAB4 = class(TObject) constructor Create; end;
TV0082AAB4 = class(TP0082AAB4) Pad0: array[0..287] of Byte; F124: TD004A9B84; F128: TD004A9B84; F12C: Integer; F130: Single; F134: Integer; F138: Integer; procedure dep_0082ABE0; constructor Create; end;
var dep_00828794: TD004A9B84C;
implementation
constructor TD004A9B84.dep_004A9B84;
begin end;
constructor TP0082AAB4.Create;
begin end;
procedure TV0082AAB4.dep_0082ABE0;
begin end;
constructor TV0082AAB4.Create;
begin inherited Create; F124 := dep_00828794.dep_004A9B84; F128 := dep_00828794.dep_004A9B84; dep_0082ABE0; F130 := 1.0; F134 := 0; F138 := 0; F12C := 0; end;
end.

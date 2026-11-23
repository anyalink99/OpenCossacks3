unit GB00575CB8;
interface
type
TD004AA4E4 = class(TObject) constructor dep_004AA4E4; end;
TD004AA4E4C = class of TD004AA4E4;
TD004AA724 = class(TObject) constructor dep_004AA724; end;
TD004AA724C = class of TD004AA724;
TP00575CB8 = class(TObject) constructor Create; end;
TV00575CB8 = class(TP00575CB8) F4: TD004AA4E4; F8: TD004AA724; FC: TD004AA4E4; F10: Integer; F14: Integer; F18: Integer; F1C: Single; F20: Integer; F24: Integer; F28: Single; F2C: Integer; F30: Integer; F34: Single;  constructor Create; end;
var dep_004A8D5C: TD004AA4E4C;
var dep_004A8E2C: TD004AA724C;
implementation
constructor TD004AA4E4.dep_004AA4E4;
begin end;
constructor TD004AA724.dep_004AA724;
begin end;
constructor TP00575CB8.Create;
begin end;
constructor TV00575CB8.Create;
begin inherited Create; F4 := dep_004A8D5C.dep_004AA4E4; F8 := dep_004A8E2C.dep_004AA724; FC := dep_004A8D5C.dep_004AA4E4; F10 := 0; F14 := 0; F18 := 0; F1C := 1.0; F20 := 0; F24 := 0; F28 := 1.0; F2C := 0; F30 := 1; F34 := 1.0; end;
end.

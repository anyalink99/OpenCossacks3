unit GB0083E648;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP0083E648 = class(TObject) constructor Create; end;
TV0083E648 = class(TP0083E648) Pad0: array[0..15] of Byte; F14: TD00404544; F18: Byte; Pad1: array[0..2] of Byte; F1C: TD00404544; F20: TD00404544; F24: TD00404544; F28: TD00404544;  constructor Create; end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP0083E648.Create;
begin end;
constructor TV0083E648.Create;
begin inherited Create; F14 := dep_004229D8.dep_00404544; F18 := 0; F1C := dep_004229D8.dep_00404544; F20 := dep_004229D8.dep_00404544; F24 := dep_004229D8.dep_00404544; F28 := dep_004229D8.dep_00404544; end;
end.

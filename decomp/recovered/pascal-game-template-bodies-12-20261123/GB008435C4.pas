unit GB008435C4;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP008435C4 = class(TObject) constructor Create; end;
TV008435C4 = class(TP008435C4) Pad0: array[0..23] of Byte; F1C: TD00404544; Pad1: array[0..7] of Byte; F28: TD00404544;  constructor Create; end;
var dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP008435C4.Create;
begin end;
constructor TV008435C4.Create;
begin inherited Create; F1C := dep_004229D8.dep_00404544; F28 := dep_004229D8.dep_00404544; end;
end.

unit GB00860FDC;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP00860FDC = class(TObject) constructor Create; end;
TV00860FDC = class(TP00860FDC) Pad0: array[0..43] of Byte; F30: TD00404544; F34: Integer; F38: Integer; F3C: Byte;  constructor Create; end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP00860FDC.Create;
begin end;
constructor TV00860FDC.Create;
begin inherited Create; F30 := dep_00422354.dep_00404544; F34 := 0; F38 := 0; F3C := 0; end;
end.

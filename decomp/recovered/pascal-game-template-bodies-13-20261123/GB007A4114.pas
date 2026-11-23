unit GB007A4114;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TD00890780 = class(TObject) constructor dep_00890780(A: TObject); end;
TD00890780C = class of TD00890780;
TP007A4114 = class(TObject) constructor Create; end;
TV007A4114 = class(TP007A4114) Pad0: array[0..31] of Byte; F24: TD00404544; Pad1: array[0..15] of Byte; F38: TD00890780;  constructor Create; end;
var dep_004229D8: TD00404544C;
var dep_00890314: TD00890780C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TD00890780.dep_00890780(A: TObject);
begin end;
constructor TP007A4114.Create;
begin end;
constructor TV007A4114.Create;
begin inherited Create; F24 := dep_004229D8.dep_00404544; F38 := dep_00890314.dep_00890780(nil); end;
end.

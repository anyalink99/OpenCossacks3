unit GB0053C250;
interface
type
TD004EED98 = class(TObject) constructor dep_004EED98(A: TObject); end;
TD004EED98C = class of TD004EED98;
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TD0053C10C = class(TObject) constructor dep_0053C10C(A: TObject); end;
TD0053C10CC = class of TD0053C10C;
TP0053C250 = class(TObject) constructor Create; end;
TV0053C250 = class(TP0053C250) Pad0: array[0..43] of Byte; F30: TD004EED98; F34: Integer; F38: Integer; F3C: TD00404544; Pad1: array[0..11] of Byte; F4C: TD0053C10C; F50: AnsiString; procedure dep_0053CF08(V: Integer); constructor Create; end;
var dep_004E8A78: TD004EED98C;
var dep_00422354: TD00404544C;
var dep_0053ADF0: TD0053C10CC;
implementation
constructor TD004EED98.dep_004EED98(A: TObject);
begin end;
constructor TD00404544.dep_00404544;
begin end;
constructor TD0053C10C.dep_0053C10C(A: TObject);
begin end;
constructor TP0053C250.Create;
begin end;
procedure TV0053C250.dep_0053CF08(V: Integer);
begin end;
constructor TV0053C250.Create;
begin inherited Create; F30 := dep_004E8A78.dep_004EED98(nil); F34 := 1; F38 := 1; F3C := dep_00422354.dep_00404544; dep_0053CF08(256); F4C := dep_0053ADF0.dep_0053C10C(Self); F50 := ''; end;
end.

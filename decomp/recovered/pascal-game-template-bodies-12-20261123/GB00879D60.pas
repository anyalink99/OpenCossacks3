unit GB00879D60;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP00879D60 = class(TObject) constructor Create; end;
TV00879D60 = class(TP00879D60) Pad0: array[0..43] of Byte; F30: TD00404544; F34: Integer; F38: Integer; F3C: AnsiString; Pad1: array[0..15] of Byte; F50: Integer; procedure dep_0089072C; constructor Create; end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP00879D60.Create;
begin end;
procedure TV00879D60.dep_0089072C;
begin end;
constructor TV00879D60.Create;
begin inherited Create; F30 := dep_00422354.dep_00404544; dep_0089072C; F34 := 0; F38 := 0; F3C := ''; F50 := 0; end;
end.

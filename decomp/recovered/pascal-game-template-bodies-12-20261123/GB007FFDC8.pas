unit GB007FFDC8;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP007FFDC8 = class(TObject) constructor Create; end;
TV007FFDC8 = class(TP007FFDC8) Pad0: array[0..43] of Byte; F30: TD00404544; F34: Integer; F38: Integer; F3C: AnsiString; procedure dep_0089072C; constructor Create; end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP007FFDC8.Create;
begin end;
procedure TV007FFDC8.dep_0089072C;
begin end;
constructor TV007FFDC8.Create;
begin inherited Create; F30 := dep_00422354.dep_00404544; dep_0089072C; F34 := 0; F38 := 0; F3C := ''; end;
end.

unit GB0087E48C;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TP0087E48C = class(TObject) constructor Create; end;
TV0087E48C = class(TP0087E48C) Pad0: array[0..43] of Byte; F30: TD00404544; Pad1: array[0..3] of Byte; F38: Integer; F3C: Integer; Pad2: array[0..3] of Byte; F44: Integer; F48: AnsiString; procedure dep_0089072C; procedure dep_0087E6F0; constructor Create; end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP0087E48C.Create;
begin end;
procedure TV0087E48C.dep_0089072C;
begin end;
procedure TV0087E48C.dep_0087E6F0;
begin end;
constructor TV0087E48C.Create;
begin inherited Create; F30 := dep_00422354.dep_00404544; dep_0089072C; F3C := 64; F44 := 0; F38 := 0; F48 := ''; dep_0087E6F0; end;
end.

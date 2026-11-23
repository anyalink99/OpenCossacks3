unit GB008707F0;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TD004AA804 = class(TObject) constructor dep_004AA804; end;
TD004AA804C = class of TD004AA804;
TD004F0DF4 = class(TObject) constructor dep_004F0DF4(A: TObject); end;
TD004F0DF4C = class of TD004F0DF4;
TP008707F0 = class(TObject) constructor Create; end;
TV008707F0 = class(TP008707F0) Pad0: array[0..43] of Byte; F30: TD00404544; F34: TD004AA804; F38: TD004F0DF4; F3C: AnsiString; F40: Integer; F44: TD0089DD0C;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
var dep_004229D8: TD00404544C;
var dep_004A8EF4: TD004AA804C;
var dep_004E9064: TD004F0DF4C;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TD00404544.dep_00404544;
begin end;
constructor TD004AA804.dep_004AA804;
begin end;
constructor TD004F0DF4.dep_004F0DF4(A: TObject);
begin end;
constructor TP008707F0.Create;
begin end;
constructor TV008707F0.Create;
begin inherited Create; F44 := dep_0089D1DC.dep_0089DD0C; F30 := dep_004229D8.dep_00404544; F34 := dep_004A8EF4.dep_004AA804; F38 := dep_004E9064.dep_004F0DF4(Self); F3C := ''; F40 := 0; end;
end.

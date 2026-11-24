unit GB007F8F08;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV007F8F08 = class;
TP007F8F08 = class(TObject) constructor Create; end;
TV007F8F08 = class(TP007F8F08)
  Pad0: array[0..43] of Byte;
  F30: TD00404544;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  F40: Integer;
  Pad1: array[0..3] of Byte;
  F48: Double;
  F50: Byte;
  procedure dep_0089072C;
  constructor Create;
end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TV007F8F08.dep_0089072C;
begin end;
constructor TP007F8F08.Create;
begin end;
constructor TV007F8F08.Create;
begin
  inherited Create;
  F30 := dep_00422354.dep_00404544;
  dep_0089072C;
  F34 := 0;
  F38 := 0;
  F3C := '';
  F40 := 0;
  F48 := 0;
  F50 := 0;
end;
end.

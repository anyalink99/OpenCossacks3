unit GB007491E8;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV007491E8 = class;
TP007491E8 = class(TObject) constructor Create; end;
TV007491E8 = class(TP007491E8)
  Pad0: array[0..7] of Byte;
  FC: TD00404544;
  constructor Create;
end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TP007491E8.Create;
begin end;
constructor TV007491E8.Create;
begin
  inherited Create;
  FC := dep_00422354.dep_00404544;
end;
end.

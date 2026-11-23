unit GB0059980C;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV0059980C = class;
TV0059980C = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TD00404544;
  F34: Integer;
  F38: Byte;
  constructor Create;
end;
var dep_00422354: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
constructor TV0059980C.Create;
begin
  F30 := dep_00422354.dep_00404544;
  F34 := -1;
  F38 := 1;
end;
end.

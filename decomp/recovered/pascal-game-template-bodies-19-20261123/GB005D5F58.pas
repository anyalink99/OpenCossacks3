unit GB005D5F58;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV005D5F58 = class;
TV005D5F58 = class(TObject)
  F4: TD0089DD0C;
  F8: Integer;
  Pad0: array[0..7] of Byte;
  F14: Integer;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV005D5F58.Create;
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := -1;
  F14 := 0;
end;
end.

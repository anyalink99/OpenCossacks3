unit GB00729E94;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV00729E94 = class;
TV00729E94 = class(TObject)
  F4: AnsiString;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TD0089DD0C;
  constructor Create;
end;
var dep_0057744C: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV00729E94.Create;
begin
  F4 := '';
  F8 := 0;
  FC := 0;
  F10 := 0;
  F14 := dep_0057744C.dep_0089DD0C;
end;
end.

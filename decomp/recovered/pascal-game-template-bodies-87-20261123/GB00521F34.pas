unit GB00521F34;
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
  F1C: TObject;
  F20: TObject;
  F24: TObject;
  F28: TObject;
  F2C: TObject;
  procedure M;
end;
var dep_00521410: TClass;
implementation
procedure TX.M;
begin
  F24 := dep_00521410.Create;
  F28 := dep_00521410.Create;
  F2C := dep_00521410.Create;
  F18 := F24;
  F1C := F28;
  F20 := F2C;
end;
end.

unit GB00749F94;
interface
type TD00749C2C = class(TObject) constructor dep_00749C2C; end; TD00749C2CC = class of TD00749C2C;
type
TV00749F94 = class;
TP00749F94 = class(TObject) constructor Create; end;
TV00749F94 = class(TP00749F94)
  Pad0: array[0..23] of Byte;
  F1C: TD00749C2C;
  constructor Create;
end;
var dep_00748CA8: TD00749C2CC;
implementation
constructor TD00749C2C.dep_00749C2C;
begin end;
constructor TP00749F94.Create;
begin end;
constructor TV00749F94.Create;
begin
  inherited Create;
  F1C := dep_00748CA8.dep_00749C2C;
end;
end.

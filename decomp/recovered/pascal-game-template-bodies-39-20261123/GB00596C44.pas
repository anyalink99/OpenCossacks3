unit GB00596C44;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type TD008707F0 = class(TObject) constructor dep_008707F0(P0: Integer); end; TD008707F0C = class of TD008707F0;
type
TV00596C44 = class;
TV00596C44 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  Pad1: array[0..10] of Byte;
  F14: TD0089DD0C;
  F18: TD008707F0;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_008702A4: TD008707F0C;
implementation
constructor TD008707F0.dep_008707F0(P0: Integer);
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV00596C44.Create;
begin
  F14 := dep_0089D1DC.dep_0089DD0C;
  F18 := dep_008702A4.dep_008707F0(0);
  F8 := 1;
end;
end.

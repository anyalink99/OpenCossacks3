unit GC007CA8D8;
interface
type
TG3 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
end;
TG2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TG3;
end;
TG = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TG2;
end;
var dep_008FA508: TG;
implementation
end.

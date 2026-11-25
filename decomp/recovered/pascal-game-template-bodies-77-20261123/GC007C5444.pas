unit GC007C5444;
interface
type
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
end;
T5C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
end;
TG = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
var dep_008FA508: TG;
implementation
end.

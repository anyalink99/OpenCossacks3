unit GC00704C98;
interface
type
TW2 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TW0 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TW2;
end;
var dep_008F4D44: TW0;
implementation
end.

unit GC007CA4F8;
interface
type
TPt = record X, Y: Single; end;
TG = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TPt;
  FE0: TPt;
end;
var
  dep_008FA508: TG;
implementation
end.

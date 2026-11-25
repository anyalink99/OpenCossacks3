unit GC007C34C8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
T70 = class(TObject)
  procedure dep_0050B6D4(var V: TVec4);
end;
TG = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: T70;
end;
var dep_008FA508: TG;
var dep_008F4A98, dep_008F4A74, dep_008F4A68: TVec3;
implementation
procedure T70.dep_0050B6D4(var V: TVec4); begin end;
end.

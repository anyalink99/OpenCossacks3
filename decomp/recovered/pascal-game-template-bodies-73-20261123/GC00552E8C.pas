unit GC00552E8C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TQuat = record X, Y, Z, W: Single; end;
TMat = record R: array[0..2] of TVec4; T: TVec3; W: Single; end;
var dep_008F4B44: TMat;
implementation
end.

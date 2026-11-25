unit GC007C6E28;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR8 = record A, B: Integer; end;
T154 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TObject;
  function dep_00870094(A: Integer): TObject;
end;
TG50 = class(TObject)
  Pad0: array[0..335] of Byte;
  F154: T154;
end;
TG = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TG50;
  Pad1: array[0..139] of Byte;
  FE0: TR8;
end;
var dep_008FA508: TG;
implementation
function T154.dep_00870094(A: Integer): TObject; begin Result := nil; end;
end.

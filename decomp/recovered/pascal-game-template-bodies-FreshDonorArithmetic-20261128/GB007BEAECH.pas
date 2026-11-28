unit GB007BEAECH;
interface
type
T14 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  Pad1: array[0..$88-$18-1] of Byte;
  F88: Single;
  function sub_007BEAEC: Single;
end;
implementation
function TX.sub_007BEAEC: Single;
var N, M: Integer;
begin
  M := F14.F3C;
  Result := (F14.F40 - M + 1) * F88;
end;
end.

unit GB007BEAC4H;
interface
type
T14 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  F48: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: T14;
  Pad1: array[0..$8C-$18-1] of Byte;
  F8C: Single;
  function sub_007BEAC4: Single;
end;
implementation
function TX.sub_007BEAC4: Single;
var N, M: Integer;
begin
  M := F14.F48;
  Result := (F14.F44 - M + 1) * F8C;
end;
end.

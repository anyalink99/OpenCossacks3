unit GB0076C710;
interface
type
TV0076C710 = class;
TW0076C710_1 = class;
TV0076C710 = class(TObject)
  Pad0: array[0..855] of Byte;
  F35C: TW0076C710_1;
  Pad1: array[0..31] of Byte;
  F380: Byte;
  procedure sub_0076C710;
end;
TW0076C710_1 = class(TObject)
  Pad0: array[0..111] of Byte;
  F74: Byte;
end;
implementation
procedure TV0076C710.sub_0076C710;
var T0: TW0076C710_1;
begin
  T0 := F35C;
  if Pointer(T0) = nil then Exit;
  if T0.F74 <> 2 then Exit;
  F380 := 1;
end;
end.

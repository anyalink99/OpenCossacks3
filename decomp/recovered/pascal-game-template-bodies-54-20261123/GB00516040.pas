unit GB00516040;
interface
type
TW00516040_0 = class;
TW00516040_1 = class;
TW00516040_0 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Byte;
end;
TW00516040_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00516040_0;
end;
TV00516040 = class(TObject) procedure sub_00516040(A: TW00516040_1); end;
const dep_00516050: Byte = 0;
implementation
procedure TV00516040.sub_00516040(A: TW00516040_1);
begin
  A.F18.F40 := dep_00516050;
end;
end.

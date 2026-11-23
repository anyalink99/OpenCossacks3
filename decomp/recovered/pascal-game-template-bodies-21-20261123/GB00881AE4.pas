unit GB00881AE4;
interface
type
TV00881AE4 = class;
TW00881AE4_1 = class;
TV00881AE4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00881AE4_1;
  procedure sub_00881AE4;
end;
TW00881AE4_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
implementation
procedure TV00881AE4.sub_00881AE4;
var T0: TW00881AE4_1;
begin
  T0 := F8;
  if T0 = nil then Exit;
  T0.F10 := 0;
  F8 := nil;
end;
end.

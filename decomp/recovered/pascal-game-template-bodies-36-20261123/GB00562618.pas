unit GB00562618;
interface
type
TW00562618_0 = class;
TV00562618 = class;
TW00562618_0 = class(TObject)

end;
TV00562618 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00562618_0;
  procedure sub_00562618;
end;
implementation
procedure TV00562618.sub_00562618;
begin
  F14.Free;
  F14 := nil;
end;
end.

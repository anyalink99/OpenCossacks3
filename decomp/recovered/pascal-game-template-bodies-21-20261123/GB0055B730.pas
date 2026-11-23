unit GB0055B730;
interface
type
TV0055B730 = class;
TW0055B730_1 = class;
TV0055B730 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure sub_0055B730;
end;
TW0055B730_1 = class(TObject)

end;
var dep_009030BC: TW0055B730_1;
implementation
procedure TV0055B730.sub_0055B730;
begin
  if Self = nil then Exit;
  if Pointer(Self) = Pointer(dep_009030BC) then Exit;
  F14 := (F14 + 1);
end;
end.

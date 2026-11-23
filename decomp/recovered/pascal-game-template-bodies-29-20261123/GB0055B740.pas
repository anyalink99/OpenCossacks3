unit GB0055B740;
interface
type
TV0055B740 = class;
TW0055B740_1 = class;
TV0055B740 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure sub_0055B740;
end;
TW0055B740_1 = class(TObject)

end;
var dep_009030BC: TW0055B740_1;
implementation
procedure TV0055B740.sub_0055B740;
begin
  if Self = nil then Exit;
  if Pointer(Self) = Pointer(dep_009030BC) then Exit;
  F14 := (F14 - 1);
  if F14 <> 0 then Exit;
  Self.Destroy;
end;
end.

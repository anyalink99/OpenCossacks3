unit GB004D2848;
interface
type
TV004D2848 = class;
TV004D2848 = class(TObject)
  Pad0: array[0..285] of Byte;
  F122: Byte;
  procedure dep_004D2938;
  procedure sub_004D2848(A: Byte);
end;
implementation
procedure TV004D2848.dep_004D2938;
begin end;
procedure TV004D2848.sub_004D2848(A: Byte);
begin
  if A = F122 then Exit;
  F122 := A;
  dep_004D2938;
end;
end.

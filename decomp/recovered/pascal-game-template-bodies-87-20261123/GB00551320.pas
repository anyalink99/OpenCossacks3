unit GB00551320;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  procedure sub_00551320(Value: Integer);
end;
implementation
procedure TX.sub_00551320(Value: Integer);
begin
  if Value < 0 then F10 := 0 else F10 := Value;
  if F10 > F14 then F14 := F10;
end;
end.

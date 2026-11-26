unit GB0055133C;
interface
type
TXAnimation = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  procedure EndFrameSet(Value: Integer);
end;
implementation
procedure TXAnimation.EndFrameSet(Value: Integer);
begin
  if Value < 0 then F14 := 0 else F14 := Value;
  if F10 > F14 then F10 := F14;
end;
end.
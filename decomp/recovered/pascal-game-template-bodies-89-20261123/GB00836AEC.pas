unit GB00836AEC;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  Pad1: array[0..$20-$11-1] of Byte;
  F20: Double;
  F28: Pointer;
  procedure sub_00836AEC;
end;
implementation
procedure TX.sub_00836AEC;
begin
  if (F28 <> nil) and F10 and (F20 > 0) then F20 := 0.0001;
end;
end.

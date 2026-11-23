unit GB007C2834;
interface
type
TV007C2834 = class;
TV007C2834 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  Pad1: array[0..47] of Byte;
  F39: Byte;
  procedure sub_007C2834(A: Byte);
end;
implementation
procedure TV007C2834.sub_007C2834(A: Byte);
begin
  if A = F39 then Exit;
  F39 := A;
  F8 := 1;
end;
end.

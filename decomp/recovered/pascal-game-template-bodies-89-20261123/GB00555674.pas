unit GB00555674;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  Pad1: array[0..$14-$11-1] of Byte;
  F14: Integer;
  constructor Create(B: Boolean; P: Integer);
end;
implementation
constructor TX.Create(B: Boolean; P: Integer);
begin
  F10 := B;
  F14 := P;
end;
end.

unit GB00869FE8;
interface
type
TEv = procedure(Sender: TObject; B: Boolean; X, Y: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: TEv;
  procedure sub_00869FE8(B: Boolean; X, Y: Integer);
end;
implementation
procedure TX.sub_00869FE8(B: Boolean; X, Y: Integer);
var BA: Byte absolute B;
begin
  if Assigned(F120) then F120(Self, B, X, Y);
end;
end.

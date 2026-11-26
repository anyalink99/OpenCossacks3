unit GB00869F38;
interface
type
TEv = procedure(Sender: TObject; P: Integer; B: Boolean; A1, A2: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: TEv;
  procedure sub_00869F38(B: Boolean; P: Integer; A1, A2: Integer);
end;
implementation
procedure TX.sub_00869F38(B: Boolean; P: Integer; A1, A2: Integer);
var BA: Byte absolute B;
begin
  if Assigned(F118) then F118(Self, P, B, A1, A2);
end;
end.

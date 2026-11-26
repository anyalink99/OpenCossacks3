unit GB00869F10;
interface
type
TS = set of 0..7;
TE = procedure(Sender: TObject; var A: Word; B: TS) of object;
TX = class(TObject)
  Pad0: array[0..$148-5] of Byte;
  F148: TE;
  procedure M(var A: Word; B: TS);
end;
implementation
procedure TX.M(var A: Word; B: TS);
begin
  if Assigned(F148) then F148(Self, A, B);
end;
end.

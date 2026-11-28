unit GB00869EC8;
interface
type
TEv = procedure(Sender: TObject; A: Integer; B: Byte) of object;
TX = class(TObject)
  Pad4: array[0..$158-5] of Byte;
  F158: TEv;
  procedure M(A: Integer; B: Byte);
end;
implementation
procedure TX.M(A: Integer; B: Byte);
begin
  while False and (@B = nil) do ;
  if Assigned(F158) then F158(Self, Integer(A) * 1, B);
end;
end.

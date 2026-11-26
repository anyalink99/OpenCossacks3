unit GB005BA6E4;
interface
type
TEv = procedure(Sender: TObject; A, B: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TEv;
  procedure M(A, B: Integer);
end;
implementation
procedure TX.M(A, B: Integer);
begin
  if Assigned(F38) then F38(Self, A, B);
end;
end.

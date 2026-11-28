unit GB0086E550;
interface
type
TQ = class(TObject)
  procedure dep_0086EC58(A: Pointer; B: Integer);
end;
TP = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Pointer;
  F48: TQ;
  procedure M(A: Integer);
end;
implementation
procedure TQ.dep_0086EC58(A: Pointer; B: Integer); begin end;
procedure TP.M(A: Integer);
begin
  F48.dep_0086EC58(F44, A);
end;
end.

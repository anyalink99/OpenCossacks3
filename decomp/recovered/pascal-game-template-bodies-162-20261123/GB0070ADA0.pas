unit GB0070ADA0;
interface
type
TQ = class(TObject)
  procedure dep_004C36D8(P: Pointer);
end;
TP = class(TObject)
  Pad0: array[0..99] of Byte;
  F: Pointer;
  procedure M(O: TQ);
end;
implementation
procedure TQ.dep_004C36D8(P: Pointer); begin end;
procedure TP.M(O: TQ);
begin
  O.dep_004C36D8(F);
end;
end.

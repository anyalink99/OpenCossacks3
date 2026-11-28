unit GB004EAFBC;
interface
type
TQ = class(TObject)
  procedure dep_0089A704(P: Pointer);
end;
TP = class(TObject)
  Pad0: array[0..35] of Byte;
  F: Pointer;
  procedure M(O: TQ);
end;
implementation
procedure TQ.dep_0089A704(P: Pointer); begin end;
procedure TP.M(O: TQ);
begin
  O.dep_0089A704(F);
end;
end.

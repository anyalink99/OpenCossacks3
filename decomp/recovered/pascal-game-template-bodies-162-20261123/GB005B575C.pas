unit GB005B575C;
interface
type
TQ = class(TObject)
  Pad0: array[0..15] of Byte;
  B: Byte;
end;
TP = class(TObject)
  Pad0: array[0..27] of Byte;
  F: TQ;
  procedure dep_005BAB54;
  procedure M(V: Byte);
end;
implementation
procedure TP.dep_005BAB54; begin end;
procedure TP.M(V: Byte);
begin
  F.B := V;
  dep_005BAB54;
end;
end.

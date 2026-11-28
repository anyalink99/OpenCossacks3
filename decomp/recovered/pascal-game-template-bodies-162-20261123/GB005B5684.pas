unit GB005B5684;
interface
type
TQ = class(TObject)
  Pad0: array[0..31] of Byte;
  B: Byte;
end;
TP = class(TObject)
  Pad0: array[0..31] of Byte;
  F: TQ;
  procedure dep_005BAC08;
  procedure M(V: Byte);
end;
implementation
procedure TP.dep_005BAC08; begin end;
procedure TP.M(V: Byte);
begin
  F.B := V;
  dep_005BAC08;
end;
end.

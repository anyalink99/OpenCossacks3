unit GB0083E748;
interface
uses Classes;
type
TP = class(TObject)
  Pad0: array[0..27] of Byte;
  F: TStrings;
  procedure M(Value: TStrings);
end;
implementation
procedure TP.M(Value: TStrings);
begin
  F.Assign(Value);
end;
end.

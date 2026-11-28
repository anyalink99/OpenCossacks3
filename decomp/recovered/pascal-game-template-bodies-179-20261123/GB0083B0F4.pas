unit GB0083B0F4;
interface
uses Classes;
type
TP = class(TObject)
  Pad0: array[0..39] of Byte;
  F: TStrings;
  procedure M(Value: TStrings);
end;
implementation
procedure TP.M(Value: TStrings);
begin
  F.Assign(Value);
end;
end.

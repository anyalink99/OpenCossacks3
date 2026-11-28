unit GB00848BC4t4;
interface
uses Classes;
type
TP = class(TObject)
  Pad0: array[0..31] of Byte;
  F: TStrings;
  procedure M(Value: TStrings);
end;
implementation
procedure TP.M(Value: TStrings);
begin
  F.Assign(Value);
end;
end.

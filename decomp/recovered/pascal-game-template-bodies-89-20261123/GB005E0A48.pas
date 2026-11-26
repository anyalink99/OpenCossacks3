//@TXExecutedEvent.Create
unit GB005E0A48;
interface
type
TXExecutedEvent = class(TObject)
  F4: Integer;
  F8: Byte;
  constructor Create(A: Integer; B: Byte);
end;
implementation
constructor TXExecutedEvent.Create(A: Integer; B: Byte);
begin
  F4 := A;
  F8 := B;
end;
end.

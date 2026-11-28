unit GB005DE980;
interface
type
TXWideStackItem = record
  S: String;
  W: WideString;
end;
TX = class(TObject)
  F4: array of TXWideStackItem;
  procedure M;
end;
implementation
procedure TX.M;
begin
  F4 := nil;
end;
end.

library Carrier;

uses
  XButton;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXButtonItem;
    1: Result := TXButtonCollection;
    2: Result := @TXButtonItem.SaveToStruct;
    3: Result := @TXButtonCollection.DeleteButtonItem;
    4: Result := @TXButtonCollection.SaveToFile;
    5: Result := @TXButtonCollection.SaveToStream;
    6: Result := @TXButtonCollection.Exchange;
  end;
end;

exports
  Keep;

begin
end.

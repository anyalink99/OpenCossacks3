library Carrier;

uses
  XCursor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCursorItem;
    1: Result := TXCursorsCollection;
    2: Result := @TXCursorItem.SaveTostuct;
    3: Result := @TXCursorsCollection.SaveToFile;
    4: Result := @TXCursorsCollection.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.

library Carrier;

uses
  XObjectCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXObjectCollection;
    1: Result := @TXObjectCollection.GetCategorieStringList;
    2: Result := @TXObjectCollection.GetObjectItemsList;
    3: Result := @TXObjectCollection.SaveToFile;
    4: Result := @TXObjectCollection.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.

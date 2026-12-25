library Carrier;

uses
  XCollisionTags;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTileCollisionTagCollection;
    1: Result := @TXTileCollisionTagCollection.GetTileCollisionTag;
    2: Result := @TXTileCollisionTagCollection.SaveToFile;
    3: Result := @TXTileCollisionTagCollection.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
